import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'dart:async';
import '../models/user_model.dart';
import '../services/auth_service.dart';
import '../services/device_service.dart';
import '../services/device_registration_service.dart';
import '../services/subscription_service.dart';
import '../services/local_storage_service.dart';

class AuthProvider extends ChangeNotifier {
  final AuthService _authService = AuthService.instance;
  final SubscriptionService _subscriptionService = SubscriptionService.instance;
  final LocalStorageService _localStorage = LocalStorageService.instance;
  final _supabase = Supabase.instance.client;

  User? _user;
  UserModel? _userProfile;
  bool _isLoading = false;
  String? _errorMessage;
  Timer? _sessionTimer;
  DateTime? _lastLoginTime;

  // Option pour désactiver la vérification périodique des appareils (pour debug)
  static const bool _enablePeriodicDeviceCheck = false; // Mettre à true pour réactiver

  // Getters
  User? get user => _user;
  User? get currentUser => _user;
  UserModel? get userProfile => _userProfile;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;
  bool get isAuthenticated => _user != null;

  /// Vérifier si l'appareil actuel est autorisé
  Future<bool> isCurrentDeviceAuthorized() async {
    if (_user == null) return false;
    return await DeviceService.isCurrentDeviceAuthorized(_user!.id);
  }

  AuthProvider() {
    _initializeAuth();
    _checkForceReauth();
  }

  void _initializeAuth() {
    // Écouter les changements d'état d'authentification
    Supabase.instance.client.auth.onAuthStateChange.listen((data) {
      final AuthChangeEvent event = data.event;
      final Session? session = data.session;

      switch (event) {
        case AuthChangeEvent.signedIn:
          _user = session?.user;
          if (_user != null) {
            _loadUserProfile();
          }
          break;
        case AuthChangeEvent.signedOut:
          _user = null;
          _userProfile = null;
          break;
        case AuthChangeEvent.userUpdated:
          _user = session?.user;
          if (_user != null) {
            _loadUserProfile();
          }
          break;
        default:
          break;
      }
      notifyListeners();
    });

    // Vérifier si l'utilisateur est déjà connecté
    _user = Supabase.instance.client.auth.currentUser;
    if (_user != null) {
      _loadUserProfile();
    }
  }

  Future<void> _loadUserProfile() async {
    try {
      if (_user != null) {
        _userProfile = await _authService.getUserProfile(_user!.id);
        notifyListeners();
      }
    } catch (e) {
      debugPrint('Erreur lors du chargement du profil: $e');
    }
  }

  Future<bool> signIn(String email, String password) async {
    _setLoading(true);
    _clearError();

    try {
      final response = await _authService.signInWithEmailAndPassword(email, password);
      if (response.user != null) {
        _user = response.user;
        await _loadUserProfile();

        // Vérifier l'abonnement après connexion (pour mettre à jour le statut local)
        await checkSubscriptionAccess();
        // Ne pas bloquer la connexion, laisser le router gérer la redirection

        // Mettre à jour la dernière connexion
        await _updateLastLogin();

        // Initialiser le stockage local avec l'ID utilisateur
        await initializeLocalStorage(userId: _user!.id);

        // ÉTAPE 1: Vérifier d'abord si l'appareil existe et s'il est autorisé
        try {
          final deviceId = await DeviceRegistrationService.instance.getDeviceId();
          final existingDevice = await _supabase
              .from('user_devices')
              .select('is_authorized')
              .eq('user_id', _user!.id)
              .eq('device_id', deviceId)
              .maybeSingle();

          if (existingDevice != null) {
            // L'appareil existe, vérifier s'il est autorisé
            final isAuthorized = existingDevice['is_authorized'] == true;
            if (!isAuthorized) {
              print('❌ Appareil existant suspendu - connexion refusée');
              await signOut();
              throw Exception('🚫 Pas d\'accès avec cet appareil pour ce compte.\n\nVotre appareil a été suspendu par l\'administrateur.\nContactez l\'administrateur pour réactiver l\'accès.');
            }
          }

          // ÉTAPE 2: Si l'appareil est autorisé ou n'existe pas encore, procéder à l'enregistrement
          await DeviceRegistrationService.instance.registerCurrentDevice();
        } catch (deviceError) {
          print('❌ Erreur vérification/enregistrement appareil: $deviceError');
          // Si l'appareil est suspendu ou en attente, déconnecter l'utilisateur
          if (deviceError.toString().contains('suspendu') ||
              deviceError.toString().contains('Accès suspendu') ||
              deviceError.toString().contains('Pas d\'accès') ||
              deviceError.toString().contains('en attente')) {
            await signOut();
          }
          throw deviceError;
        }

        // Démarrer le timer de session
        _startSessionTimer();

        _setLoading(false);
        return true;
      } else {
        _setError('Erreur de connexion');
        _setLoading(false);
        return false;
      }
    } catch (e) {
      print('🔍 DEBUG AUTH_PROVIDER: Exception capturée: "$e"');
      // Gestion spéciale pour les comptes en attente
      if (e.toString().contains('PENDING_ACCOUNT')) {
        print('🔄 DEBUG AUTH_PROVIDER: Compte en attente détecté');
        _setError('PENDING_ACCOUNT');
      } else if (e.toString().contains('SUSPENDED_ACCOUNT')) {
        print('🔄 DEBUG AUTH_PROVIDER: Compte suspendu détecté');
        _setError('SUSPENDED_ACCOUNT');
      } else if (e.toString().contains('expiré') ||
                 e.toString().contains('Contactez l\'administrateur')) {
        // Préserver les messages spécifiques pour les comptes expirés
        print('🔄 DEBUG AUTH_PROVIDER: Compte expiré détecté');
        _setError(e.toString().replaceFirst('Exception: ', ''));
      } else {
        print('🔄 DEBUG AUTH_PROVIDER: Erreur générique');
        _setError(_getErrorMessage(e));
      }
      _setLoading(false);
      return false;
    }
  }

  Future<bool> signUp(
    String email,
    String password, {
    String? fullName,
    String? businessName,
    String? phone,
    String? address,
  }) async {
    _setLoading(true);
    _clearError();

    try {
      final response = await _authService.signUpWithEmailAndPassword(email, password);
      if (response.user != null) {
        // Créer le profil utilisateur
        await _authService.createUserProfile(
          response.user!.id,
          email,
          fullName: fullName,
          businessName: businessName,
          phone: phone,
          address: address,
          password: password, // 👈 passe le mot de passe ici
        );

        _user = response.user;
        await _loadUserProfile();

        // Initialiser le stockage local pour le nouvel utilisateur
        await initializeLocalStorage(userId: _user!.id);

        _setLoading(false);
        return true;
      } else {
        _setError('Erreur lors de l\'inscription');
        _setLoading(false);
        return false;
      }
    } catch (e) {
      _setError(_getErrorMessage(e));
      _setLoading(false);
      return false;
    }
  }

  Future<void> signOut() async {
    print('🔴 SIGNOUT: Déconnexion manuelle déclenchée');
    print('🔍 SIGNOUT: Utilisateur: ${_user?.email ?? "Aucun"}');
    print('🔍 SIGNOUT: Heure: ${DateTime.now()}');
    print('🔍 SIGNOUT: Stack trace: ${StackTrace.current}');

    _setLoading(true);
    _clearError();

    try {
      await _authService.signOut();
      _user = null;
      _userProfile = null;
      _sessionTimer?.cancel();
      _deviceCheckTimer?.cancel();

      // Vérifier si "Se souvenir de moi" est activé avant de supprimer
      final rememberMe = await _localStorage.isRememberMeEnabled();
      if (!rememberMe) {
        // Si "Se souvenir de moi" n'est pas activé, supprimer les informations
        await _localStorage.clearLoginCredentials();
      }

      // Réinitialiser le stockage local sans utilisateur
      await _localStorage.initialize();

      _setLoading(false);
      print('✅ SIGNOUT: Déconnexion manuelle terminée');
    } catch (e) {
      print('❌ SIGNOUT: Erreur lors de la déconnexion: $e');
      _setError(_getErrorMessage(e));
      _setLoading(false);
    }
  }

  Future<bool> resetPassword(String email) async {
    _setLoading(true);
    _clearError();

    try {
      await _authService.sendPasswordResetCode(email);
      _setLoading(false);
      return true;
    } catch (e) {
      _setError(_getErrorMessage(e));
      _setLoading(false);
      return false;
    }
  }

  Future<void> updatePassword(String newPassword) async {
    _setLoading(true);
    _clearError();

    try {
      // TODO: Implémenter updatePassword
      // await _authService.updatePassword(newPassword);
      _setLoading(false);
    } catch (e) {
      _setError(_getErrorMessage(e));
      _setLoading(false);
      rethrow;
    }
  }

  Future<bool> verifyResetCode(String email, String code) async {
    _setLoading(true);
    _clearError();

    try {
      final isValid = await _authService.verifyPasswordResetCode(email, code);
      _setLoading(false);
      return isValid;
    } catch (e) {
      _setError(_getErrorMessage(e));
      _setLoading(false);
      rethrow;
    }
  }

  Future<bool> updateProfile({
    String? fullName,
    String? businessName,
    String? phone,
    String? address,
  }) async {
    if (_user == null) return false;

    _setLoading(true);
    _clearError();

    try {
      final updatedProfile = await _authService.updateUserProfile(
        _user!.id,
        fullName: fullName,
        businessName: businessName,
        phone: phone,
        address: address,
      );

      _userProfile = updatedProfile;
      _setLoading(false);
      return true;
    } catch (e) {
      _setError(_getErrorMessage(e));
      _setLoading(false);
      return false;
    }
  }

  Future<bool> changePassword(String newPassword) async {
    if (_user == null) return false;

    _setLoading(true);
    _clearError();

    try {
      // TODO: Implémenter updatePassword
      // await _authService.updatePassword(newPassword);
      _setLoading(false);
      return true;
    } catch (e) {
      _setError(_getErrorMessage(e));
      _setLoading(false);
      return false;
    }
  }

  void _setLoading(bool loading) {
    _isLoading = loading;
    notifyListeners();
  }

  void _setError(String error) {
    _errorMessage = error;
    notifyListeners();
  }

  void _clearError() {
    _errorMessage = null;
    notifyListeners();
  }

  String _getErrorMessage(dynamic error) {
    if (error is AuthException) {
      switch (error.message) {
        case 'Invalid login credentials':
          return 'Email ou mot de passe incorrect';
        case 'Email not confirmed':
          return 'Veuillez confirmer votre email';
        case 'User already registered':
          return 'Cet email est déjà utilisé';
        case 'Password should be at least 6 characters':
          return 'Le mot de passe doit contenir au moins 6 caractères';
        default:
          return error.message;
      }
    }
    return error.toString();
  }

  // ==================== GESTION ABONNEMENT ====================

  Future<bool> checkSubscriptionAccess() async {
    try {
      final canAccess = await _subscriptionService.canAccessApp();
      if (!canAccess) {
        _setError(
            'Votre abonnement n\'est pas actif. Contactez l\'administrateur.');
      }
      return canAccess;
    } catch (e) {
      _setError('Erreur de vérification d\'abonnement');
      return false;
    }
  }

  SubscriptionStatus getLocalSubscriptionStatus() {
    return _subscriptionService.getLocalSubscriptionStatus();
  }

  Future<Map<String, dynamic>?> getSubscriptionDetails() async {
    if (_user == null) return null;
    return await _subscriptionService.getSubscriptionDetails(_user!.id, _user!.email);
  }

  /// Calculer les jours restants d'abonnement
  Future<int> getDaysRemaining() async {
    try {
      final details = await getSubscriptionDetails();
      if (details == null) return 0;

      final endDateStr = details['subscription_end_date'] as String?;
      if (endDateStr == null) return 0;

      final endDate = DateTime.parse(endDateStr);
      final now = DateTime.now();
      final difference = endDate.difference(now);
      return difference.inDays;
    } catch (e) {
      print('❌ Erreur calcul jours restants: $e');
      return 0;
    }
  }

  /// Calculer les jours restants à partir d'une date de fin (même logique que l'admin)
  static int getDaysRemainingFromDate(String? endDateStr) {
    if (endDateStr == null) return 0;
    try {
      final endDate = DateTime.parse(endDateStr);
      final now = DateTime.now();
      final difference = endDate.difference(now);
      return difference.inDays;
    } catch (e) {
      return 0;
    }
  }

  /// Obtenir le statut d'abonnement formaté
  Future<String> getSubscriptionStatusText() async {
    try {
      final details = await getSubscriptionDetails();
      if (details == null) return 'Statut inconnu';

      final status = details['account_status'] as String?;
      final daysRemaining = await getDaysRemaining();

      switch (status) {
        case 'active':
          if (daysRemaining > 0) {
            return daysRemaining == 1
                ? '1 jour restant'
                : '$daysRemaining jours restants';
          } else {
            return 'Expiré';
          }
        case 'pending':
          return 'En attente d\'activation';
        case 'suspended':
          return 'Compte suspendu';
        case 'expired':
          return 'Abonnement expiré';
        default:
          return 'Statut inconnu';
      }
    } catch (e) {
      print('❌ Erreur récupération statut: $e');
      return 'Erreur de statut';
    }
  }

  /// Retourne la durée restante d'abonnement (jours et heures) selon la base
  Future<Duration?> getDaysAndHoursRemaining() async {
    try {
      final details = await getSubscriptionDetails();
      if (details == null) return null;
      final endDateStr = details['subscription_end_date'] as String?;
      if (endDateStr == null) return null;
      final endDate = DateTime.parse(endDateStr);
      final now = DateTime.now();
      if (endDate.isBefore(now)) return Duration.zero;
      return endDate.difference(now);
    } catch (e) {
      return null;
    }
  }

  /// Retourne le nombre de jours restants selon la base (même logique admin)
  Future<int?> getDaysRemainingFromDb() async {
    try {
      final details = await getSubscriptionDetails();
      if (details == null) return null;
      final endDateStr = details['subscription_end_date'] as String?;
      return getDaysRemainingFromDate(endDateStr);
    } catch (e) {
      return null;
    }
  }

  /// Rafraîchir les infos d'abonnement (pour le bouton refresh)
  Future<void> refreshSubscription() async {
    await getSubscriptionDetails();
    notifyListeners();
  }

  // Initialiser le stockage local après connexion
  Future<void> initializeLocalStorage({String? userId}) async {
    try {
      await _localStorage.initialize(userId: userId);

      // Sauvegarder les infos utilisateur
      if (_user != null && _userProfile != null) {
        await _localStorage.saveUserInfo({
          'id': _user!.id,
          'email': _user!.email,
          'full_name': _userProfile!.fullName,
          'business_name': _userProfile!.businessName,
        });
      }
    } catch (e) {
      print('❌ Erreur initialisation stockage local: $e');
    }
  }

  // Mettre à jour la dernière connexion
  Future<void> _updateLastLogin() async {
    try {
      if (_user != null) {
        // TODO: Implémenter updateLastLogin
        // await _authService.updateLastLogin(_user!.id);
      }
    } catch (e) {
      debugPrint('❌ Erreur mise à jour dernière connexion: $e');
    }
  }

  // Effacer les données locales à la déconnexion
  Future<void> clearLocalData() async {
    try {
      await _localStorage.clearAllData();
    } catch (e) {
      debugPrint('❌ Erreur nettoyage données locales: $e');
    }
  }

  // ==================== RECONNEXION AUTOMATIQUE ====================

  /// Vérifier si une reconnexion forcée est nécessaire
  void _checkForceReauth() {
    // Forcer la déconnexion à chaque ouverture de l'application
    if (_user != null) {
      _forceSignOut();
    }
  }

  /// Démarrer le timer de session (7 jours au lieu de 24 heures)
  void _startSessionTimer() {
    print('⏰ SESSION_TIMER: Démarrage du timer de session');
    print('🔍 SESSION_TIMER: Utilisateur: ${_user?.email ?? "Aucun"}');
    print('🔍 SESSION_TIMER: Heure de début: ${DateTime.now()}');

    _sessionTimer?.cancel();
    _lastLoginTime = DateTime.now();

    // Timer de 7 jours (au lieu de 24 heures)
    _sessionTimer = Timer(const Duration(days: 7), () {
      print('⏰ SESSION_TIMER: EXPIRATION - Déconnexion automatique après 7 jours');
      print('🔍 SESSION_TIMER: Heure d\'expiration: ${DateTime.now()}');
      print('🔍 SESSION_TIMER: Dernière connexion: $_lastLoginTime');
      _forceSignOut();
    });

    // Timer périodique pour vérifier l'autorisation de l'appareil (toutes les 30 minutes au lieu de 2)
    _deviceCheckTimer?.cancel();

    if (_enablePeriodicDeviceCheck) {
      _deviceCheckTimer = Timer.periodic(const Duration(minutes: 30), (timer) {
        print('⏰ DEVICE_TIMER: Vérification périodique de l\'appareil');
        _checkDeviceAuthorization();
      });
      print('✅ SESSION_TIMER: Timers configurés (session: 7 jours, vérification appareil: 30 min)');
    } else {
      print('⚠️ SESSION_TIMER: Vérification périodique des appareils DÉSACTIVÉE pour debug');
      print('✅ SESSION_TIMER: Timer de session configuré (7 jours)');
    }
  }

  Timer? _deviceCheckTimer;

  /// Vérifier l'autorisation de l'appareil périodiquement
  Future<void> _checkDeviceAuthorization() async {
    if (_user == null) {
      print('⚠️ DEVICE_CHECK: Aucun utilisateur connecté, arrêt de la vérification');
      return;
    }

    try {
      print('🔍 DEVICE_CHECK: Vérification autorisation appareil pour utilisateur ${_user!.id}');
      final isAuthorized = await DeviceRegistrationService.instance.checkDeviceAuthorization();
      print('📊 DEVICE_CHECK: Résultat autorisation: $isAuthorized');

      if (!isAuthorized) {
        print('🚫 DEVICE_CHECK: Appareil suspendu détecté - DÉCONNEXION AUTOMATIQUE');
        print('🔍 DEVICE_CHECK: Utilisateur: ${_user!.email}');
        print('🔍 DEVICE_CHECK: Heure: ${DateTime.now()}');
        await signOut();
      } else {
        print('✅ DEVICE_CHECK: Appareil toujours autorisé');
      }
    } catch (e) {
      print('❌ DEVICE_CHECK: Erreur vérification autorisation périodique: $e');
      print('🔍 DEVICE_CHECK: Type d\'erreur: ${e.runtimeType}');
      print('🔍 DEVICE_CHECK: Stack trace: ${StackTrace.current}');
    }
  }

  /// Forcer la déconnexion
  void _forceSignOut() {
    print('🔴 FORCE_SIGNOUT: Déconnexion forcée déclenchée');
    print('🔍 FORCE_SIGNOUT: Utilisateur: ${_user?.email ?? "Aucun"}');
    print('🔍 FORCE_SIGNOUT: Heure: ${DateTime.now()}');
    print('🔍 FORCE_SIGNOUT: Dernière connexion: $_lastLoginTime');
    print('🔍 FORCE_SIGNOUT: Stack trace: ${StackTrace.current}');

    _sessionTimer?.cancel();
    _deviceCheckTimer?.cancel();
    _user = null;
    _userProfile = null;
    _lastLoginTime = null;

    // Déconnecter de Supabase
    Supabase.instance.client.auth.signOut();

    // Réinitialiser le stockage local sans utilisateur
    _localStorage.initialize();

    notifyListeners();
    print('✅ FORCE_SIGNOUT: Déconnexion forcée terminée');
  }

  /// Vérifier si la session a expiré (7 jours au lieu de 24 heures)
  bool isSessionExpired() {
    if (_lastLoginTime == null) return true;

    final now = DateTime.now();
    final difference = now.difference(_lastLoginTime!);
    return difference.inDays >= 7;
  }

  /// Obtenir le temps restant avant expiration (en heures)
  int getHoursUntilExpiration() {
    if (_lastLoginTime == null) return 0;

    final now = DateTime.now();
    final difference = now.difference(_lastLoginTime!);
    final hoursElapsed = difference.inHours;
    final totalHours = 7 * 24; // 7 jours en heures
    return (totalHours - hoursElapsed).clamp(0, totalHours);
  }

  @override
  void dispose() {
    _sessionTimer?.cancel();
    super.dispose();
  }

  /// Rafraîchir les détails de l'abonnement
  Future<void> refreshSubscriptionDetails() async {
    try {
      if (_user != null) {
        await _subscriptionService.refreshSubscriptionDetails(_user!.id);
        notifyListeners();
      }
    } catch (e) {
      debugPrint('Erreur lors du rafraîchissement des détails d\'abonnement: $e');
    }
  }

  /// Se déconnecter
  Future<void> logout() async {
    try {
      await signOut();
    } catch (e) {
      debugPrint('Erreur lors de la déconnexion: $e');
    }
  }

  /// Charger les informations utilisateur depuis la base de données
  Future<Map<String, dynamic>?> loadUserInfo() async {
    try {
      if (_user == null) return null;

      final response = await _supabase
          .from('users')
          .select('*')
          .eq('id', _user!.id)
          .maybeSingle();

      if (response != null) {
        // Créer les métadonnées utilisateur
        final userMetadata = {
          'full_name': response['full_name'] ?? '',
          'business_name': response['business_name'] ?? '',
          'phone': response['phone'] ?? '',
          'address': response['address'] ?? '',
          'account_status': response['account_status'] ?? 'pending',
          'subscription_type': response['subscription_type'] ?? 'basic',
          'subscription_start_date': response['subscription_start_date'] ?? '',
          'subscription_end_date': response['subscription_end_date'] ?? '',
          'last_payment_date': response['last_payment_date'] ?? '',
          'last_login_date': response['last_login_date'] ?? DateTime.now().toIso8601String(),
        };

        // Stocker les données localement pour un accès immédiat
        await _localStorage.saveUserInfo(userMetadata);
        
        // Notifier les listeners pour mettre à jour l'interface
        notifyListeners();
        
        print('✅ Informations utilisateur chargées et stockées localement');
        return userMetadata;
      }
      return null;
    } catch (e) {
      debugPrint('Erreur lors du chargement des informations utilisateur: $e');
      return null;
    }
  }

  /// Obtenir les informations utilisateur stockées localement
  Map<String, dynamic>? get userInfo {
    return _localStorage.getUserInfo();
  }
}

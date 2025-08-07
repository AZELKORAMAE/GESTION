import 'package:supabase_flutter/supabase_flutter.dart';
import 'local_storage_service.dart';

class AdminAuthService {
  static AdminAuthService? _instance;
  static AdminAuthService get instance => _instance ??= AdminAuthService._();
  AdminAuthService._();

  final _supabase = Supabase.instance.client;
  final _localStorage = LocalStorageService.instance;

  // ==================== AUTHENTIFICATION ADMIN ====================

  /// Connexion admin avec email/mot de passe
  Future<Map<String, dynamic>?> signInAdmin(
      String email, String password) async {
    try {
      final response = await _supabase.rpc('verify_admin_password', params: {
        'input_email': email,
        'input_password': password,
      });

      if (response != null && response.isNotEmpty) {
        final adminData = response[0];

        // Sauvegarder les infos admin en local
        await _localStorage.saveSetting('admin_session', {
          'admin_id': adminData['admin_id'],
          'email': adminData['email'],
          'full_name': adminData['full_name'],
          'is_super_admin': adminData['is_super_admin'],
          'login_time': DateTime.now().toIso8601String(),
        });

        return adminData;
      }

      return null;
    } catch (e) {
      print('❌ Erreur connexion admin: $e');
      return null;
    }
  }

  /// Vérifier si l'utilisateur est connecté en tant qu'admin
  bool isAdminLoggedIn() {
    final session =
        _localStorage.getSetting<Map<String, dynamic>>('admin_session');
    if (session == null) return false;

    // Vérifier si la session n'a pas expiré (7 jours au lieu de 24h)
    final loginTime = DateTime.parse(session['login_time']);
    final now = DateTime.now();
    final difference = now.difference(loginTime);

    return difference.inDays < 7;
  }

  /// Obtenir les infos de l'admin connecté
  Map<String, dynamic>? getAdminInfo() {
    if (!isAdminLoggedIn()) return null;
    return _localStorage.getSetting<Map<String, dynamic>>('admin_session');
  }

  /// Déconnexion admin
  Future<void> signOutAdmin() async {
    await _localStorage.saveSetting('admin_session', null);
  }

  // ==================== GESTION DES UTILISATEURS ====================

  /// Obtenir tous les utilisateurs
  Future<List<Map<String, dynamic>>> getAllUsers() async {
    try {
      final response = await _supabase.rpc('get_all_users_for_admin');
      return List<Map<String, dynamic>>.from(response ?? []);
    } catch (e) {
      print('❌ Erreur récupération utilisateurs: $e');
      return [];
    }
  }

  /// Activer un utilisateur
  Future<bool> activateUser(
    String userId, {
    String subscriptionType = 'basic',
    int subscriptionDays = 30,
  }) async {
    try {
      final response = await _supabase.rpc('update_user_status', params: {
        'target_user_id': userId,
        'new_status': 'active',
        'new_subscription_type': subscriptionType,
        'subscription_days': subscriptionDays,
      });

      return response == true;
    } catch (e) {
      print('❌ Erreur activation utilisateur: $e');
      return false;
    }
  }

  /// Suspendre un utilisateur
  Future<bool> suspendUser(String userId) async {
    try {
      final response = await _supabase.rpc('update_user_status', params: {
        'target_user_id': userId,
        'new_status': 'suspended',
      });

      return response == true;
    } catch (e) {
      print('❌ Erreur suspension utilisateur: $e');
      return false;
    }
  }

  /// Réactiver un utilisateur suspendu
  Future<bool> reactivateUser(String userId) async {
    try {
      final response = await _supabase.rpc('update_user_status', params: {
        'target_user_id': userId,
        'new_status': 'active',
      });

      return response == true;
    } catch (e) {
      print('❌ Erreur réactivation utilisateur: $e');
      return false;
    }
  }

  /// Prolonger un abonnement
  Future<bool> extendSubscription(String userId, int additionalDays) async {
    try {
      // Récupérer les infos actuelles
      final users = await getAllUsers();
      final user = users.firstWhere((u) => u['user_id'] == userId);

      if (user == null) return false;

      final currentEndDate = user['subscription_end_date'] as String?;
      final baseDate = currentEndDate != null
          ? DateTime.parse(currentEndDate)
          : DateTime.now();

      final totalDaysFromNow =
          baseDate.difference(DateTime.now()).inDays + additionalDays;

      final response = await _supabase.rpc('update_user_status', params: {
        'target_user_id': userId,
        'new_status': 'active',
        'subscription_days':
            totalDaysFromNow > 0 ? totalDaysFromNow : additionalDays,
      });

      return response == true;
    } catch (e) {
      print('❌ Erreur prolongation abonnement: $e');
      return false;
    }
  }

  /// Supprimer un utilisateur définitivement
  Future<bool> deleteUser(String userId) async {
    try {
      print('🗑️ Suppression de l\'utilisateur: $userId');

      final response = await _supabase.rpc('delete_user_admin', params: {
        'target_user_id': userId,
      });

      print('✅ Utilisateur supprimé avec succès');
      return response == true;
    } catch (e) {
      print('❌ Erreur suppression utilisateur: $e');
      return false;
    }
  }

  /// Modifier les informations d'un utilisateur
  Future<bool> updateUser(
    String userId, {
    String? email,
    String? fullName,
    String? businessName,
  }) async {
    try {
      print('✏️ Modification de l\'utilisateur: $userId');

      final response = await _supabase.rpc('update_user_info_admin', params: {
        'target_user_id': userId,
        'new_email': email,
        'new_full_name': fullName,
        'new_business_name': businessName,
      });

      print('✅ Utilisateur modifié avec succès');
      return response == true;
    } catch (e) {
      print('❌ Erreur modification utilisateur: $e');
      return false;
    }
  }

  // ==================== STATISTIQUES ====================

  /// Obtenir les statistiques des utilisateurs
  Future<Map<String, dynamic>> getAdminStats() async {
    try {
      final response = await _supabase.from('admin_stats').select().single();
      return response;
    } catch (e) {
      print('❌ Erreur récupération statistiques: $e');
      return {};
    }
  }

  /// Obtenir tous les appareils de tous les utilisateurs
  Future<List<Map<String, dynamic>>> getAllUserDevices() async {
    try {
      final response = await _supabase
          .from('user_devices')
          .select('*')
          .order('last_login_at', ascending: false);

      return List<Map<String, dynamic>>.from(response ?? []);
    } catch (e) {
      print('❌ Erreur récupération appareils: $e');
      return [];
    }
  }

  /// Obtenir tous les comptes avec leurs appareils
  Future<List<Map<String, dynamic>>> getAccountsWithDevices() async {
    try {
      print('🔄 Début récupération comptes avec appareils...');

      // Essayer d'abord avec une fonction RPC pour contourner RLS
      try {
        final result = await _supabase.rpc('get_all_accounts_with_devices');
        if (result != null && result is List) {
          final accounts = List<Map<String, dynamic>>.from(result);
          print('✅ RPC: ${accounts.length} comptes récupérés avec succès');

          // Debug: vérifier la duplication
          for (final account in accounts) {
            final devices = account['devices'] as List;
            print('👤 ${account['email']}: ${devices.length} appareil(s)');
            final deviceIds = <String>{};
            for (final device in devices) {
              final deviceId = device['device_id'] as String;
              if (deviceIds.contains(deviceId)) {
                print('⚠️ DUPLICATION détectée: $deviceId');
              }
              deviceIds.add(deviceId);
            }
          }

          return accounts;
        }
      } catch (rpcError) {
        print('⚠️ RPC échoué, utilisation méthode alternative: $rpcError');
      }

      // Méthode alternative : récupérer manuellement
      final users = await getAllUsers();
      print('👥 ${users.length} utilisateurs trouvés');

      final accountsWithDevices = <Map<String, dynamic>>[];

      for (final user in users) {
        final userId = user['user_id'] as String;
        final email = user['email'] as String;

        print('🔍 Recherche appareils pour $email (ID: $userId)');

        try {
          // Récupérer les appareils de cet utilisateur
          final devicesResponse = await _supabase
              .from('user_devices')
              .select('*')
              .eq('user_id', userId)
              .order('last_login_at', ascending: false);

          final devices = List<Map<String, dynamic>>.from(devicesResponse ?? []);
          print('📱 ${devices.length} appareil(s) trouvé(s) pour $email');

          // Debug: afficher les détails des appareils
          for (final device in devices) {
            print('  - ${device['device_name']} (${device['platform']}) - ${device['is_authorized'] ? 'AUTORISÉ' : 'EN ATTENTE'}');
          }

          accountsWithDevices.add({
            'user_id': userId,
            'email': email,
            'subscription_status': user['subscription_status'] ?? 'active',
            'subscription_type': user['subscription_type'] ?? 'basic',
            'subscription_end_date': user['subscription_end_date'],
            'created_at': user['created_at'],
            'devices': devices,
          });
        } catch (deviceError) {
          print('❌ Erreur récupération appareils pour $email: $deviceError');
          // Ajouter le compte même sans appareils
          accountsWithDevices.add({
            'user_id': userId,
            'email': email,
            'subscription_status': user['subscription_status'] ?? 'active',
            'subscription_type': user['subscription_type'] ?? 'basic',
            'subscription_end_date': user['subscription_end_date'],
            'created_at': user['created_at'],
            'devices': <Map<String, dynamic>>[],
          });
        }
      }

      print('✅ Total: ${accountsWithDevices.length} comptes avec appareils récupérés');
      return accountsWithDevices;
    } catch (e) {
      print('❌ Erreur récupération comptes avec appareils: $e');
      return [];
    }
  }

  /// Autoriser un appareil pour un utilisateur
  Future<bool> authorizeUserDevice(String userId, String deviceId) async {
    try {
      await _supabase
          .from('user_devices')
          .update({'is_authorized': true, 'updated_at': DateTime.now().toIso8601String()})
          .eq('user_id', userId)
          .eq('device_id', deviceId);

      return true;
    } catch (e) {
      print('❌ Erreur autorisation appareil: $e');
      return false;
    }
  }

  /// Révoquer l'autorisation d'un appareil
  Future<bool> revokeUserDevice(String userId, String deviceId) async {
    try {
      await _supabase
          .from('user_devices')
          .update({'is_authorized': false, 'updated_at': DateTime.now().toIso8601String()})
          .eq('user_id', userId)
          .eq('device_id', deviceId);

      return true;
    } catch (e) {
      print('❌ Erreur révocation appareil: $e');
      return false;
    }
  }

  /// Supprimer un appareil d'un utilisateur
  Future<bool> removeUserDevice(String userId, String deviceId) async {
    try {
      await _supabase
          .from('user_devices')
          .delete()
          .eq('user_id', userId)
          .eq('device_id', deviceId);

      return true;
    } catch (e) {
      print('❌ Erreur suppression appareil: $e');
      return false;
    }
  }

  /// Modifier l'autorisation d'un appareil (suspendre/autoriser) pour un utilisateur spécifique
  Future<bool> updateDeviceAuthorization(String userId, String deviceId, bool isAuthorized) async {
    try {
      print('🔄 Modification autorisation appareil: $deviceId pour utilisateur $userId -> $isAuthorized');

      await _supabase
          .from('user_devices')
          .update({
            'is_authorized': isAuthorized,
            'updated_at': DateTime.now().toIso8601String(),
          })
          .eq('user_id', userId)
          .eq('device_id', deviceId);

      print('✅ Autorisation modifiée: $deviceId pour $userId -> ${isAuthorized ? "AUTORISÉ" : "SUSPENDU"}');
      return true;
    } catch (e) {
      print('❌ Erreur modification autorisation: $e');
      return false;
    }
  }

  /// Appliquer la limite d'appareils pour un utilisateur
  Future<bool> enforceDeviceLimit(String userId) async {
    try {
      // Récupérer les infos utilisateur pour connaître son type d'abonnement
      final users = await getAllUsers();
      final user = users.firstWhere((u) => u['user_id'] == userId);

      final subscriptionType = user['subscription_type'] ?? 'basic';
      int deviceLimit;

      switch (subscriptionType.toLowerCase()) {
        case 'basic':
          deviceLimit = 1;
          break;
        case 'premium':
          deviceLimit = 2;
          break;
        case 'family':
          deviceLimit = 4;
          break;
        default:
          deviceLimit = 1;
      }

      // Récupérer tous les appareils autorisés de l'utilisateur
      final devicesResponse = await _supabase
          .from('user_devices')
          .select('*')
          .eq('user_id', userId)
          .eq('is_authorized', true)
          .order('last_login_at', ascending: false);

      final authorizedDevices = List<Map<String, dynamic>>.from(devicesResponse ?? []);

      // Si le nombre d'appareils autorisés dépasse la limite
      if (authorizedDevices.length > deviceLimit) {
        // Garder seulement les N premiers appareils (les plus récemment utilisés)
        final devicesToKeep = authorizedDevices.take(deviceLimit).toList();
        final devicesToRevoke = authorizedDevices.skip(deviceLimit).toList();

        // Révoquer les appareils en excès
        for (final device in devicesToRevoke) {
          await revokeUserDevice(userId, device['device_id']);
        }
      }

      return true;
    } catch (e) {
      print('❌ Erreur application limite appareils: $e');
      return false;
    }
  }

  // ==================== UTILITAIRES ====================

  /// Formater la date pour l'affichage
  String formatDate(String? dateStr) {
    if (dateStr == null) return 'Non défini';

    try {
      final date = DateTime.parse(dateStr);
      return '${date.day.toString().padLeft(2, '0')}/'
          '${date.month.toString().padLeft(2, '0')}/'
          '${date.year}';
    } catch (e) {
      return 'Date invalide';
    }
  }

  /// Calculer les jours restants
  int getDaysRemaining(String? endDateStr) {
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

  /// Obtenir la couleur selon le statut
  String getStatusColor(String status) {
    switch (status.toLowerCase()) {
      case 'active':
        return '#4CAF50'; // Vert
      case 'pending':
        return '#FF9800'; // Orange
      case 'suspended':
        return '#F44336'; // Rouge
      case 'expired':
        return '#9E9E9E'; // Gris
      default:
        return '#2196F3'; // Bleu
    }
  }

  /// Obtenir l'icône selon le statut
  String getStatusIcon(String status) {
    switch (status.toLowerCase()) {
      case 'active':
        return '✅';
      case 'pending':
        return '⏳';
      case 'suspended':
        return '⛔';
      case 'expired':
        return '❌';
      default:
        return '❓';
    }
  }
}

import 'dart:io';
import 'package:device_info_plus/device_info_plus.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:uuid/uuid.dart';
import '../utils/local_storage.dart' as AppLocalStorage;

class DeviceRegistrationService {
  static final DeviceRegistrationService _instance = DeviceRegistrationService._internal();
  factory DeviceRegistrationService() => _instance;
  DeviceRegistrationService._internal();

  static DeviceRegistrationService get instance => _instance;

  final _supabase = Supabase.instance.client;
  final _deviceInfo = DeviceInfoPlugin();
  final _uuid = const Uuid();

  /// Enregistrer l'appareil actuel pour l'utilisateur connecté
  Future<bool> registerCurrentDevice() async {
    try {
      final user = _supabase.auth.currentUser;
      if (user == null) {
        print('❌ Aucun utilisateur connecté pour enregistrer l\'appareil');
        return false;
      }

      // Obtenir les informations de l'appareil
      final deviceInfo = await _getDeviceInfo();
      
      // Obtenir ou générer un ID unique pour cet appareil
      final deviceId = await _getOrCreateDeviceId();

      print('📱 Enregistrement appareil: ${deviceInfo['device_name']} (${deviceInfo['platform']})');

      // Vérifier si l'appareil existe déjà
      final existingDevice = await _supabase
          .from('user_devices')
          .select('*')
          .eq('user_id', user.id)
          .eq('device_id', deviceId)
          .maybeSingle();

      if (existingDevice != null) {
        // Vérifier si l'appareil est autorisé
        final isAuthorized = existingDevice['is_authorized'] == true;

        if (!isAuthorized) {
          print('❌ Appareil suspendu - connexion refusée');
          throw Exception('🚫 Pas d\'accès avec cet appareil pour ce compte.\n\nVotre appareil a été suspendu par l\'administrateur.\nContactez l\'administrateur pour réactiver l\'accès.');
        }

        // Mettre à jour la dernière connexion
        await _supabase
            .from('user_devices')
            .update({
              'last_login_at': DateTime.now().toIso8601String(),
              'is_current_device': true,
            })
            .eq('user_id', user.id)
            .eq('device_id', deviceId);

        // Marquer les autres appareils comme non-actuels
        await _supabase
            .from('user_devices')
            .update({'is_current_device': false})
            .eq('user_id', user.id)
            .neq('device_id', deviceId);

        print('✅ Appareil existant autorisé - connexion mise à jour');
        return true;
      }

      // Compter les appareils autorisés existants
      final authorizedDevices = await _supabase
          .from('user_devices')
          .select('*')
          .eq('user_id', user.id)
          .eq('is_authorized', true);

      final authorizedCount = (authorizedDevices as List).length;
      const maxDevices = 3; // Limite par défaut

      // Autoriser automatiquement si c'est le premier appareil, sinon demander autorisation
      final isAuthorized = authorizedCount == 0;

      // Si ce n'est pas le premier appareil et qu'on dépasse la limite, refuser
      if (!isAuthorized && authorizedCount >= maxDevices) {
        print('❌ Limite d\'appareils atteinte - nouvel appareil refusé');
        throw Exception('🚫 Pas d\'accès avec cet appareil pour ce compte.\n\nLimite d\'appareils atteinte ($authorizedCount/$maxDevices).\nContactez l\'administrateur pour autoriser cet appareil.');
      }

      // Insérer le nouvel appareil
      await _supabase.from('user_devices').insert({
        'user_id': user.id,
        'device_id': deviceId,
        'device_name': deviceInfo['device_name'],
        'device_type': deviceInfo['device_type'],
        'platform': deviceInfo['platform'],
        'app_version': deviceInfo['app_version'],
        'os_version': deviceInfo['os_version'],
        'is_authorized': isAuthorized,
        'is_current_device': true,
        'first_login_at': DateTime.now().toIso8601String(),
        'last_login_at': DateTime.now().toIso8601String(),
      });

      // Marquer les autres appareils comme non-actuels
      await _supabase
          .from('user_devices')
          .update({'is_current_device': false})
          .eq('user_id', user.id)
          .neq('device_id', deviceId);

      if (isAuthorized) {
        print('✅ Nouvel appareil enregistré: AUTORISÉ');
        return true;
      } else {
        print('⏳ Nouvel appareil enregistré: EN ATTENTE D\'AUTORISATION');
        throw Exception('🚫 Pas d\'accès avec cet appareil pour ce compte.\n\nVotre appareil est en attente d\'autorisation.\nContactez l\'administrateur pour autoriser cet appareil.');
      }

    } catch (e) {
      print('❌ Erreur lors de l\'enregistrement de l\'appareil: $e');
      return false;
    }
  }

  /// Vérifier si l'appareil actuel est autorisé
  Future<bool> isCurrentDeviceAuthorized() async {
    try {
      final user = _supabase.auth.currentUser;
      if (user == null) return false;

      final deviceId = await _getOrCreateDeviceId();

      final device = await _supabase
          .from('user_devices')
          .select('is_authorized')
          .eq('user_id', user.id)
          .eq('device_id', deviceId)
          .maybeSingle();

      return device?['is_authorized'] ?? false;
    } catch (e) {
      print('❌ Erreur vérification autorisation appareil: $e');
      return false;
    }
  }

  /// Obtenir les informations de l'appareil actuel
  Future<Map<String, String>> _getDeviceInfo() async {
    try {
      if (Platform.isAndroid) {
        final androidInfo = await _deviceInfo.androidInfo;
        return {
          'device_name': '${androidInfo.brand} ${androidInfo.model}',
          'device_type': 'mobile',
          'platform': 'android',
          'app_version': '1.0.0',
          'os_version': 'Android ${androidInfo.version.release}',
        };
      } else if (Platform.isIOS) {
        final iosInfo = await _deviceInfo.iosInfo;
        return {
          'device_name': '${iosInfo.name} (${iosInfo.model})',
          'device_type': 'mobile',
          'platform': 'ios',
          'app_version': '1.0.0',
          'os_version': 'iOS ${iosInfo.systemVersion}',
        };
      } else if (Platform.isWindows) {
        final windowsInfo = await _deviceInfo.windowsInfo;
        return {
          'device_name': windowsInfo.computerName,
          'device_type': 'desktop',
          'platform': 'windows',
          'app_version': '1.0.0',
          'os_version': 'Windows',
        };
      } else if (Platform.isMacOS) {
        final macInfo = await _deviceInfo.macOsInfo;
        return {
          'device_name': macInfo.computerName,
          'device_type': 'desktop',
          'platform': 'macos',
          'app_version': '1.0.0',
          'os_version': 'macOS ${macInfo.osRelease}',
        };
      } else {
        return {
          'device_name': 'Appareil Web',
          'device_type': 'web',
          'platform': 'web',
          'app_version': '1.0.0',
          'os_version': 'Web Browser',
        };
      }
    } catch (e) {
      print('❌ Erreur récupération info appareil: $e');
      return {
        'device_name': 'Appareil Inconnu',
        'device_type': 'unknown',
        'platform': 'unknown',
        'app_version': '1.0.0',
        'os_version': 'Unknown',
      };
    }
  }

  /// Obtenir ou créer un ID unique pour cet appareil
  Future<String> _getOrCreateDeviceId() async {
    try {
      // Essayer de récupérer l'ID stocké localement
      String? deviceId = await AppLocalStorage.AppLocalStorage.getString('device_id');

      if (deviceId == null || deviceId.isEmpty) {
        // Générer un nouvel ID unique
        deviceId = _uuid.v4();
        await AppLocalStorage.AppLocalStorage.setString('device_id', deviceId);
        print('📱 Nouvel ID appareil généré: $deviceId');
      } else {
        print('📱 ID appareil existant: $deviceId');
      }
      
      return deviceId;
    } catch (e) {
      print('❌ Erreur génération ID appareil: $e');
      return _uuid.v4(); // Fallback
    }
  }

  /// Obtenir l'ID de l'appareil actuel (méthode publique)
  Future<String> getDeviceId() async {
    return await _getOrCreateDeviceId();
  }

  /// Vérifier si l'appareil actuel est autorisé
  Future<bool> checkDeviceAuthorization() async {
    try {
      final user = _supabase.auth.currentUser;
      if (user == null) {
        print('❌ DEVICE_AUTH: Aucun utilisateur connecté');
        return false;
      }

      final deviceId = await _getOrCreateDeviceId();
      print('🔍 DEVICE_AUTH: Vérification autorisation pour appareil: $deviceId');
      print('🔍 DEVICE_AUTH: Utilisateur: ${user.email} (${user.id})');

      final device = await _supabase
          .from('user_devices')
          .select('is_authorized, device_name, last_login_at')
          .eq('user_id', user.id)
          .eq('device_id', deviceId)
          .maybeSingle();

      print('📊 DEVICE_AUTH: Réponse base de données: $device');

      if (device == null) {
        print('❌ DEVICE_AUTH: Appareil non trouvé dans la base');
        return false;
      }

      final isAuthorized = device['is_authorized'] == true;
      final deviceName = device['device_name'] ?? 'Inconnu';
      final lastLogin = device['last_login_at'] ?? 'Jamais';

      print('📱 DEVICE_AUTH: Statut appareil: ${isAuthorized ? "AUTORISÉ" : "SUSPENDU"}');
      print('📱 DEVICE_AUTH: Nom appareil: $deviceName');
      print('📱 DEVICE_AUTH: Dernière connexion: $lastLogin');

      if (!isAuthorized) {
        print('🚫 DEVICE_AUTH: APPAREIL SUSPENDU - RETOUR FALSE');
      } else {
        print('✅ DEVICE_AUTH: APPAREIL AUTORISÉ - RETOUR TRUE');
      }

      return isAuthorized;
    } catch (e) {
      print('❌ DEVICE_AUTH: Erreur vérification autorisation: $e');
      print('🔍 DEVICE_AUTH: Type d\'erreur: ${e.runtimeType}');
      return false;
    }
  }

  /// Mettre à jour la dernière connexion sans enregistrer un nouvel appareil
  Future<void> updateLastLogin() async {
    try {
      final user = _supabase.auth.currentUser;
      if (user == null) return;

      final deviceId = await _getOrCreateDeviceId();

      await _supabase
          .from('user_devices')
          .update({
            'last_login_at': DateTime.now().toIso8601String(),
            'is_current_device': true,
          })
          .eq('user_id', user.id)
          .eq('device_id', deviceId);

      // Marquer les autres appareils comme non-actuels
      await _supabase
          .from('user_devices')
          .update({'is_current_device': false})
          .eq('user_id', user.id)
          .neq('device_id', deviceId);

      print('✅ Dernière connexion mise à jour');
    } catch (e) {
      print('❌ Erreur mise à jour connexion: $e');
    }
  }

  /// Déconnecter l'appareil actuel
  Future<void> disconnectCurrentDevice() async {
    try {
      final user = _supabase.auth.currentUser;
      if (user == null) return;

      final deviceId = await _getOrCreateDeviceId();

      await _supabase
          .from('user_devices')
          .update({'is_current_device': false})
          .eq('user_id', user.id)
          .eq('device_id', deviceId);

      print('📱 Appareil déconnecté');
    } catch (e) {
      print('❌ Erreur déconnexion appareil: $e');
    }
  }
}

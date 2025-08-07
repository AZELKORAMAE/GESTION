import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:device_info_plus/device_info_plus.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../models/device_model.dart';

class DeviceService {
  static final SupabaseClient _supabase = Supabase.instance.client;
  static String? _currentDeviceId;

  /// Obtenir l'ID unique de l'appareil actuel
  static Future<String> getCurrentDeviceId() async {
    if (_currentDeviceId != null) return _currentDeviceId!;

    final deviceInfo = DeviceInfoPlugin();
    
    try {
      if (kIsWeb) {
        final webInfo = await deviceInfo.webBrowserInfo;
        _currentDeviceId = '${webInfo.browserName}_${webInfo.userAgent?.hashCode}';
      } else if (Platform.isAndroid) {
        final androidInfo = await deviceInfo.androidInfo;
        _currentDeviceId = androidInfo.id;
      } else if (Platform.isIOS) {
        final iosInfo = await deviceInfo.iosInfo;
        _currentDeviceId = iosInfo.identifierForVendor ?? 'ios_${DateTime.now().millisecondsSinceEpoch}';
      } else if (Platform.isWindows) {
        final windowsInfo = await deviceInfo.windowsInfo;
        _currentDeviceId = windowsInfo.computerName;
      } else if (Platform.isMacOS) {
        final macInfo = await deviceInfo.macOsInfo;
        _currentDeviceId = macInfo.systemGUID ?? 'mac_${DateTime.now().millisecondsSinceEpoch}';
      } else {
        _currentDeviceId = 'unknown_${DateTime.now().millisecondsSinceEpoch}';
      }
    } catch (e) {
      _currentDeviceId = 'fallback_${DateTime.now().millisecondsSinceEpoch}';
    }

    return _currentDeviceId!;
  }

  /// Obtenir les informations de l'appareil actuel
  static Future<Map<String, String>> getCurrentDeviceInfo() async {
    final deviceInfo = DeviceInfoPlugin();
    final packageInfo = await PackageInfo.fromPlatform();

    String deviceName = 'Appareil inconnu';
    String deviceType = 'mobile';
    String platform = 'unknown';
    String osVersion = 'unknown';

    try {
      if (kIsWeb) {
        final webInfo = await deviceInfo.webBrowserInfo;
        deviceName = '${webInfo.browserName} ${webInfo.platform}';
        deviceType = 'web';
        platform = 'web';
        osVersion = webInfo.userAgent ?? 'unknown';
      } else if (Platform.isAndroid) {
        final androidInfo = await deviceInfo.androidInfo;
        deviceName = '${androidInfo.brand} ${androidInfo.model}';
        deviceType = androidInfo.isPhysicalDevice ? 'mobile' : 'emulator';
        platform = 'android';
        osVersion = 'Android ${androidInfo.version.release}';
      } else if (Platform.isIOS) {
        final iosInfo = await deviceInfo.iosInfo;
        deviceName = '${iosInfo.name} ${iosInfo.model}';
        deviceType = iosInfo.isPhysicalDevice ? 'mobile' : 'simulator';
        platform = 'ios';
        osVersion = 'iOS ${iosInfo.systemVersion}';
      } else if (Platform.isWindows) {
        final windowsInfo = await deviceInfo.windowsInfo;
        deviceName = windowsInfo.computerName;
        deviceType = 'desktop';
        platform = 'windows';
        osVersion = 'Windows ${windowsInfo.majorVersion}.${windowsInfo.minorVersion}';
      } else if (Platform.isMacOS) {
        final macInfo = await deviceInfo.macOsInfo;
        deviceName = macInfo.computerName;
        deviceType = 'desktop';
        platform = 'macos';
        osVersion = 'macOS ${macInfo.osRelease}';
      }
    } catch (e) {
      print('Erreur lors de la récupération des infos appareil: $e');
    }

    return {
      'deviceName': deviceName,
      'deviceType': deviceType,
      'platform': platform,
      'osVersion': osVersion,
      'appVersion': packageInfo.version,
    };
  }

  /// Enregistrer ou mettre à jour l'appareil actuel
  static Future<DeviceModel?> registerCurrentDevice(String userId) async {
    try {
      final deviceId = await getCurrentDeviceId();
      final deviceInfo = await getCurrentDeviceInfo();
      final now = DateTime.now();

      // Vérifier si l'appareil existe déjà
      final existingResponse = await _supabase
          .from('user_devices')
          .select()
          .eq('user_id', userId)
          .eq('device_id', deviceId)
          .maybeSingle();

      if (existingResponse != null) {
        // Mettre à jour l'appareil existant
        final updateResponse = await _supabase
            .from('user_devices')
            .update({
              'last_login_at': now.toIso8601String(),
              'app_version': deviceInfo['appVersion'],
              'os_version': deviceInfo['osVersion'],
              'updated_at': now.toIso8601String(),
            })
            .eq('id', existingResponse['id'])
            .select()
            .single();

        return DeviceModel.fromJson(updateResponse);
      } else {
        // Créer un nouvel appareil
        final insertResponse = await _supabase
            .from('user_devices')
            .insert({
              'user_id': userId,
              'device_id': deviceId,
              'device_name': deviceInfo['deviceName'],
              'device_type': deviceInfo['deviceType'],
              'platform': deviceInfo['platform'],
              'app_version': deviceInfo['appVersion'],
              'os_version': deviceInfo['osVersion'],
              'is_authorized': false, // Par défaut non autorisé
              'is_current_device': true,
              'first_login_at': now.toIso8601String(),
              'last_login_at': now.toIso8601String(),
              'created_at': now.toIso8601String(),
              'updated_at': now.toIso8601String(),
            })
            .select()
            .single();

        return DeviceModel.fromJson(insertResponse);
      }
    } catch (e) {
      print('Erreur lors de l\'enregistrement de l\'appareil: $e');
      return null;
    }
  }

  /// Vérifier si l'appareil actuel est autorisé
  static Future<bool> isCurrentDeviceAuthorized(String userId) async {
    try {
      final deviceId = await getCurrentDeviceId();
      
      final response = await _supabase
          .from('user_devices')
          .select('is_authorized')
          .eq('user_id', userId)
          .eq('device_id', deviceId)
          .maybeSingle();

      return response?['is_authorized'] as bool? ?? false;
    } catch (e) {
      print('Erreur lors de la vérification de l\'autorisation: $e');
      return false;
    }
  }

  /// Obtenir tous les appareils d'un utilisateur
  static Future<List<DeviceModel>> getUserDevices(String userId) async {
    try {
      final currentDeviceId = await getCurrentDeviceId();
      
      final response = await _supabase
          .from('user_devices')
          .select()
          .eq('user_id', userId)
          .order('last_login_at', ascending: false);

      return (response as List).map((json) {
        final device = DeviceModel.fromJson(json);
        // Marquer l'appareil actuel
        return device.copyWith(
          isCurrentDevice: device.deviceId == currentDeviceId,
        );
      }).toList();
    } catch (e) {
      print('Erreur lors de la récupération des appareils: $e');
      return [];
    }
  }

  /// Autoriser un appareil
  static Future<bool> authorizeDevice(String deviceId, String userId) async {
    try {
      await _supabase
          .from('user_devices')
          .update({
            'is_authorized': true,
            'updated_at': DateTime.now().toIso8601String(),
          })
          .eq('device_id', deviceId)
          .eq('user_id', userId);

      return true;
    } catch (e) {
      print('Erreur lors de l\'autorisation de l\'appareil: $e');
      return false;
    }
  }

  /// Révoquer l'autorisation d'un appareil
  static Future<bool> revokeDeviceAuthorization(String deviceId, String userId) async {
    try {
      await _supabase
          .from('user_devices')
          .update({
            'is_authorized': false,
            'updated_at': DateTime.now().toIso8601String(),
          })
          .eq('device_id', deviceId)
          .eq('user_id', userId);

      return true;
    } catch (e) {
      print('Erreur lors de la révocation de l\'autorisation: $e');
      return false;
    }
  }

  /// Supprimer un appareil
  static Future<bool> removeDevice(String deviceId, String userId) async {
    try {
      await _supabase
          .from('user_devices')
          .delete()
          .eq('device_id', deviceId)
          .eq('user_id', userId);

      return true;
    } catch (e) {
      print('Erreur lors de la suppression de l\'appareil: $e');
      return false;
    }
  }

  /// Obtenir les appareils en attente d'autorisation
  static Future<List<DeviceModel>> getPendingDevices(String userId) async {
    try {
      final response = await _supabase
          .from('user_devices')
          .select()
          .eq('user_id', userId)
          .eq('is_authorized', false)
          .order('created_at', ascending: false);

      return (response as List).map((json) => DeviceModel.fromJson(json)).toList();
    } catch (e) {
      print('Erreur lors de la récupération des appareils en attente: $e');
      return [];
    }
  }

  /// Autoriser l'appareil actuel (pour le premier appareil d'un compte)
  static Future<bool> authorizeCurrentDevice(String userId) async {
    try {
      final deviceId = await getCurrentDeviceId();
      return await authorizeDevice(deviceId, userId);
    } catch (e) {
      print('Erreur lors de l\'autorisation de l\'appareil actuel: $e');
      return false;
    }
  }

  /// Nettoyer les anciens appareils (plus de 30 jours sans connexion)
  static Future<void> cleanupOldDevices(String userId) async {
    try {
      final thirtyDaysAgo = DateTime.now().subtract(const Duration(days: 30));
      
      await _supabase
          .from('user_devices')
          .delete()
          .eq('user_id', userId)
          .lt('last_login_at', thirtyDaysAgo.toIso8601String());
    } catch (e) {
      print('Erreur lors du nettoyage des anciens appareils: $e');
    }
  }
}

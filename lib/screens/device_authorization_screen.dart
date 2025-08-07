import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../services/device_registration_service.dart';
import '../services/auth_service.dart';
import '../utils/app_utils.dart';

class DeviceAuthorizationScreen extends StatefulWidget {
  const DeviceAuthorizationScreen({super.key});

  @override
  State<DeviceAuthorizationScreen> createState() => _DeviceAuthorizationScreenState();
}

class _DeviceAuthorizationScreenState extends State<DeviceAuthorizationScreen> {
  final _deviceService = DeviceRegistrationService.instance;
  final _authService = AuthService.instance;
  bool _isChecking = true;

  @override
  void initState() {
    super.initState();
    _checkDeviceAuthorization();
  }

  Future<void> _checkDeviceAuthorization() async {
    try {
      final isAuthorized = await _deviceService.isCurrentDeviceAuthorized();
      
      if (mounted) {
        if (isAuthorized) {
          // Appareil autorisé, rediriger vers l'accueil
          context.go('/');
        } else {
          // Appareil non autorisé, rester sur cet écran
          setState(() {
            _isChecking = false;
          });
        }
      }
    } catch (e) {
      if (mounted) {
        setState(() {
          _isChecking = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_isChecking) {
      return Scaffold(
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const CircularProgressIndicator(),
              const SizedBox(height: 16),
              Text(
                'Vérification de l\'autorisation...',
                style: Theme.of(context).textTheme.titleMedium,
              ),
            ],
          ),
        ),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('Autorisation Requise'),
        backgroundColor: Colors.orange,
        foregroundColor: Colors.white,
        automaticallyImplyLeading: false,
      ),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.security,
              size: 80,
              color: Colors.orange[600],
            ),
            const SizedBox(height: 24),
            Text(
              'Appareil Non Autorisé',
              style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.bold,
                color: Colors.orange[800],
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 16),
            Text(
              'Cet appareil n\'est pas encore autorisé à accéder à votre compte.',
              style: Theme.of(context).textTheme.bodyLarge,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 8),
            Text(
              'Veuillez contacter l\'administrateur pour autoriser cet appareil.',
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: Colors.grey[600],
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 32),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Icon(
                          Icons.info_outline,
                          color: Colors.blue[600],
                          size: 20,
                        ),
                        const SizedBox(width: 8),
                        Text(
                          'Informations',
                          style: Theme.of(context).textTheme.titleSmall?.copyWith(
                            fontWeight: FontWeight.w600,
                            color: Colors.blue[800],
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    Text(
                      '• Votre appareil a été enregistré automatiquement\n'
                      '• Un administrateur doit l\'autoriser manuellement\n'
                      '• Vous recevrez une notification une fois autorisé\n'
                      '• En attendant, vous ne pouvez pas accéder à l\'application',
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: Colors.grey[700],
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 32),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: _checkDeviceAuthorization,
                    icon: const Icon(Icons.refresh),
                    label: const Text('Vérifier'),
                    style: OutlinedButton.styleFrom(
                      foregroundColor: Colors.blue,
                      padding: const EdgeInsets.symmetric(vertical: 12),
                    ),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: _signOut,
                    icon: const Icon(Icons.logout),
                    label: const Text('Se Déconnecter'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.red,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 12),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  void _signOut() async {
    try {
      await _authService.signOut();
      if (mounted) {
        AppUtils.showSnackBar(
          context,
          'Déconnexion réussie',
          isError: false,
        );
        context.go('/login');
      }
    } catch (e) {
      if (mounted) {
        AppUtils.showSnackBar(
          context,
          'Erreur lors de la déconnexion: $e',
          isError: true,
        );
      }
    }
  }
}

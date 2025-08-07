import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:provider/provider.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:responsive_framework/responsive_framework.dart';

import 'config/supabase_config.dart';
import 'config/app_theme.dart';
import 'config/app_router.dart';
import 'l10n/app_localizations.dart';
import 'providers/auth_provider.dart';
import 'providers/product_provider.dart';
import 'providers/category_provider.dart';
import 'providers/client_provider.dart';
import 'providers/supplier_provider.dart';
import 'providers/invoice_provider.dart';
import 'providers/dashboard_provider.dart';
import 'providers/settings_provider.dart';
import 'providers/expense_provider.dart';
import 'providers/device_provider.dart';
import 'services/local_storage_service.dart';
import 'services/device_registration_service.dart';
import 'utils/local_storage.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Initialiser Supabase
  await Supabase.initialize(
    url: SupabaseConfig.url,
    anonKey: SupabaseConfig.anonKey,
  );

  // Initialiser le stockage local
  try {
    await LocalStorageService.instance.initialize();
    await AppLocalStorage.init();
    print('✅ Stockage local initialisé');
  } catch (e) {
    print('❌ Erreur initialisation stockage local: $e');
  }

  // Vérifier l'autorisation de l'appareil si un utilisateur est connecté
  try {
    final user = Supabase.instance.client.auth.currentUser;
    if (user != null) {
      print('✅ Utilisateur connecté détecté, vérification autorisation appareil...');
      final isAuthorized = await DeviceRegistrationService.instance.checkDeviceAuthorization();

      if (!isAuthorized) {
        print('❌ Appareil suspendu - déconnexion forcée au démarrage');
        await Supabase.instance.client.auth.signOut();
        print('🔒 Utilisateur déconnecté car appareil suspendu');

        // L'utilisateur sera redirigé vers l'écran de connexion
        // Le message d'erreur sera géré par le provider
      } else {
        print('✅ Appareil autorisé - mise à jour connexion');
        await DeviceRegistrationService.instance.updateLastLogin();
      }
    }
  } catch (e) {
    print('❌ Erreur vérification appareil: $e');
    // En cas d'erreur, déconnecter par sécurité
    try {
      await Supabase.instance.client.auth.signOut();
    } catch (_) {}
  }

  runApp(const StockManagementApp());
}

class StockManagementApp extends StatelessWidget {
  const StockManagementApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AuthProvider()),
        ChangeNotifierProvider(create: (_) => ProductProvider()),
        ChangeNotifierProvider(create: (_) => CategoryProvider()),
        ChangeNotifierProvider(create: (_) => ClientProvider()),
        ChangeNotifierProvider(create: (_) => SupplierProvider()),
        ChangeNotifierProvider(create: (_) => InvoiceProvider()),
        ChangeNotifierProvider(create: (_) => DashboardProvider()),
        ChangeNotifierProvider(create: (_) => SettingsProvider()),
        ChangeNotifierProvider(create: (_) => ExpenseProvider()),
        ChangeNotifierProvider(create: (_) => DeviceProvider()),
      ],
      child: Consumer<SettingsProvider>(
        builder: (context, settings, child) {
          return MaterialApp.router(
            title: 'Gestion de Stock',
            debugShowCheckedModeBanner: false,
            theme: AppTheme.lightTheme,
            darkTheme: AppTheme.darkTheme,
            themeMode: settings.themeMode,
            locale: Locale(settings.languageCode),
            localizationsDelegates: const [
              AppLocalizations.delegate,
              GlobalMaterialLocalizations.delegate,
              GlobalWidgetsLocalizations.delegate,
              GlobalCupertinoLocalizations.delegate,
            ],
            supportedLocales: AppLocalizations.supportedLocales,
            routerConfig: AppRouter.router,
            builder: (context, child) => ResponsiveBreakpoints.builder(
              child: child!,
              breakpoints: [
                const Breakpoint(start: 0, end: 450, name: MOBILE),
                const Breakpoint(start: 451, end: 800, name: TABLET),
                const Breakpoint(start: 801, end: 1920, name: DESKTOP),
                const Breakpoint(start: 1921, end: double.infinity, name: '4K'),
              ],
            ),
          );
        },
      ),
    );
  }
}

// Extension pour accéder facilement à Supabase
extension SupabaseExtension on BuildContext {
  SupabaseClient get supabase => Supabase.instance.client;
}

// Constantes globales
class AppConstants {
  static const String appName = 'Gestion de Stock';
  static const String appVersion = '1.0.0';

  // Couleurs principales
  static const Color primaryColor = Color(0xFF2196F3);
  static const Color secondaryColor = Color(0xFF03DAC6);
  static const Color errorColor = Color(0xFFB00020);
  static const Color successColor = Color(0xFF4CAF50);
  static const Color warningColor = Color(0xFFFF9800);

  // Tailles
  static const double borderRadius = 12.0;
  static const double cardElevation = 4.0;
  static const double iconSize = 24.0;

  // Animations
  static const Duration animationDuration = Duration(milliseconds: 300);

  // Pagination
  static const int itemsPerPage = 20;

  // Seuils par défaut
  static const int defaultStockThreshold = 10;
}

// Utilitaires globaux
class AppUtils {
  static String formatCurrency(double amount) {
    return '${amount.toStringAsFixed(2)} DH';
  }

  static String formatDate(DateTime date) {
    return '${date.day}/${date.month}/${date.year}';
  }

  static String formatDateShort(DateTime date) {
    return '${date.day}/${date.month}';
  }

  static String formatDateTime(DateTime dateTime) {
    return '${formatDate(dateTime)} ${dateTime.hour}:${dateTime.minute.toString().padLeft(2, '0')}';
  }

  static void showSnackBar(BuildContext context, String message,
      {bool isError = false}) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor:
            isError ? AppConstants.errorColor : AppConstants.successColor,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppConstants.borderRadius),
        ),
      ),
    );
  }

  static Future<bool> showConfirmDialog(
    BuildContext context,
    String title,
    String content,
  ) async {
    return await showDialog<bool>(
          context: context,
          builder: (context) => AlertDialog(
            title: Text(title),
            content: Text(content),
            actions: [
              TextButton(
                onPressed: () => Navigator.of(context).pop(false),
                child: const Text('Annuler'),
              ),
              ElevatedButton(
                onPressed: () => Navigator.of(context).pop(true),
                child: const Text('Confirmer'),
              ),
            ],
          ),
        ) ??
        false;
  }
}

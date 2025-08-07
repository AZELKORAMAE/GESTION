import 'package:flutter/material.dart';

class AppLocalizations {
  final Locale locale;

  AppLocalizations(this.locale);

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  static const List<Locale> supportedLocales = [
    Locale('fr', ''),
    Locale('en', ''),
    Locale('ar', ''),
  ];

  // Navigation
  String get dashboard => _localizedValues[locale.languageCode]!['dashboard']!;
  String get products => _localizedValues[locale.languageCode]!['products']!;
  String get invoices => _localizedValues[locale.languageCode]!['invoices']!;
  String get clients => _localizedValues[locale.languageCode]!['clients']!;
  String get suppliers => _localizedValues[locale.languageCode]!['suppliers']!;
  String get settings => _localizedValues[locale.languageCode]!['settings']!;
  String get more => _localizedValues[locale.languageCode]!['more']!;

  // Dashboard
  String get todayRevenue =>
      _localizedValues[locale.languageCode]!['todayRevenue']!;
  String get totalProducts =>
      _localizedValues[locale.languageCode]!['totalProducts']!;
  String get totalClients =>
      _localizedValues[locale.languageCode]!['totalClients']!;
  String get lowStock => _localizedValues[locale.languageCode]!['lowStock']!;
  String get recentActivities =>
      _localizedValues[locale.languageCode]!['recentActivities']!;
  String get viewAll => _localizedValues[locale.languageCode]!['viewAll']!;
  String get noRecentActivity =>
      _localizedValues[locale.languageCode]!['noRecentActivity']!;
  String get weeklyRevenue =>
      _localizedValues[locale.languageCode]!['weeklyRevenue']!;
  String get salesByProduct =>
      _localizedValues[locale.languageCode]!['salesByProduct']!;
  String get stockByCategory =>
      _localizedValues[locale.languageCode]!['stockByCategory']!;

  // Common
  String get add => _localizedValues[locale.languageCode]!['add']!;
  String get edit => _localizedValues[locale.languageCode]!['edit']!;
  String get delete => _localizedValues[locale.languageCode]!['delete']!;
  String get save => _localizedValues[locale.languageCode]!['save']!;
  String get cancel => _localizedValues[locale.languageCode]!['cancel']!;
  String get confirm => _localizedValues[locale.languageCode]!['confirm']!;
  String get search => _localizedValues[locale.languageCode]!['search']!;
  String get filter => _localizedValues[locale.languageCode]!['filter']!;
  String get name => _localizedValues[locale.languageCode]!['name']!;
  String get description =>
      _localizedValues[locale.languageCode]!['description']!;
  String get price => _localizedValues[locale.languageCode]!['price']!;
  String get quantity => _localizedValues[locale.languageCode]!['quantity']!;
  String get total => _localizedValues[locale.languageCode]!['total']!;
  String get date => _localizedValues[locale.languageCode]!['date']!;
  String get status => _localizedValues[locale.languageCode]!['status']!;

  // Products
  String get addProduct =>
      _localizedValues[locale.languageCode]!['addProduct']!;
  String get editProduct =>
      _localizedValues[locale.languageCode]!['editProduct']!;
  String get productName =>
      _localizedValues[locale.languageCode]!['productName']!;
  String get productDescription =>
      _localizedValues[locale.languageCode]!['productDescription']!;
  String get salePrice => _localizedValues[locale.languageCode]!['salePrice']!;
  String get purchasePrice =>
      _localizedValues[locale.languageCode]!['purchasePrice']!;
  String get stock => _localizedValues[locale.languageCode]!['stock']!;
  String get category => _localizedValues[locale.languageCode]!['category']!;
  String get barcode => _localizedValues[locale.languageCode]!['barcode']!;
  String get unit => _localizedValues[locale.languageCode]!['unit']!;
  String get threshold => _localizedValues[locale.languageCode]!['threshold']!;

  // Product Form Fields
  String get basicInfo => _localizedValues[locale.languageCode]!['basicInfo']!;
  String get priceStock => _localizedValues[locale.languageCode]!['priceStock']!;
  String get advancedOptions => _localizedValues[locale.languageCode]!['advancedOptions']!;
  String get productNameRequired => _localizedValues[locale.languageCode]!['productNameRequired']!;
  String get productNameHint => _localizedValues[locale.languageCode]!['productNameHint']!;
  String get descriptionHint => _localizedValues[locale.languageCode]!['descriptionHint']!;
  String get noCategory => _localizedValues[locale.languageCode]!['noCategory']!;
  String get barcodeHint => _localizedValues[locale.languageCode]!['barcodeHint']!;
  String get sku => _localizedValues[locale.languageCode]!['sku']!;
  String get skuHint => _localizedValues[locale.languageCode]!['skuHint']!;
  String get scanBarcodeTooltip => _localizedValues[locale.languageCode]!['scanBarcodeTooltip']!;
  String get generateBarcodeTooltip => _localizedValues[locale.languageCode]!['generateBarcodeTooltip']!;
  String get printBarcodeTooltip => _localizedValues[locale.languageCode]!['printBarcodeTooltip']!;
  String get purchasePriceRequired => _localizedValues[locale.languageCode]!['purchasePriceRequired']!;
  String get purchasePriceHint => _localizedValues[locale.languageCode]!['purchasePriceHint']!;
  String get salePriceRequired => _localizedValues[locale.languageCode]!['salePriceRequired']!;
  String get salePriceHint => _localizedValues[locale.languageCode]!['salePriceHint']!;
  String get invalidPrice => _localizedValues[locale.languageCode]!['invalidPrice']!;
  String get stockQuantityRequired => _localizedValues[locale.languageCode]!['stockQuantityRequired']!;
  String get stockQuantityHint => _localizedValues[locale.languageCode]!['stockQuantityHint']!;
  String get invalidQuantity => _localizedValues[locale.languageCode]!['invalidQuantity']!;
  String get stockAlertThreshold => _localizedValues[locale.languageCode]!['stockAlertThreshold']!;
  String get stockAlertThresholdHint => _localizedValues[locale.languageCode]!['stockAlertThresholdHint']!;
  String get stockAlertThresholdHelper => _localizedValues[locale.languageCode]!['stockAlertThresholdHelper']!;
  String get thresholdRequired => _localizedValues[locale.languageCode]!['thresholdRequired']!;
  String get invalidThreshold => _localizedValues[locale.languageCode]!['invalidThreshold']!;
  String get activeProduct => _localizedValues[locale.languageCode]!['activeProduct']!;
  String get activeProductDescription => _localizedValues[locale.languageCode]!['activeProductDescription']!;
  String get productImage => _localizedValues[locale.languageCode]!['productImage']!;
  String get chooseImage => _localizedValues[locale.languageCode]!['chooseImage']!;
  String get takePhoto => _localizedValues[locale.languageCode]!['takePhoto']!;
  String get removeImage => _localizedValues[locale.languageCode]!['removeImage']!;
  String get noImageSelected => _localizedValues[locale.languageCode]!['noImageSelected']!;
  String get profitPerUnit => _localizedValues[locale.languageCode]!['profitPerUnit']!;
  String get productDetails => _localizedValues[locale.languageCode]!['productDetails']!;
  String get productStatus => _localizedValues[locale.languageCode]!['productStatus']!;
  String get active => _localizedValues[locale.languageCode]!['active']!;
  String get inactive => _localizedValues[locale.languageCode]!['inactive']!;
  String get modifiedOn => _localizedValues[locale.languageCode]!['modifiedOn']!;
  String get noDescription => _localizedValues[locale.languageCode]!['noDescription']!;
  String get notDefined => _localizedValues[locale.languageCode]!['notDefined']!;

  // Messages de succès et d'erreur
  String get productCreatedSuccess => _localizedValues[locale.languageCode]!['productCreatedSuccess']!;
  String get productUpdatedSuccess => _localizedValues[locale.languageCode]!['productUpdatedSuccess']!;
  String get saveError => _localizedValues[locale.languageCode]!['saveError']!;
  String get saveErrorMessage => _localizedValues[locale.languageCode]!['saveErrorMessage']!;

  // Actions rapides et autres
  String get quickActions => _localizedValues[locale.languageCode]!['quickActions']!;
  String get adjustStock => _localizedValues[locale.languageCode]!['adjustStock']!;
  String get stockAdjustment => _localizedValues[locale.languageCode]!['stockAdjustment']!;
  String get addStock => _localizedValues[locale.languageCode]!['addStock']!;
  String get removeStock => _localizedValues[locale.languageCode]!['removeStock']!;
  String get setStock => _localizedValues[locale.languageCode]!['setStock']!;
  String get newQuantity => _localizedValues[locale.languageCode]!['newQuantity']!;
  String get reason => _localizedValues[locale.languageCode]!['reason']!;
  String get reasonHint => _localizedValues[locale.languageCode]!['reasonHint']!;
  String get userNotConnected => _localizedValues[locale.languageCode]!['userNotConnected']!;
  String get existingProductDialog => _localizedValues[locale.languageCode]!['existingProductDialog']!;
  String get existingProductMessage => _localizedValues[locale.languageCode]!['existingProductMessage']!;

  // Import et messages
  String get productsFoundInExcel => _localizedValues[locale.languageCode]!['productsFoundInExcel']!;
  String get noProductsFoundInExcel => _localizedValues[locale.languageCode]!['noProductsFoundInExcel']!;
  String get errorReadingFile => _localizedValues[locale.languageCode]!['errorReadingFile']!;
  String get selectCategory => _localizedValues[locale.languageCode]!['selectCategory']!;
  String get supportedFileFormats => _localizedValues[locale.languageCode]!['supportedFileFormats']!;
  String get acceptedFormats => _localizedValues[locale.languageCode]!['acceptedFormats']!;
  String get requiredColumns => _localizedValues[locale.languageCode]!['requiredColumns']!;
  String get optionalColumns => _localizedValues[locale.languageCode]!['optionalColumns']!;
  String get productNameRequiredForImport => _localizedValues[locale.languageCode]!['productNameRequiredForImport']!;
  String get barcodeColumn => _localizedValues[locale.languageCode]!['barcodeColumn']!;
  String get imageColumn => _localizedValues[locale.languageCode]!['imageColumn']!;
  String get descriptionColumn => _localizedValues[locale.languageCode]!['descriptionColumn']!;
  String get purchasePriceColumn => _localizedValues[locale.languageCode]!['purchasePriceColumn']!;
  String get salePriceColumn => _localizedValues[locale.languageCode]!['salePriceColumn']!;
  String get stockColumn => _localizedValues[locale.languageCode]!['stockColumn']!;
  String get unitColumn => _localizedValues[locale.languageCode]!['unitColumn']!;

  // Settings
  String get theme => _localizedValues[locale.languageCode]!['theme']!;
  String get language => _localizedValues[locale.languageCode]!['language']!;
  String get scanSound => _localizedValues[locale.languageCode]!['scanSound']!;
  String get companySettings =>
      _localizedValues[locale.languageCode]!['companySettings']!;
  String get companyName =>
      _localizedValues[locale.languageCode]!['companyName']!;
  String get companyLogo =>
      _localizedValues[locale.languageCode]!['companyLogo']!;
  String get administration =>
      _localizedValues[locale.languageCode]!['administration']!;
  String get globalProducts =>
      _localizedValues[locale.languageCode]!['globalProducts']!;
  String get userManagement =>
      _localizedValues[locale.languageCode]!['userManagement']!;

  // Themes
  String get lightTheme =>
      _localizedValues[locale.languageCode]!['lightTheme']!;
  String get darkTheme => _localizedValues[locale.languageCode]!['darkTheme']!;
  String get systemTheme =>
      _localizedValues[locale.languageCode]!['systemTheme']!;

  // Sounds
  String get classicBeep =>
      _localizedValues[locale.languageCode]!['classicBeep']!;
  String get success => _localizedValues[locale.languageCode]!['success']!;
  String get notification =>
      _localizedValues[locale.languageCode]!['notification']!;
  String get cashRegister =>
      _localizedValues[locale.languageCode]!['cashRegister']!;
  String get noSound => _localizedValues[locale.languageCode]!['noSound']!;

  // Messages
  String get chooseLanguage =>
      _localizedValues[locale.languageCode]!['chooseLanguage']!;
  String get chooseTheme =>
      _localizedValues[locale.languageCode]!['chooseTheme']!;
  String get chooseScanSound =>
      _localizedValues[locale.languageCode]!['chooseScanSound']!;
  String get testSound => _localizedValues[locale.languageCode]!['testSound']!;

  // Navigation supplémentaire
  String get categories =>
      _localizedValues[locale.languageCode]!['categories']!;
  String get home => _localizedValues[locale.languageCode]!['home']!;
  String get reports => _localizedValues[locale.languageCode]!['reports']!;
  String get pos => _localizedValues[locale.languageCode]!['pos']!;

  // Dépenses
  String get expenses => _localizedValues[locale.languageCode]!['expenses']!;
  String get addExpense =>
      _localizedValues[locale.languageCode]!['addExpense']!;
  String get expenseType =>
      _localizedValues[locale.languageCode]!['expenseType']!;
  String get amount => _localizedValues[locale.languageCode]!['amount']!;
  String get rent => _localizedValues[locale.languageCode]!['rent']!;
  String get electricity =>
      _localizedValues[locale.languageCode]!['electricity']!;
  String get wifi => _localizedValues[locale.languageCode]!['wifi']!;
  String get other => _localizedValues[locale.languageCode]!['other']!;
  String get monthlyExpenses =>
      _localizedValues[locale.languageCode]!['monthlyExpenses']!;
  String get netProfit => _localizedValues[locale.languageCode]!['netProfit']!;

  // Import/Export
  String get importProducts =>
      _localizedValues[locale.languageCode]!['importProducts']!;
  String get exportData =>
      _localizedValues[locale.languageCode]!['exportData']!;
  String get selectFile =>
      _localizedValues[locale.languageCode]!['selectFile']!;
  String get importFromExcel =>
      _localizedValues[locale.languageCode]!['importFromExcel']!;

  // Recherche avancée
  String get searchByName =>
      _localizedValues[locale.languageCode]!['searchByName']!;
  String get searchByBarcode =>
      _localizedValues[locale.languageCode]!['searchByBarcode']!;
  String get searchByCategory =>
      _localizedValues[locale.languageCode]!['searchByCategory']!;
  String get advancedSearch =>
      _localizedValues[locale.languageCode]!['advancedSearch']!;
  String get noResults => _localizedValues[locale.languageCode]!['noResults']!;
  String get scanBarcode =>
      _localizedValues[locale.languageCode]!['scanBarcode']!;
  String get searchProducts =>
      _localizedValues[locale.languageCode]!['searchProducts']!;

  // Messages d'interface
  String get welcome => _localizedValues[locale.languageCode]!['welcome']!;
  String get loading => _localizedValues[locale.languageCode]!['loading']!;
  String get error => _localizedValues[locale.languageCode]!['error']!;
  String get successMessage =>
      _localizedValues[locale.languageCode]!['successMessage']!;
  String get retry => _localizedValues[locale.languageCode]!['retry']!;
  String get close => _localizedValues[locale.languageCode]!['close']!;
  String get back => _localizedValues[locale.languageCode]!['back']!;
  String get next => _localizedValues[locale.languageCode]!['next']!;
  String get previous => _localizedValues[locale.languageCode]!['previous']!;
  String get finish => _localizedValues[locale.languageCode]!['finish']!;

  // Formulaires
  String get required => _localizedValues[locale.languageCode]!['required']!;
  String get optional => _localizedValues[locale.languageCode]!['optional']!;
  String get pleaseEnter =>
      _localizedValues[locale.languageCode]!['pleaseEnter']!;
  String get invalidFormat =>
      _localizedValues[locale.languageCode]!['invalidFormat']!;

  // Actions
  String get create => _localizedValues[locale.languageCode]!['create']!;
  String get update => _localizedValues[locale.languageCode]!['update']!;
  String get remove => _localizedValues[locale.languageCode]!['remove']!;
  String get duplicate => _localizedValues[locale.languageCode]!['duplicate']!;
  String get share => _localizedValues[locale.languageCode]!['share']!;
  String get print => _localizedValues[locale.languageCode]!['print']!;

  // Factures
  String get invoice => _localizedValues[locale.languageCode]!['invoice']!;
  String get invoiceNumber => _localizedValues[locale.languageCode]!['invoiceNumber']!;
  String get invoiceDate => _localizedValues[locale.languageCode]!['invoiceDate']!;
  String get dueDate => _localizedValues[locale.languageCode]!['dueDate']!;
  String get subtotal => _localizedValues[locale.languageCode]!['subtotal']!;
  String get taxAmount => _localizedValues[locale.languageCode]!['taxAmount']!;
  String get discountAmount => _localizedValues[locale.languageCode]!['discountAmount']!;
  String get totalAmount => _localizedValues[locale.languageCode]!['totalAmount']!;
  String get paidAmount => _localizedValues[locale.languageCode]!['paidAmount']!;
  String get remainingAmount => _localizedValues[locale.languageCode]!['remainingAmount']!;
  String get unitPrice => _localizedValues[locale.languageCode]!['unitPrice']!;
  String get itemTotal => _localizedValues[locale.languageCode]!['itemTotal']!;
  String get tvaRate => _localizedValues[locale.languageCode]!['tvaRate']!;
  String get currency => _localizedValues[locale.languageCode]!['currency']!;

  // Support
  String get support => _localizedValues[locale.languageCode]!['support']!;
  String get contactUs => _localizedValues[locale.languageCode]!['contactUs']!;
  String get sendMessage => _localizedValues[locale.languageCode]!['sendMessage']!;
  String get yourEmail => _localizedValues[locale.languageCode]!['yourEmail']!;
  String get subject => _localizedValues[locale.languageCode]!['subject']!;
  String get message => _localizedValues[locale.languageCode]!['message']!;
  String get contactInfo => _localizedValues[locale.languageCode]!['contactInfo']!;
  String get phone => _localizedValues[locale.languageCode]!['phone']!;
  String get whatsapp => _localizedValues[locale.languageCode]!['whatsapp']!;
  String get availability => _localizedValues[locale.languageCode]!['availability']!;
  String get responseTime => _localizedValues[locale.languageCode]!['responseTime']!;
  String get supportedLanguages => _localizedValues[locale.languageCode]!['supportedLanguages']!;
  String get email => _localizedValues[locale.languageCode]!['email']!;

  // Paramètres
  String get appSettings => _localizedValues[locale.languageCode]!['appSettings']!;
  String get businessSettings => _localizedValues[locale.languageCode]!['businessSettings']!;
  String get notifications => _localizedValues[locale.languageCode]!['notifications']!;
  String get pushNotifications => _localizedValues[locale.languageCode]!['pushNotifications']!;
  String get dataBackup => _localizedValues[locale.languageCode]!['dataBackup']!;
  String get aboutSupport => _localizedValues[locale.languageCode]!['aboutSupport']!;
  String get logout => _localizedValues[locale.languageCode]!['logout']!;
  String get version => _localizedValues[locale.languageCode]!['version']!;
  String get termsOfService => _localizedValues[locale.languageCode]!['termsOfService']!;
  String get advancedSettings => _localizedValues[locale.languageCode]!['advancedSettings']!;
  String get dataManagement => _localizedValues[locale.languageCode]!['dataManagement']!;

  // Actions rapides et navigation
  String get sale => _localizedValues[locale.languageCode]!['sale']!;
  String get purchase => _localizedValues[locale.languageCode]!['purchase']!;
  String get createInvoice => _localizedValues[locale.languageCode]!['createInvoice']!;
  String get manageStock => _localizedValues[locale.languageCode]!['manageStock']!;
  String get viewAllClients => _localizedValues[locale.languageCode]!['viewAllClients']!;
  String get viewAllSuppliers => _localizedValues[locale.languageCode]!['viewAllSuppliers']!;
  String get addSupplier => _localizedValues[locale.languageCode]!['addSupplier']!;
  String get addClient => _localizedValues[locale.languageCode]!['addClient']!;
  String get addCategory => _localizedValues[locale.languageCode]!['addCategory']!;

  // Formulaires et champs
  String get profile => _localizedValues[locale.languageCode]!['profile']!;
  String get fullName => _localizedValues[locale.languageCode]!['fullName']!;
  String get businessName => _localizedValues[locale.languageCode]!['businessName']!;
  String get phoneNumber => _localizedValues[locale.languageCode]!['phoneNumber']!;
  String get address => _localizedValues[locale.languageCode]!['address']!;
  String get subscriptionStatus => _localizedValues[locale.languageCode]!['subscriptionStatus']!;
  String get subscriptionType => _localizedValues[locale.languageCode]!['subscriptionType']!;
  String get subscriptionStartDate => _localizedValues[locale.languageCode]!['subscriptionStartDate']!;
  String get subscriptionEndDate => _localizedValues[locale.languageCode]!['subscriptionEndDate']!;
  String get lastPaymentDate => _localizedValues[locale.languageCode]!['lastPaymentDate']!;
  String get lastLoginDate => _localizedValues[locale.languageCode]!['lastLoginDate']!;
  String get activeSubscription => _localizedValues[locale.languageCode]!['activeSubscription']!;
  String get expiredSubscription => _localizedValues[locale.languageCode]!['expiredSubscription']!;
  String get noActiveSubscription => _localizedValues[locale.languageCode]!['noActiveSubscription']!;
  String get subscriptionRemainingDays => _localizedValues[locale.languageCode]!['subscriptionRemainingDays']!;
  String get subscriptionRemainingHours => _localizedValues[locale.languageCode]!['subscriptionRemainingHours']!;
  String get subscriptionRemainingTime => _localizedValues[locale.languageCode]!['subscriptionRemainingTime']!;
  String get subscriptionExpired => _localizedValues[locale.languageCode]!['subscriptionExpired']!;
  String get refreshSubscription => _localizedValues[locale.languageCode]!['refreshSubscription']!;
  String get subscriptionUpdated => _localizedValues[locale.languageCode]!['subscriptionUpdated']!;

  // Messages et notifications
  String get noSalesDataAvailable => _localizedValues[locale.languageCode]!['noSalesDataAvailable']!;
  String get noNotifications => _localizedValues[locale.languageCode]!['noNotifications']!;
  String get ok => _localizedValues[locale.languageCode]!['ok']!;
  String get warning => _localizedValues[locale.languageCode]!['warning']!;
  String get info => _localizedValues[locale.languageCode]!['info']!;

  // Scanner et codes-barres
  String get manualBarcodeEntry => _localizedValues[locale.languageCode]!['manualBarcodeEntry']!;
  String get manualBarcodeEntryDescription => _localizedValues[locale.languageCode]!['manualBarcodeEntryDescription']!;
  String get scanError => _localizedValues[locale.languageCode]!['scanError']!;
  String get barcodeScanner => _localizedValues[locale.languageCode]!['barcodeScanner']!;
  String get multipleLabelsPerPage => _localizedValues[locale.languageCode]!['multipleLabelsPerPage']!;
  String get numberOfLabels => _localizedValues[locale.languageCode]!['numberOfLabels']!;

  // Images et sélection
  String get chooseFromGallery => _localizedValues[locale.languageCode]!['chooseFromGallery']!;
  String get permissionRequired => _localizedValues[locale.languageCode]!['permissionRequired']!;
  String get imageSelectionError => _localizedValues[locale.languageCode]!['imageSelectionError']!;
  String get imageSelectionNotImplemented => _localizedValues[locale.languageCode]!['imageSelectionNotImplemented']!;

  // Clients et fournisseurs
  String get anonymousClient => _localizedValues[locale.languageCode]!['anonymousClient']!;
  String get anonymousSupplier => _localizedValues[locale.languageCode]!['anonymousSupplier']!;
  String get activeSupplier => _localizedValues[locale.languageCode]!['activeSupplier']!;
  String get activeSupplierDescription => _localizedValues[locale.languageCode]!['activeSupplierDescription']!;
  String get supplierDetails => _localizedValues[locale.languageCode]!['supplierDetails']!;
  String get clientDetails => _localizedValues[locale.languageCode]!['clientDetails']!;

  // Factures et POS
  String get tax => _localizedValues[locale.languageCode]!['tax']!;
  String get paid => _localizedValues[locale.languageCode]!['paid']!;
  String get modifyQuantity => _localizedValues[locale.languageCode]!['modifyQuantity']!;
  String get modifyPrice => _localizedValues[locale.languageCode]!['modifyPrice']!;
  String get product => _localizedValues[locale.languageCode]!['product']!;
  String get currentPrice => _localizedValues[locale.languageCode]!['currentPrice']!;
  String get newUnitPrice => _localizedValues[locale.languageCode]!['newUnitPrice']!;
  String get modify => _localizedValues[locale.languageCode]!['modify']!;
  String get clearCart => _localizedValues[locale.languageCode]!['clearCart']!;
  String get clearCartConfirmation => _localizedValues[locale.languageCode]!['clearCartConfirmation']!;
  String get clear => _localizedValues[locale.languageCode]!['clear']!;
  String get newTransaction => _localizedValues[locale.languageCode]!['newTransaction']!;
  String get finalizePurchase => _localizedValues[locale.languageCode]!['finalizePurchase']!;

  // Catégories
  String get editCategory => _localizedValues[locale.languageCode]!['editCategory']!;
  String get deleteCategory => _localizedValues[locale.languageCode]!['deleteCategory']!;
  String get confirmDeleteCategory => _localizedValues[locale.languageCode]!['confirmDeleteCategory']!;
  String get deleteCategoryConfirmation => _localizedValues[locale.languageCode]!['deleteCategoryConfirmation']!;
  String get categoryDeletedSuccess => _localizedValues[locale.languageCode]!['categoryDeletedSuccess']!;
  String get categoryDeleteError => _localizedValues[locale.languageCode]!['categoryDeleteError']!;

  // Crédits
  String get makePayment => _localizedValues[locale.languageCode]!['makePayment']!;
  String get pleaseEnterAmount => _localizedValues[locale.languageCode]!['pleaseEnterAmount']!;
  String get invalidAmount => _localizedValues[locale.languageCode]!['invalidAmount']!;
  String get amountExceedsRemaining => _localizedValues[locale.languageCode]!['amountExceedsRemaining']!;
  String get paymentError => _localizedValues[locale.languageCode]!['paymentError']!;
  String get loadHistoryError => _localizedValues[locale.languageCode]!['loadHistoryError']!;

  // Recherche
  String get noResultsFound => _localizedValues[locale.languageCode]!['noResultsFound']!;

  // Paramètres avancés
  String get advancedSettingsTitle => _localizedValues[locale.languageCode]!['advancedSettingsTitle']!;
  String get completeReset => _localizedValues[locale.languageCode]!['completeReset']!;
  String get businessDataReset => _localizedValues[locale.languageCode]!['businessDataReset']!;
  String get completeResetDescription => _localizedValues[locale.languageCode]!['completeResetDescription']!;
  String get businessDataResetDescription => _localizedValues[locale.languageCode]!['businessDataResetDescription']!;
  String get typeToConfirm => _localizedValues[locale.languageCode]!['typeToConfirm']!;
  String get typeHere => _localizedValues[locale.languageCode]!['typeHere']!;

  // Gestion des appareils
  String get authorize => _localizedValues[locale.languageCode]!['authorize']!;
  String get revoke => _localizedValues[locale.languageCode]!['revoke']!;
  String get removeDevice => _localizedValues[locale.languageCode]!['removeDevice']!;

  // Sauvegarde Google Drive
  String get googleDriveBackup => _localizedValues[locale.languageCode]!['googleDriveBackup']!;
  String get connectToGoogleDrive => _localizedValues[locale.languageCode]!['connectToGoogleDrive']!;
  String get disconnect => _localizedValues[locale.languageCode]!['disconnect']!;
  String get backup => _localizedValues[locale.languageCode]!['backup']!;
  String get refresh => _localizedValues[locale.languageCode]!['refresh']!;
  String get createdOn => _localizedValues[locale.languageCode]!['createdOn']!;
  String get size => _localizedValues[locale.languageCode]!['size']!;
  String get restore => _localizedValues[locale.languageCode]!['restore']!;
  String get confirmRestore => _localizedValues[locale.languageCode]!['confirmRestore']!;
  String get confirmDelete => _localizedValues[locale.languageCode]!['confirmDelete']!;

  // Paramètres de l'entreprise
  String get chooseCurrency => _localizedValues[locale.languageCode]!['chooseCurrency']!;
  String get moroccanDirham => _localizedValues[locale.languageCode]!['moroccanDirham']!;
  String get euro => _localizedValues[locale.languageCode]!['euro']!;
  String get usDollar => _localizedValues[locale.languageCode]!['usDollar']!;
  String get clearAllData => _localizedValues[locale.languageCode]!['clearAllData']!;
  String get logoutConfirmation => _localizedValues[locale.languageCode]!['logoutConfirmation']!;
  String get logoutConfirmationMessage => _localizedValues[locale.languageCode]!['logoutConfirmationMessage']!;
  String get chooseSound => _localizedValues[locale.languageCode]!['chooseSound']!;

  // Support
  String get needHelp => _localizedValues[locale.languageCode]!['needHelp']!;
  String get ourTeamIsHere => _localizedValues[locale.languageCode]!['ourTeamIsHere']!;
  String get otherContactMethods => _localizedValues[locale.languageCode]!['otherContactMethods']!;
  String get availabilityHours => _localizedValues[locale.languageCode]!['availabilityHours']!;
  String get supportedLanguagesList => _localizedValues[locale.languageCode]!['supportedLanguagesList']!;
  String get responseTimeHours => _localizedValues[locale.languageCode]!['responseTimeHours']!;
  String get emailAppOpened => _localizedValues[locale.languageCode]!['emailAppOpened']!;
  String get cannotOpenEmailApp => _localizedValues[locale.languageCode]!['cannotOpenEmailApp']!;
  String get cannotOpenPhoneApp => _localizedValues[locale.languageCode]!['cannotOpenPhoneApp']!;
  String get cannotOpenWhatsApp => _localizedValues[locale.languageCode]!['cannotOpenWhatsApp']!;
  String get messageMinLength => _localizedValues[locale.languageCode]!['messageMinLength']!;
  String get describeYourProblem => _localizedValues[locale.languageCode]!['describeYourProblem']!;
  String get subjectOfMessage => _localizedValues[locale.languageCode]!['subjectOfMessage']!;
  String get sending => _localizedValues[locale.languageCode]!['sending']!;
  String get sendMessageButton => _localizedValues[locale.languageCode]!['sendMessageButton']!;

  // Autorisation d'appareil
  String get deviceAuthorization => _localizedValues[locale.languageCode]!['deviceAuthorization']!;
  String get deviceInfo => _localizedValues[locale.languageCode]!['deviceInfo']!;
  String get deviceRegisteredAutomatically => _localizedValues[locale.languageCode]!['deviceRegisteredAutomatically']!;
  String get adminMustAuthorize => _localizedValues[locale.languageCode]!['adminMustAuthorize']!;
  String get youWillReceiveNotification => _localizedValues[locale.languageCode]!['youWillReceiveNotification']!;
  String get cannotAccessApp => _localizedValues[locale.languageCode]!['cannotAccessApp']!;

  // Écrans et contenus
  String get refreshData => _localizedValues[locale.languageCode]!['refreshData']!;
  String get editItem => _localizedValues[locale.languageCode]!['editItem']!;
  String get deleteItem => _localizedValues[locale.languageCode]!['deleteItem']!;
  String get deleteConfirmation => _localizedValues[locale.languageCode]!['deleteConfirmation']!;
  String get yes => _localizedValues[locale.languageCode]!['yes']!;
  String get no => _localizedValues[locale.languageCode]!['no']!;

  // Champs manquants pour les produits
  String get rupture => _localizedValues[locale.languageCode]!['rupture']!;
  String get stockFaible => _localizedValues[locale.languageCode]!['stockFaible']!;
  String get tous => _localizedValues[locale.languageCode]!['tous']!;
  String get marge => _localizedValues[locale.languageCode]!['marge']!;
  String get valeur => _localizedValues[locale.languageCode]!['valeur']!;
  String get piece => _localizedValues[locale.languageCode]!['piece']!;
  String get modifier => _localizedValues[locale.languageCode]!['modifier']!;
  String get ruptureDeStock => _localizedValues[locale.languageCode]!['ruptureDeStock']!;
  String get stockSuffisant => _localizedValues[locale.languageCode]!['stockSuffisant']!;
  String get stockActuel => _localizedValues[locale.languageCode]!['stockActuel']!;
  String get valeurStock => _localizedValues[locale.languageCode]!['valeurStock']!;
  String get produitsNecessitantAttention => _localizedValues[locale.languageCode]!['produitsNecessitantAttention']!;
  String get gererLesStocks => _localizedValues[locale.languageCode]!['gererLesStocks']!;
  String get voirAutresProduits => _localizedValues[locale.languageCode]!['voirAutresProduits']!;
  String get stockOptimalPourTousLesProduits => _localizedValues[locale.languageCode]!['stockOptimalPourTousLesProduits']!;
  String get produitsEnStockFaible => _localizedValues[locale.languageCode]!['produitsEnStockFaible']!;
  String get faible => _localizedValues[locale.languageCode]!['faible']!;
  String get okStatus => _localizedValues[locale.languageCode]!['okStatus']!;
  String get min => _localizedValues[locale.languageCode]!['min']!;
  String get ruptureLabel => _localizedValues[locale.languageCode]!['ruptureLabel']!;
  String get faibleLabel => _localizedValues[locale.languageCode]!['faibleLabel']!;
  String get chargement => _localizedValues[locale.languageCode]!['chargement']!;
  String get erreurDeChargement => _localizedValues[locale.languageCode]!['erreurDeChargement']!;
  String get gestionDesStocks => _localizedValues[locale.languageCode]!['gestionDesStocks']!;
  String get alertesDeStock => _localizedValues[locale.languageCode]!['alertesDeStock']!;
  String get produitsNecessitentAttention => _localizedValues[locale.languageCode]!['produitsNecessitentAttention']!;
  String get stockFaibleLabel => _localizedValues[locale.languageCode]!['stockFaibleLabel']!;
  String get produitsEnStockFaibleLabel => _localizedValues[locale.languageCode]!['produitsEnStockFaibleLabel']!;

  // Champs manquants pour le dashboard
  String get bonjour => _localizedValues[locale.languageCode]!['bonjour']!;
  String get bonApresMidi => _localizedValues[locale.languageCode]!['bonApresMidi']!;
  String get bonsoir => _localizedValues[locale.languageCode]!['bonsoir']!;
  String get utilisateur => _localizedValues[locale.languageCode]!['utilisateur']!;
  String get apercuActivite => _localizedValues[locale.languageCode]!['apercuActivite']!;
  String get actionsRapides => _localizedValues[locale.languageCode]!['actionsRapides']!;
  String get facture => _localizedValues[locale.languageCode]!['facture']!;
  String get scanner => _localizedValues[locale.languageCode]!['scanner']!;
  String get nouvelleFacture => _localizedValues[locale.languageCode]!['nouvelleFacture']!;
  String get ajouterProduit => _localizedValues[locale.languageCode]!['ajouterProduit']!;
  String get nouveauClient => _localizedValues[locale.languageCode]!['nouveauClient']!;
  String get ajouterCategorie => _localizedValues[locale.languageCode]!['ajouterCategorie']!;
  String get nouveauFournisseur => _localizedValues[locale.languageCode]!['nouveauFournisseur']!;
  String get scannerProduit => _localizedValues[locale.languageCode]!['scannerProduit']!;
  String get pointDeVente => _localizedValues[locale.languageCode]!['pointDeVente']!;
  String get accesRapideVente => _localizedValues[locale.languageCode]!['accesRapideVente']!;
  String get vente => _localizedValues[locale.languageCode]!['vente']!;
  String get achat => _localizedValues[locale.languageCode]!['achat']!;
  String get aucuneNotification => _localizedValues[locale.languageCode]!['aucuneNotification']!;
  String get fermer => _localizedValues[locale.languageCode]!['fermer']!;
  String get revenusDuJour => _localizedValues[locale.languageCode]!['revenusDuJour']!;
  String get produits => _localizedValues[locale.languageCode]!['produits']!;

  static const Map<String, Map<String, String>> _localizedValues = {
    'fr': {
      // Navigation
      'dashboard': 'Tableau de bord',
      'products': 'Produits',
      'invoices': 'Factures',
      'clients': 'Clients',
      'suppliers': 'Fournisseurs',
      'settings': 'Paramètres',
      'more': 'Plus',

      // Dashboard
      'todayRevenue': 'Revenus du jour',
      'totalProducts': 'Total produits',
      'totalClients': 'Total clients',
      'lowStock': 'Stock faible',
      'recentActivities': 'Activités récentes',
      'viewAll': 'Voir tout',
      'noRecentActivity': 'Aucune activité récente',
      'weeklyRevenue': 'Revenus hebdomadaires',
      'salesByProduct': 'Ventes par produit',
      'stockByCategory': 'Stock par catégorie',

      // Common
      'add': 'Ajouter',
      'edit': 'Modifier',
      'delete': 'Supprimer',
      'save': 'Enregistrer',
      'cancel': 'Annuler',
      'confirm': 'Confirmer',
      'search': 'Rechercher',
      'filter': 'Filtrer',
      'name': 'Nom',
      'description': 'Description',
      'price': 'Prix',
      'quantity': 'Quantité',
      'total': 'Total',
      'date': 'Date',
      'status': 'Statut',

      // Products
      'addProduct': 'Ajouter un produit',
      'editProduct': 'Modifier le produit',
      'productName': 'Nom du produit',
      'productDescription': 'Description du produit',
      'salePrice': 'Prix de vente',
      'purchasePrice': 'Prix d\'achat',
      'stock': 'Stock',
      'category': 'Catégorie',
      'barcode': 'Code-barres',
      'unit': 'Unité',
      'threshold': 'Seuil d\'alerte',

      // Product Form Fields
      'basicInfo': 'Informations de base',
      'priceStock': 'Prix et stock',
      'advancedOptions': 'Options avancées',
      'productNameRequired': 'Le nom est obligatoire',
      'productNameHint': 'Ex: iPhone 15 Pro',
      'descriptionHint': 'Description détaillée du produit',
      'noCategory': 'Aucune catégorie',
      'barcodeHint': '1234567890123',
      'sku': 'SKU',
      'skuHint': 'PROD-001',
      'scanBarcodeTooltip': 'Scanner code-barres',
      'generateBarcodeTooltip': 'Pas de code-barres ? Générer',
      'printBarcodeTooltip': 'Imprimer le code-barres',
      'purchasePriceRequired': 'Prix d\'achat obligatoire',
      'purchasePriceHint': '0.00',
      'salePriceRequired': 'Prix de vente obligatoire',
      'salePriceHint': '0.00',
      'invalidPrice': 'Prix invalide',
      'stockQuantityRequired': 'Quantité obligatoire',
      'stockQuantityHint': '0',
      'invalidQuantity': 'Quantité invalide',
      'stockAlertThreshold': 'Seuil d\'alerte stock *',
      'stockAlertThresholdHint': '10',
      'stockAlertThresholdHelper': 'Alerte quand le stock descend en dessous de cette valeur',
      'thresholdRequired': 'Seuil obligatoire',
      'invalidThreshold': 'Seuil invalide',
      'activeProduct': 'Produit actif',
      'activeProductDescription': 'Le produit est visible et disponible à la vente',
      'productImage': 'Image du produit',
      'chooseImage': 'Choisir une image',
      'takePhoto': 'Prendre une photo',
      'removeImage': 'Supprimer l\'image',
      'noImageSelected': 'Aucune image sélectionnée',
      'profitPerUnit': 'Profit par unité',
      'productDetails': 'Détails',
      'productStatus': 'Statut',
      'active': 'Actif',
      'inactive': 'Inactif',
      'createdOn': 'Créé le',
      'modifiedOn': 'Modifié le',
      'noDescription': 'Aucune description',
      'notDefined': 'Non défini',

      // Messages de succès et d'erreur
      'productCreatedSuccess': 'Produit créé avec succès',
      'productUpdatedSuccess': 'Produit modifié avec succès',
      'saveError': 'Erreur lors de la sauvegarde',
      'saveErrorMessage': 'Erreur lors de la sauvegarde: {error}',

      // Actions rapides et autres
      'quickActions': 'Actions rapides',
      'adjustStock': 'Ajuster stock',
      'stockAdjustment': 'Ajuster le stock',
      'addStock': 'Ajouter',
      'removeStock': 'Retirer',
      'setStock': 'Définir',
      'newQuantity': 'Nouvelle quantité',
      'reason': 'Raison',
      'reasonHint': 'Raison de l\'ajustement (optionnel)',
      'userNotConnected': 'Erreur: Utilisateur non connecté',
      'existingProductDialog': 'Produit existant',
      'existingProductMessage': 'Un produit avec ce code-barres existe déjà. Voulez-vous le modifier ?',

      // Import et messages
      'productsFoundInExcel': '{count} produits trouvés dans le fichier Excel',
      'noProductsFoundInExcel': 'Aucun produit trouvé dans le fichier Excel',
      'errorReadingFile': 'Erreur lors de la lecture du fichier: {error}',
      'selectCategory': 'Sélectionner une catégorie',
      'supportedFileFormats': 'Formats de fichiers supportés',
      'acceptedFormats': '📁 Formats acceptés:',
      'requiredColumns': '📋 Colonnes requises:',
      'optionalColumns': '📋 Colonnes optionnelles:',
      'productNameRequiredForImport': '• nom - Nom du produit (obligatoire)',
      'barcodeColumn': '• code barre - Code-barres',
      'imageColumn': '• image - URL de l\'image',
      'descriptionColumn': '• description - Description',
      'purchasePriceColumn': '• prix_achat - Prix d\'achat',
      'salePriceColumn': '• prix_vente - Prix de vente',
      'stockColumn': '• stock - Quantité en stock',
      'unitColumn': '• unite - Unité de mesure',

      // Settings
      'theme': 'Thème',
      'language': 'Langue',
      'scanSound': 'Son de scan',
      'companySettings': 'Paramètres d\'entreprise',
      'companyName': 'Nom de l\'entreprise',
      'companyLogo': 'Logo de l\'entreprise',
      'administration': 'Administration',
      'globalProducts': 'Produits globaux',
      'userManagement': 'Gestion des utilisateurs',

      // Themes
      'lightTheme': 'Clair',
      'darkTheme': 'Sombre',
      'systemTheme': 'Système',

      // Sounds
      'classicBeep': 'Bip classique',
      'success': 'Succès',
      'notification': 'Notification',
      'cashRegister': 'Caisse enregistreuse',
      'noSound': 'Aucun son',

      // Messages
      'chooseLanguage': 'Choisir une langue',
      'chooseTheme': 'Choisir un thème',
      'chooseScanSound': 'Choisir un son de scan',
      'testSound': 'Tester le son',

      // Navigation supplémentaire
      'categories': 'Catégories',
      'home': 'Accueil',
      'reports': 'Rapports',
      'pos': 'Point de vente',

      // Dépenses
      'expenses': 'Dépenses',
      'addExpense': 'Ajouter une dépense',
      'expenseType': 'Type de dépense',
      'amount': 'Montant',
      'rent': 'Loyer',
      'electricity': 'Électricité',
      'wifi': 'Internet/WiFi',
      'other': 'Autre',
      'monthlyExpenses': 'Dépenses mensuelles',
      'netProfit': 'Bénéfice net',

      // Import/Export
      'importProducts': 'Importer des produits',
      'exportData': 'Exporter les données',
      'selectFile': 'Sélectionner un fichier',
      'importFromExcel': 'Importer depuis Excel',

      // Recherche avancée
      'searchByName': 'Rechercher par nom',
      'searchByBarcode': 'Rechercher par code-barres',
      'searchByCategory': 'Rechercher par catégorie',
      'advancedSearch': 'Recherche avancée',
      'noResults': 'Aucun résultat trouvé',
      'scanBarcode': 'Scanner le code-barres',
      'searchProducts': 'Rechercher des produits',

      // Messages d'interface
      'welcome': 'Bienvenue',
      'loading': 'Chargement...',
      'error': 'Erreur',
      'successMessage': 'Succès',
      'retry': 'Réessayer',
      'close': 'Fermer',
      'back': 'Retour',
      'next': 'Suivant',
      'previous': 'Précédent',
      'finish': 'Terminer',

      // Formulaires
      'required': 'Obligatoire',
      'optional': 'Optionnel',
      'pleaseEnter': 'Veuillez saisir',
      'invalidFormat': 'Format invalide',

      // Actions
      'create': 'Créer',
      'update': 'Mettre à jour',
      'remove': 'Supprimer',
      'duplicate': 'Dupliquer',
      'share': 'Partager',
      'print': 'Imprimer',

      // Factures
      'invoice': 'Facture',
      'invoiceNumber': 'Numéro de facture',
      'invoiceDate': 'Date de facturation',
      'dueDate': 'Date d\'échéance',
      'subtotal': 'Sous-total',
      'taxAmount': 'Montant de la TVA',
      'discountAmount': 'Montant de la remise',
      'totalAmount': 'Montant total',
      'paidAmount': 'Montant payé',
      'remainingAmount': 'Montant restant',
      'unitPrice': 'Prix unitaire',
      'itemTotal': 'Total de l\'article',
      'tvaRate': 'Taux de TVA',
      'currency': 'Devise',

      // Support
      'support': 'Support',
      'contactUs': 'Contactez-nous',
      'sendMessage': 'Envoyer un message',
      'yourEmail': 'Votre email',
      'subject': 'Sujet',
      'message': 'Message',
      'contactInfo': 'Informations de contact',
      'phone': 'Téléphone',
      'whatsapp': 'WhatsApp',
      'availability': 'Disponibilité',
      'responseTime': 'Temps de réponse',
      'supportedLanguages': 'Langues supportées',
      'email': 'Email',

      // Paramètres
      'appSettings': 'Paramètres de l\'application',
      'businessSettings': 'Paramètres de l\'entreprise',
      'notifications': 'Notifications',
      'pushNotifications': 'Notifications push',
      'dataBackup': 'Sauvegarde des données',
      'aboutSupport': 'À propos du support',
      'logout': 'Déconnexion',
      'version': 'Version',
      'termsOfService': 'Conditions d\'utilisation',
      'advancedSettings': 'Paramètres avancés',
      'dataManagement': 'Gestion des données et réinitialisation',

      // Écrans et contenus
      'noDataAvailable': 'Aucune donnée disponible',
      'refreshData': 'Actualiser les données',
      'viewDetails': 'Voir les détails',
      'editItem': 'Modifier l\'élément',
      'deleteItem': 'Supprimer l\'élément',
      'confirmDelete': 'Confirmer la suppression',
      'deleteConfirmation': 'Êtes-vous sûr de vouloir supprimer cet élément ?',
      'yes': 'Oui',
      'no': 'Non',

      // Actions rapides et navigation
      'sale': 'Vente',
      'purchase': 'Achat',
      'createInvoice': 'Créer une facture',
      'manageStock': 'Gérer les stocks',
      'viewAllClients': 'Voir tous les clients',
      'viewAllSuppliers': 'Voir tous les fournisseurs',
      'addSupplier': 'Ajouter un fournisseur',
      'addClient': 'Ajouter un client',
      'addCategory': 'Ajouter une catégorie',

      // Formulaires et champs
      'profile': 'Profil',
      'fullName': 'Nom complet',
      'businessName': 'Nom de l\'entreprise',
      'phoneNumber': 'Numéro de téléphone',
      'address': 'Adresse',
      'subscriptionStatus': 'Statut de l\'abonnement',
      'subscriptionType': 'Type d\'abonnement',
      'subscriptionStartDate': 'Date de début d\'abonnement',
      'subscriptionEndDate': 'Date de fin d\'abonnement',
      'lastPaymentDate': 'Date du dernier paiement',
      'lastLoginDate': 'Date de dernière connexion',
      'activeSubscription': 'Abonnement actif',
      'expiredSubscription': 'Abonnement expiré',
      'noActiveSubscription': 'Aucun abonnement actif',
      'subscriptionRemainingDays': 'Il vous reste {days} jours d\'abonnement',
      'subscriptionRemainingHours': 'Il vous reste {hours} heures d\'abonnement',
      'subscriptionRemainingTime': 'Il vous reste {days} jours et {hours} heures d\'abonnement',
      'subscriptionExpired': 'Abonnement expiré',
      'refreshSubscription': 'Actualiser l\'abonnement',
      'subscriptionUpdated': 'Statut d\'abonnement actualisé !',

      // Messages et notifications
      'noSalesDataAvailable': 'Aucune donnée de vente disponible',
      'noNotifications': 'Aucune notification',
      'ok': 'OK',
      'warning': 'Attention',
      'info': 'Information',

      // Scanner et codes-barres
      'manualBarcodeEntry': 'Saisie manuelle du code-barres',
      'manualBarcodeEntryDescription': 'Saisissez le code-barres manuellement ci-dessous',
      'scanError': 'Erreur lors du scan',
      'barcodeScanner': 'Scanner le code-barres',
      'multipleLabelsPerPage': 'Plusieurs étiquettes par page',
      'numberOfLabels': 'Nombre d\'étiquettes: ',

      // Images et sélection
      'chooseFromGallery': 'Choisir depuis la galerie',
      'permissionRequired': 'Permission requise',
      'imageSelectionError': 'Erreur lors de la sélection de l\'image',
      'imageSelectionNotImplemented': 'Sélection d\'image à implémenter',

      // Clients et fournisseurs
      'anonymousClient': 'Client anonyme',
      'anonymousSupplier': 'Fournisseur anonyme',
      'activeSupplier': 'Fournisseur actif',
      'activeSupplierDescription': 'Le fournisseur peut recevoir des commandes',
      'supplierDetails': 'Détails du fournisseur',
      'clientDetails': 'Détails du client',

      // Factures et POS
      'tax': 'TVA:',
      'paid': 'Payé:',
      'modifyQuantity': 'Modifier la quantité',
      'modifyPrice': 'Modifier le prix',
      'product': 'Produit:',
      'currentPrice': 'Prix actuel:',
      'newUnitPrice': 'Nouveau prix unitaire (DH)',
      'modify': 'Modifier',
      'clearCart': 'Vider le panier',
      'clearCartConfirmation': 'Êtes-vous sûr de vouloir vider le panier ?',
      'clear': 'Vider',
      'newTransaction': 'Nouvelle transaction',
      'finalizePurchase': 'Finaliser l\'achat',

      // Catégories
      'editCategory': 'Modifier',
      'deleteCategory': 'Supprimer',
      'confirmDeleteCategory': 'Confirmer la suppression',
      'deleteCategoryConfirmation': 'Êtes-vous sûr de vouloir supprimer la catégorie "{name}" ?',
      'categoryDeletedSuccess': 'Catégorie "{name}" supprimée avec succès',
      'categoryDeleteError': 'Erreur lors de la suppression de la catégorie',

      // Crédits
      'makePayment': 'Effectuer le paiement',
      'pleaseEnterAmount': 'Veuillez saisir un montant',
      'invalidAmount': 'Montant invalide',
      'amountExceedsRemaining': 'Le montant ne peut pas dépasser le montant restant',
      'paymentError': 'Erreur lors du paiement',
      'loadHistoryError': 'Erreur chargement historique',

      // Recherche
      'noResultsFound': 'Aucun résultat trouvé',

      // Paramètres avancés
      'advancedSettingsTitle': 'Paramètres Avancés',
      'completeReset': 'Réinitialisation Complète',
      'businessDataReset': 'Suppression Données Business',
      'completeResetDescription': 'Cette action va supprimer TOUTES vos données :\n• Produits\n• Factures\n• Clients\n• Paramètres\n• Images\n\nVous redeviendrez comme un utilisateur nouveau.',
      'businessDataResetDescription': 'Cette action va supprimer vos données business :\n• Produits\n• Factures\n• Clients\n• Fournisseurs\n\nVos paramètres seront conservés.',
      'typeToConfirm': 'Pour confirmer, tapez exactement :',
      'typeHere': 'Tapez ici...',

      // Gestion des appareils
      'authorize': 'Autoriser',
      'revoke': 'Révoquer',
      'removeDevice': 'Supprimer',

      // Sauvegarde Google Drive
      'googleDriveBackup': 'Sauvegarde Google Drive',
      'connectToGoogleDrive': 'Se connecter à Google Drive',
      'disconnect': 'Déconnexion',
      'backup': 'Sauvegarder',
      'refresh': 'Actualiser',
      'size': 'Taille: {size}',
      'restore': 'Restaurer',
      'confirmRestore': 'Confirmer la restauration',

      // Paramètres de l'entreprise
      'chooseCurrency': 'Choisir la devise',
      'moroccanDirham': 'Dirham marocain (DH)',
      'euro': 'Euro (€)',
      'usDollar': 'Dollar américain (\$)',
      'clearAllData': 'Effacer toutes les données',
      'logoutConfirmation': 'Se déconnecter',
      'logoutConfirmationMessage': 'Êtes-vous sûr de vouloir vous déconnecter ?',
      'chooseSound': 'Choisir un son',

      // Support
      'needHelp': 'Besoin d\'aide ?',
      'ourTeamIsHere': 'Notre équipe est là pour vous aider',
      'otherContactMethods': 'Autres moyens de contact',
      'availabilityHours': 'Heures de disponibilité',
      'supportedLanguagesList': 'Français, Anglais, Arabe',
      'responseTimeHours': '24-48 heures',
      'emailAppOpened': 'Application email ouverte avec succès',
      'cannotOpenEmailApp': 'Impossible d\'ouvrir l\'application email',
      'cannotOpenPhoneApp': 'Impossible d\'ouvrir l\'application téléphone',
      'cannotOpenWhatsApp': 'Impossible d\'ouvrir WhatsApp',
      'messageMinLength': 'Le message doit contenir au moins 10 caractères',
      'describeYourProblem': 'Décrivez votre problème ou question...',
      'subjectOfMessage': 'Sujet de votre message',
      'sending': 'Envoi...',
      'sendMessageButton': 'Envoyer le message',

      // Autorisation d'appareil
      'deviceAuthorization': 'Autorisation d\'appareil',
      'deviceInfo': 'Informations',
      'deviceRegisteredAutomatically': '• Votre appareil a été enregistré automatiquement',
      'adminMustAuthorize': '• Un administrateur doit l\'autoriser manuellement',
      'youWillReceiveNotification': '• Vous recevrez une notification une fois autorisé',
      'cannotAccessApp': '• En attendant, vous ne pouvez pas accéder à l\'application',

      // Champs manquants pour les produits
      'rupture': 'Rupture',
      'stockFaible': 'Stock faible',
      'tous': 'Tous',
      'marge': 'Marge',
      'valeur': 'Valeur',
      'piece': 'pièce',
      'modifier': 'Modifier',
      'ruptureDeStock': 'Rupture de stock',
      'stockSuffisant': 'Stock suffisant',
      'stockActuel': 'Stock actuel',
      'valeurStock': 'Valeur stock',
      'produitsNecessitantAttention': 'Produits nécessitant une attention',
      'gererLesStocks': 'Gérer les stocks',
      'voirAutresProduits': 'Voir {count} autres produits',
      'stockOptimalPourTousLesProduits': 'Stock optimal pour tous les produits',
      'produitsEnStockFaible': 'produits en stock faible',
      'faible': 'Faible',
      'okStatus': 'OK',
      'min': 'Min',
      'ruptureLabel': 'RUPTURE',
      'faibleLabel': 'FAIBLE',
      'chargement': 'Chargement...',
      'erreurDeChargement': 'Erreur de chargement',
      'gestionDesStocks': 'Gestion des stocks',
      'alertesDeStock': 'Alertes de stock',
      'produitsNecessitentAttention': 'produits nécessitent votre attention',
      'stockFaibleLabel': 'Stock faible',
      'produitsEnStockFaibleLabel': 'produits en stock faible',

      // Champs manquants pour le dashboard
      'bonjour': 'Bonjour',
      'bonApresMidi': 'Bon après-midi',
      'bonsoir': 'Bonsoir',
      'utilisateur': 'Utilisateur',
      'apercuActivite': 'Voici un aperçu de votre activité aujourd\'hui',
      'actionsRapides': 'Actions rapides',
      'facture': 'Facture',
      'scanner': 'Scanner',
      'nouvelleFacture': 'Nouvelle facture',
      'ajouterProduit': 'Ajouter produit',
      'nouveauClient': 'Nouveau client',
      'ajouterCategorie': 'Ajouter catégorie',
      'nouveauFournisseur': 'Nouveau fournisseur',
      'scannerProduit': 'Scanner produit',
      'pointDeVente': 'Point de Vente',
      'accesRapideVente': 'Accès rapide aux fonctions de vente et d\'achat',
      'vente': 'Vente',
      'achat': 'Achat',
      'aucuneNotification': 'Aucune notification',
      'fermer': 'Fermer',
      'revenusDuJour': 'Revenus du jour',
      'produits': 'Produits',
    },
    'en': {
      // Navigation
      'dashboard': 'Dashboard',
      'products': 'Products',
      'invoices': 'Invoices',
      'clients': 'Clients',
      'suppliers': 'Suppliers',
      'settings': 'Settings',
      'more': 'More',

      // Dashboard
      'todayRevenue': 'Today\'s Revenue',
      'totalProducts': 'Total Products',
      'totalClients': 'Total Clients',
      'lowStock': 'Low Stock',
      'recentActivities': 'Recent Activities',
      'viewAll': 'View All',
      'noRecentActivity': 'No recent activity',
      'weeklyRevenue': 'Weekly Revenue',
      'salesByProduct': 'Sales by Product',
      'stockByCategory': 'Stock by Category',

      // Common
      'add': 'Add',
      'edit': 'Edit',
      'delete': 'Delete',
      'save': 'Save',
      'cancel': 'Cancel',
      'confirm': 'Confirm',
      'search': 'Search',
      'filter': 'Filter',
      'name': 'Name',
      'description': 'Description',
      'price': 'Price',
      'quantity': 'Quantity',
      'total': 'Total',
      'date': 'Date',
      'status': 'Status',

      // Products
      'addProduct': 'Add Product',
      'editProduct': 'Edit Product',
      'productName': 'Product Name',
      'productDescription': 'Product Description',
      'salePrice': 'Sale Price',
      'purchasePrice': 'Purchase Price',
      'stock': 'Stock',
      'category': 'Category',
      'barcode': 'Barcode',
      'unit': 'Unit',
      'threshold': 'Alert Threshold',

      // Product Form Fields
      'basicInfo': 'Basic Information',
      'priceStock': 'Price and Stock',
      'advancedOptions': 'Advanced Options',
      'productNameRequired': 'Name is required',
      'productNameHint': 'Ex: iPhone 15 Pro',
      'descriptionHint': 'Detailed product description',
      'noCategory': 'No category',
      'barcodeHint': '1234567890123',
      'sku': 'SKU',
      'skuHint': 'PROD-001',
      'scanBarcodeTooltip': 'Scan barcode',
      'generateBarcodeTooltip': 'No barcode? Generate',
      'printBarcodeTooltip': 'Print barcode',
      'purchasePriceRequired': 'Purchase price is required',
      'purchasePriceHint': '0.00',
      'salePriceRequired': 'Sale price is required',
      'salePriceHint': '0.00',
      'invalidPrice': 'Invalid price',
      'stockQuantityRequired': 'Quantity is required',
      'stockQuantityHint': '0',
      'invalidQuantity': 'Invalid quantity',
      'stockAlertThreshold': 'Stock Alert Threshold *',
      'stockAlertThresholdHint': '10',
      'stockAlertThresholdHelper': 'Alert when stock falls below this value',
      'thresholdRequired': 'Threshold is required',
      'invalidThreshold': 'Invalid threshold',
      'activeProduct': 'Active Product',
      'activeProductDescription': 'Product is visible and available for sale',
      'productImage': 'Product Image',
      'noImageSelected': 'No image selected',
      'profitPerUnit': 'Profit per unit',
      'productDetails': 'Details',
      'productStatus': 'Status',
      'active': 'Active',
      'inactive': 'Inactive',
      'createdOn': 'Created on',
      'modifiedOn': 'Modified on',
      'noDescription': 'No description',
      'notDefined': 'Not defined',

      // Messages de succès et d'erreur
      'productCreatedSuccess': 'Product created successfully',
      'productUpdatedSuccess': 'Product updated successfully',
      'saveError': 'Error saving',
      'saveErrorMessage': 'Error saving: {error}',

      // Actions rapides et autres
      'adjustStock': 'Adjust Stock',
      'stockAdjustment': 'Adjust Stock',
      'addStock': 'Add',
      'removeStock': 'Remove',
      'setStock': 'Set',
      'newQuantity': 'New Quantity',
      'reason': 'Reason',
      'reasonHint': 'Reason for adjustment (optional)',
      'userNotConnected': 'Error: User not connected',
      'existingProductDialog': 'Existing Product',
      'existingProductMessage': 'A product with this barcode already exists. Do you want to edit it?',

      // Import et messages
      'productsFoundInExcel': '{count} products found in Excel file',
      'noProductsFoundInExcel': 'No products found in Excel file',
      'errorReadingFile': 'Error reading file: {error}',
      'selectCategory': 'Select a category',
      'supportedFileFormats': 'Supported file formats',
      'acceptedFormats': '📁 Accepted formats:',
      'requiredColumns': '📋 Required columns:',
      'optionalColumns': '📋 Optional columns:',
      'productNameRequiredForImport': '• name - Product name (required)',
      'barcodeColumn': '• barcode - Barcode',
      'imageColumn': '• image - Image URL',
      'descriptionColumn': '• description - Description',
      'purchasePriceColumn': '• purchase_price - Purchase price',
      'salePriceColumn': '• sale_price - Sale price',
      'stockColumn': '• stock - Stock quantity',
      'unitColumn': '• unit - Unit of measure',

      // Settings
      'theme': 'Theme',
      'language': 'Language',
      'scanSound': 'Scan Sound',
      'companySettings': 'Company Settings',
      'companyName': 'Company Name',
      'companyLogo': 'Company Logo',
      'administration': 'Administration',
      'globalProducts': 'Global Products',
      'userManagement': 'User Management',

      // Themes
      'lightTheme': 'Light',
      'darkTheme': 'Dark',
      'systemTheme': 'System',

      // Sounds
      'classicBeep': 'Classic Beep',
      'success': 'Success',
      'notification': 'Notification',
      'cashRegister': 'Cash Register',
      'noSound': 'No Sound',

      // Messages
      'chooseLanguage': 'Choose Language',
      'chooseTheme': 'Choose Theme',
      'chooseScanSound': 'Choose Scan Sound',
      'testSound': 'Test Sound',

      // Navigation supplémentaire
      'categories': 'Categories',
      'home': 'Home',
      'reports': 'Reports',
      'pos': 'Point of Sale',

      // Dépenses
      'expenses': 'Expenses',
      'addExpense': 'Add Expense',
      'expenseType': 'Expense Type',
      'amount': 'Amount',
      'rent': 'Rent',
      'electricity': 'Electricity',
      'wifi': 'Internet/WiFi',
      'other': 'Other',
      'monthlyExpenses': 'Monthly Expenses',
      'netProfit': 'Net Profit',

      // Import/Export
      'importProducts': 'Import Products',
      'exportData': 'Export Data',
      'selectFile': 'Select File',
      'importFromExcel': 'Import from Excel',

      // Recherche avancée
      'searchByName': 'Search by Name',
      'searchByBarcode': 'Search by Barcode',
      'searchByCategory': 'Search by Category',
      'advancedSearch': 'Advanced Search',
      'noResults': 'No results found',
      'scanBarcode': 'Scan Barcode',
      'searchProducts': 'Search Products',

      // Messages d'interface
      'welcome': 'Welcome',
      'loading': 'Loading...',
      'error': 'Error',
      'successMessage': 'Success',
      'retry': 'Retry',
      'close': 'Close',
      'back': 'Back',
      'next': 'Next',
      'previous': 'Previous',
      'finish': 'Finish',

      // Formulaires
      'required': 'Required',
      'optional': 'Optional',
      'pleaseEnter': 'Please enter',
      'invalidFormat': 'Invalid format',

      // Actions
      'create': 'Create',
      'update': 'Update',
      'remove': 'Remove',
      'duplicate': 'Duplicate',
      'share': 'Share',
      'print': 'Print',

      // Factures
      'invoice': 'Invoice',
      'invoiceNumber': 'Invoice Number',
      'invoiceDate': 'Invoice Date',
      'dueDate': 'Due Date',
      'subtotal': 'Subtotal',
      'taxAmount': 'Tax Amount',
      'discountAmount': 'Discount Amount',
      'totalAmount': 'Total Amount',
      'paidAmount': 'Paid Amount',
      'remainingAmount': 'Remaining Amount',
      'unitPrice': 'Unit Price',
      'itemTotal': 'Item Total',
      'tvaRate': 'TVA Rate',
      'currency': 'Currency',

      // Support
      'support': 'Support',
      'contactUs': 'Contact Us',
      'sendMessage': 'Send Message',
      'yourEmail': 'Your Email',
      'subject': 'Subject',
      'message': 'Message',
      'contactInfo': 'Contact Info',
      'phone': 'Phone',
      'whatsapp': 'WhatsApp',
      'availability': 'Availability',
      'responseTime': 'Response Time',
      'supportedLanguages': 'Supported Languages',
      'email': 'Email',

      // Paramètres
      'appSettings': 'App Settings',
      'businessSettings': 'Business Settings',
      'notifications': 'Notifications',
      'pushNotifications': 'Push Notifications',
      'dataBackup': 'Data Backup',
      'aboutSupport': 'About Support',
      'logout': 'Logout',
      'version': 'Version',
      'termsOfService': 'Terms of Service',
      'advancedSettings': 'Advanced Settings',
      'dataManagement': 'Data Management and Reset',

      // Écrans et contenus
      'noDataAvailable': 'No data available',
      'refreshData': 'Refresh data',
      'viewDetails': 'View details',
      'editItem': 'Edit item',
      'deleteItem': 'Delete item',
      'confirmDelete': 'Confirm deletion',
      'deleteConfirmation': 'Are you sure you want to delete this item?',
      'yes': 'Yes',
      'no': 'No',

      // Actions rapides et navigation
      'quickActions': 'Quick Actions',
      'sale': 'Sale',
      'purchase': 'Purchase',
      'createInvoice': 'Create Invoice',
      'manageStock': 'Manage Stock',
      'viewAllClients': 'View All Clients',
      'viewAllSuppliers': 'View All Suppliers',
      'addSupplier': 'Add Supplier',
      'addClient': 'Add Client',
      'addCategory': 'Add Category',

      // Formulaires et champs
      'profile': 'Profile',
      'fullName': 'Full Name',
      'businessName': 'Business Name',
      'phoneNumber': 'Phone Number',
      'address': 'Address',
      'subscriptionStatus': 'Subscription Status',
      'subscriptionType': 'Subscription Type',
      'subscriptionStartDate': 'Subscription Start Date',
      'subscriptionEndDate': 'Subscription End Date',
      'lastPaymentDate': 'Last Payment Date',
      'lastLoginDate': 'Last Login Date',
      'activeSubscription': 'Active Subscription',
      'expiredSubscription': 'Expired Subscription',
      'noActiveSubscription': 'No Active Subscription',
      'subscriptionRemainingDays': 'You have {days} days of subscription remaining',
      'subscriptionRemainingHours': 'You have {hours} hours of subscription remaining',
      'subscriptionRemainingTime': 'You have {days} days and {hours} hours of subscription remaining',
      'subscriptionExpired': 'Subscription Expired',
      'refreshSubscription': 'Refresh Subscription',
      'subscriptionUpdated': 'Subscription status updated!',

      // Messages et notifications
      'noSalesDataAvailable': 'No sales data available',
      'noNotifications': 'No notifications',
      'ok': 'OK',
      'warning': 'Warning',
      'info': 'Information',

      // Scanner et codes-barres
      'manualBarcodeEntry': 'Manual Barcode Entry',
      'manualBarcodeEntryDescription': 'Enter the barcode manually below',
      'scanError': 'Scan error',
      'barcodeScanner': 'Scan Barcode',
      'multipleLabelsPerPage': 'Multiple labels per page',
      'numberOfLabels': 'Number of labels: ',

      // Images et sélection
      'takePhoto': 'Take Photo',
      'chooseFromGallery': 'Choose from Gallery',
      'removeImage': 'Remove Image',
      'chooseImage': 'Choose Image',
      'permissionRequired': 'Permission Required',
      'imageSelectionError': 'Error selecting image',
      'imageSelectionNotImplemented': 'Image selection not implemented',

      // Clients et fournisseurs
      'anonymousClient': 'Anonymous Client',
      'anonymousSupplier': 'Anonymous Supplier',
      'activeSupplier': 'Active Supplier',
      'activeSupplierDescription': 'The supplier can receive orders',
      'supplierDetails': 'Supplier Details',
      'clientDetails': 'Client Details',

      // Factures et POS
      'tax': 'Tax:',
      'paid': 'Paid:',
      'modifyQuantity': 'Modify Quantity',
      'modifyPrice': 'Modify Price',
      'product': 'Product:',
      'currentPrice': 'Current Price:',
      'newUnitPrice': 'New Unit Price (DH)',
      'modify': 'Modify',
      'clearCart': 'Clear Cart',
      'clearCartConfirmation': 'Are you sure you want to clear the cart?',
      'clear': 'Clear',
      'newTransaction': 'New Transaction',
      'finalizePurchase': 'Finalize Purchase',

      // Catégories
      'editCategory': 'Edit',
      'deleteCategory': 'Delete',
      'confirmDeleteCategory': 'Confirm Deletion',
      'deleteCategoryConfirmation': 'Are you sure you want to delete the category "{name}"?',
      'categoryDeletedSuccess': 'Category "{name}" deleted successfully',
      'categoryDeleteError': 'Error deleting category',

      // Crédits
      'makePayment': 'Make Payment',
      'pleaseEnterAmount': 'Please enter an amount',
      'invalidAmount': 'Invalid amount',
      'amountExceedsRemaining': 'Amount cannot exceed remaining amount',
      'paymentError': 'Payment error',
      'loadHistoryError': 'Error loading history',

      // Recherche
      'noResultsFound': 'No results found',

      // Paramètres avancés
      'advancedSettingsTitle': 'Advanced Settings',
      'completeReset': 'Complete Reset',
      'businessDataReset': 'Business Data Reset',
      'completeResetDescription': 'This action will delete ALL your data:\n• Products\n• Invoices\n• Clients\n• Settings\n• Images\n\nYou will become like a new user.',
      'businessDataResetDescription': 'This action will delete your business data:\n• Products\n• Invoices\n• Clients\n• Suppliers\n\nYour settings will be preserved.',
      'typeToConfirm': 'To confirm, type exactly:',
      'typeHere': 'Type here...',

      // Gestion des appareils
      'authorize': 'Authorize',
      'revoke': 'Revoke',
      'removeDevice': 'Remove',

      // Sauvegarde Google Drive
      'googleDriveBackup': 'Google Drive Backup',
      'connectToGoogleDrive': 'Connect to Google Drive',
      'disconnect': 'Disconnect',
      'backup': 'Backup',
      'refresh': 'Refresh',
      'size': 'Size: {size}',
      'restore': 'Restore',
      'confirmRestore': 'Confirm Restore',

      // Paramètres de l'entreprise
      'chooseCurrency': 'Choose Currency',
      'moroccanDirham': 'Moroccan Dirham (DH)',
      'euro': 'Euro (€)',
      'usDollar': 'US Dollar (\$)',
      'clearAllData': 'Clear All Data',
      'logoutConfirmation': 'Logout',
      'logoutConfirmationMessage': 'Are you sure you want to logout?',
      'chooseSound': 'Choose Sound',

      // Support
      'needHelp': 'Need Help?',
      'ourTeamIsHere': 'Our team is here to help',
      'otherContactMethods': 'Other Contact Methods',
      'availabilityHours': 'Availability Hours',
      'supportedLanguagesList': 'French, English, Arabic',
      'responseTimeHours': '24-48 hours',
      'emailAppOpened': 'Email app opened successfully',
      'cannotOpenEmailApp': 'Cannot open email app',
      'cannotOpenPhoneApp': 'Cannot open phone app',
      'cannotOpenWhatsApp': 'Cannot open WhatsApp',
      'messageMinLength': 'Message must contain at least 10 characters',
      'describeYourProblem': 'Describe your problem or question...',
      'subjectOfMessage': 'Subject of your message',
      'sending': 'Sending...',
      'sendMessageButton': 'Send Message',

      // Autorisation d'appareil
      'deviceAuthorization': 'Device Authorization',
      'deviceInfo': 'Information',
      'deviceRegisteredAutomatically': '• Your device has been automatically registered',
      'adminMustAuthorize': '• An administrator must authorize it manually',
      'youWillReceiveNotification': '• You will receive a notification once authorized',
      'cannotAccessApp': '• In the meantime, you cannot access the application',

      // Champs manquants pour les produits
      'rupture': 'Out of Stock',
      'stockFaible': 'Low Stock',
      'tous': 'All',
      'marge': 'Margin',
      'valeur': 'Value',
      'piece': 'piece',
      'modifier': 'Modify',
      'ruptureDeStock': 'Out of Stock',
      'stockSuffisant': 'Sufficient Stock',
      'stockActuel': 'Current Stock',
      'valeurStock': 'Stock Value',
      'produitsNecessitantAttention': 'Products requiring attention',
      'gererLesStocks': 'Manage Stock',
      'voirAutresProduits': 'View {count} other products',
      'stockOptimalPourTousLesProduits': 'Optimal stock for all products',
      'produitsEnStockFaible': 'products in low stock',
      'faible': 'Low',
      'okStatus': 'OK',
      'min': 'Min',
      'ruptureLabel': 'OUT OF STOCK',
      'faibleLabel': 'LOW',
      'chargement': 'Loading...',
      'erreurDeChargement': 'Loading error',
      'gestionDesStocks': 'Stock Management',
      'alertesDeStock': 'Stock Alerts',
      'produitsNecessitentAttention': 'products require your attention',
      'stockFaibleLabel': 'Low Stock',
      'produitsEnStockFaibleLabel': 'products in low stock',

      // Champs manquants pour le dashboard
      'bonjour': 'Good morning',
      'bonApresMidi': 'Good afternoon',
      'bonsoir': 'Good evening',
      'utilisateur': 'User',
      'apercuActivite': 'Here is an overview of your activity today',
      'actionsRapides': 'Quick Actions',
      'facture': 'Invoice',
      'scanner': 'Scanner',
      'nouvelleFacture': 'New invoice',
      'ajouterProduit': 'Add product',
      'nouveauClient': 'New client',
      'ajouterCategorie': 'Add category',
      'nouveauFournisseur': 'New supplier',
      'scannerProduit': 'Scan product',
      'pointDeVente': 'Point of Sale',
      'accesRapideVente': 'Quick access to sales and purchase functions',
      'vente': 'Sale',
      'achat': 'Purchase',
      'aucuneNotification': 'No notifications',
      'fermer': 'Close',
      'revenusDuJour': 'Today\'s Revenue',
      'produits': 'Products',
    },
    'ar': {
      // Navigation
      'dashboard': 'لوحة التحكم',
      'products': 'المنتجات',
      'invoices': 'الفواتير',
      'clients': 'العملاء',
      'suppliers': 'الموردين',
      'settings': 'الإعدادات',
      'more': 'المزيد',

      // Dashboard
      'todayRevenue': 'إيرادات اليوم',
      'totalProducts': 'إجمالي المنتجات',
      'totalClients': 'إجمالي العملاء',
      'lowStock': 'مخزون منخفض',
      'recentActivities': 'الأنشطة الحديثة',
      'viewAll': 'عرض الكل',
      'noRecentActivity': 'لا توجد أنشطة حديثة',
      'weeklyRevenue': 'الإيرادات الأسبوعية',
      'salesByProduct': 'المبيعات حسب المنتج',
      'stockByCategory': 'المخزون حسب الفئة',

      // Common
      'add': 'إضافة',
      'edit': 'تعديل',
      'delete': 'حذف',
      'save': 'حفظ',
      'cancel': 'إلغاء',
      'confirm': 'تأكيد',
      'search': 'بحث',
      'filter': 'تصفية',
      'name': 'الاسم',
      'description': 'الوصف',
      'price': 'السعر',
      'quantity': 'الكمية',
      'total': 'المجموع',
      'date': 'التاريخ',
      'status': 'الحالة',

      // Products
      'addProduct': 'إضافة منتج',
      'editProduct': 'تعديل المنتج',
      'productName': 'اسم المنتج',
      'productDescription': 'وصف المنتج',
      'salePrice': 'سعر البيع',
      'purchasePrice': 'سعر الشراء',
      'stock': 'المخزون',
      'category': 'الفئة',
      'barcode': 'الرمز الشريطي',
      'unit': 'الوحدة',
      'threshold': 'حد التنبيه',

      // Product Form Fields
      'basicInfo': 'المعلومات الأساسية',
      'priceStock': 'السعر والمخزون',
      'advancedOptions': 'الخيارات المتقدمة',
      'productNameRequired': 'اسم المنتج مطلوب',
      'productNameHint': 'مثال: آيفون 15 برو',
      'descriptionHint': 'وصف مفصل للمنتج',
      'noCategory': 'لا توجد فئة',
      'barcodeHint': '1234567890123',
      'sku': 'رمز المنتج',
      'skuHint': 'PROD-001',
      'scanBarcodeTooltip': 'مسح الرمز الشريطي',
      'generateBarcodeTooltip': 'لا يوجد رمز شريطي؟ إنشاء',
      'printBarcodeTooltip': 'طباعة الرمز الشريطي',
      'purchasePriceRequired': 'سعر الشراء مطلوب',
      'purchasePriceHint': '0.00',
      'salePriceRequired': 'سعر البيع مطلوب',
      'salePriceHint': '0.00',
      'invalidPrice': 'سعر غير صحيح',
      'stockQuantityRequired': 'الكمية مطلوبة',
      'stockQuantityHint': '0',
      'invalidQuantity': 'كمية غير صحيحة',
      'stockAlertThreshold': 'حد تنبيه المخزون *',
      'stockAlertThresholdHint': '10',
      'stockAlertThresholdHelper': 'تنبيه عندما ينخفض المخزون عن هذه القيمة',
      'thresholdRequired': 'الحد مطلوب',
      'invalidThreshold': 'حد غير صحيح',
      'activeProduct': 'المنتج نشط',
      'activeProductDescription': 'المنتج مرئي ومتاح للبيع',
      'productImage': 'صورة المنتج',
      'noImageSelected': 'لم يتم اختيار صورة',
      'profitPerUnit': 'الربح لكل وحدة',
      'productDetails': 'التفاصيل',
      'productStatus': 'الحالة',
      'active': 'نشط',
      'inactive': 'غير نشط',
      'createdOn': 'تم الإنشاء في',
      'modifiedOn': 'تم التعديل في',
      'noDescription': 'لا يوجد وصف',
      'notDefined': 'غير محدد',

      // Messages de succès et d'erreur
      'productCreatedSuccess': 'تم إنشاء المنتج بنجاح',
      'productUpdatedSuccess': 'تم تحديث المنتج بنجاح',
      'saveError': 'خطأ في الحفظ',
      'saveErrorMessage': 'خطأ في الحفظ: {error}',

      // Actions rapides et autres
      'adjustStock': 'تعديل المخزون',
      'stockAdjustment': 'تعديل المخزون',
      'addStock': 'إضافة',
      'removeStock': 'إزالة',
      'setStock': 'تعيين',
      'newQuantity': 'الكمية الجديدة',
      'reason': 'السبب',
      'reasonHint': 'سبب التعديل (اختياري)',
      'userNotConnected': 'خطأ: المستخدم غير متصل',
      'existingProductDialog': 'المنتج موجود',
      'existingProductMessage': 'يوجد منتج بهذا الرمز الشريطي بالفعل. هل تريد تعديله؟',

      // Import et messages
      'productsFoundInExcel': '{count} منتج تم العثور عليه في ملف إكسل',
      'noProductsFoundInExcel': 'لم يتم العثور على منتجات في ملف إكسل',
      'errorReadingFile': 'خطأ في قراءة الملف: {error}',
      'selectCategory': 'اختر فئة',
      'supportedFileFormats': 'صيغ الملفات المدعومة',
      'acceptedFormats': '📁 الصيغ المقبولة:',
      'requiredColumns': '📋 الأعمدة المطلوبة:',
      'optionalColumns': '📋 الأعمدة الاختيارية:',
      'productNameRequiredForImport': '• name - اسم المنتج (مطلوب)',
      'barcodeColumn': '• barcode - الرمز الشريطي',
      'imageColumn': '• image - رابط الصورة',
      'descriptionColumn': '• description - الوصف',
      'purchasePriceColumn': '• purchase_price - سعر الشراء',
      'salePriceColumn': '• sale_price - سعر البيع',
      'stockColumn': '• stock - كمية المخزون',
      'unitColumn': '• unit - وحدة القياس',

      // Settings
      'theme': 'المظهر',
      'language': 'اللغة',
      'scanSound': 'صوت المسح',
      'companySettings': 'إعدادات الشركة',
      'companyName': 'اسم الشركة',
      'companyLogo': 'شعار الشركة',
      'administration': 'الإدارة',
      'globalProducts': 'المنتجات العامة',
      'userManagement': 'إدارة المستخدمين',

      // Themes
      'lightTheme': 'فاتح',
      'darkTheme': 'داكن',
      'systemTheme': 'النظام',

      // Sounds
      'classicBeep': 'صفير كلاسيكي',
      'success': 'نجاح',
      'notification': 'إشعار',
      'cashRegister': 'صندوق النقد',
      'noSound': 'بدون صوت',

      // Messages
      'chooseLanguage': 'اختر اللغة',
      'chooseTheme': 'اختر المظهر',
      'chooseScanSound': 'اختر صوت المسح',
      'testSound': 'اختبار الصوت',

      // Navigation supplémentaire
      'categories': 'الفئات',
      'home': 'الرئيسية',
      'reports': 'التقارير',
      'pos': 'نقطة البيع',

      // Dépenses
      'expenses': 'المصروفات',
      'addExpense': 'إضافة مصروف',
      'expenseType': 'نوع المصروف',
      'amount': 'المبلغ',
      'rent': 'الإيجار',
      'electricity': 'الكهرباء',
      'wifi': 'الإنترنت/واي فاي',
      'other': 'أخرى',
      'monthlyExpenses': 'المصروفات الشهرية',
      'netProfit': 'الربح الصافي',

      // Import/Export
      'importProducts': 'استيراد المنتجات',
      'exportData': 'تصدير البيانات',
      'selectFile': 'اختيار ملف',
      'importFromExcel': 'استيراد من إكسل',

      // Recherche avancée
      'searchByName': 'البحث بالاسم',
      'searchByBarcode': 'البحث بالرمز الشريطي',
      'searchByCategory': 'البحث بالفئة',
      'advancedSearch': 'البحث المتقدم',
      'noResults': 'لا توجد نتائج',
      'scanBarcode': 'مسح الرمز الشريطي',
      'searchProducts': 'البحث عن المنتجات',

      // Messages d'interface
      'welcome': 'مرحباً',
      'loading': 'جاري التحميل...',
      'error': 'خطأ',
      'successMessage': 'نجح',
      'retry': 'إعادة المحاولة',
      'close': 'إغلاق',
      'back': 'رجوع',
      'next': 'التالي',
      'previous': 'السابق',
      'finish': 'إنهاء',

      // Formulaires
      'required': 'مطلوب',
      'optional': 'اختياري',
      'pleaseEnter': 'يرجى إدخال',
      'invalidFormat': 'تنسيق غير صحيح',

      // Actions
      'create': 'إنشاء',
      'update': 'تحديث',
      'remove': 'إزالة',
      'duplicate': 'نسخ',
      'share': 'مشاركة',
      'print': 'طباعة',

      // Factures
      'invoice': 'الفاتورة',
      'invoiceNumber': 'رقم الفاتورة',
      'invoiceDate': 'تاريخ الفاتورة',
      'dueDate': 'تاريخ الاستحقاق',
      'subtotal': 'الإجمالي الفرعي',
      'taxAmount': 'مبلغ الضريبة',
      'discountAmount': 'مبلغ الخصم',
      'totalAmount': 'المبلغ الإجمالي',
      'paidAmount': 'المبلغ المدفوع',
      'remainingAmount': 'المبلغ المتبقي',
      'unitPrice': 'السعر الوحدوي',
      'itemTotal': 'المجموع الكلي للصنف',
      'tvaRate': 'معدل الضريبة',
      'currency': 'العملة',

      // Support
      'support': 'الدعم',
      'contactUs': 'اتصل بنا',
      'sendMessage': 'إرسال رسالة',
      'yourEmail': 'بريدك الإلكتروني',
      'subject': 'الموضوع',
      'message': 'الرسالة',
      'contactInfo': 'معلومات الاتصال',
      'phone': 'الهاتف',
      'whatsapp': 'واتساب',
      'availability': 'التوفر',
      'responseTime': 'وقت الاستجابة',
      'supportedLanguages': 'اللغات المدعومة',
      'email': 'البريد الإلكتروني',

      // Paramètres
      'appSettings': 'إعدادات التطبيق',
      'businessSettings': 'إعدادات الشركة',
      'notifications': 'الإشعارات',
      'pushNotifications': 'الإشعارات النظامية',
      'dataBackup': 'نسخة احتياطية للبيانات',
      'aboutSupport': 'حول الدعم',
      'logout': 'تسجيل الخروج',
      'version': 'الإصدار',
      'termsOfService': 'شروط الخدمة',
      'advancedSettings': 'الإعدادات المتقدمة',
      'dataManagement': 'إدارة البيانات وإعادة التعيين',

      // Écrans et contenus
      'noDataAvailable': 'لا توجد بيانات متاحة',
      'refreshData': 'تحديث البيانات',
      'viewDetails': 'عرض التفاصيل',
      'editItem': 'تعديل العنصر',
      'deleteItem': 'حذف العنصر',
      'confirmDelete': 'تأكيد الحذف',
      'deleteConfirmation': 'هل أنت متأكد من أنك تريد حذف هذا العنصر؟',
      'yes': 'نعم',
      'no': 'لا',

      // Actions rapides et navigation
      'quickActions': 'إجراءات سريعة',
      'sale': 'بيع',
      'purchase': 'شراء',
      'createInvoice': 'إنشاء فاتورة',
      'manageStock': 'إدارة المخزون',
      'viewAllClients': 'عرض جميع العملاء',
      'viewAllSuppliers': 'عرض جميع الموردين',
      'addSupplier': 'إضافة مورد',
      'addClient': 'إضافة عميل',
      'addCategory': 'إضافة فئة',

      // Formulaires et champs
      'profile': 'الملف الشخصي',
      'fullName': 'الاسم الكامل',
      'businessName': 'اسم الشركة',
      'phoneNumber': 'رقم الهاتف',
      'address': 'العنوان',
      'subscriptionStatus': 'حالة الاشتراك',
      'subscriptionType': 'نوع الاشتراك',
      'subscriptionStartDate': 'تاريخ بداية الاشتراك',
      'subscriptionEndDate': 'تاريخ انتهاء الاشتراك',
      'lastPaymentDate': 'تاريخ آخر دفعة',
      'lastLoginDate': 'تاريخ آخر تسجيل دخول',
      'activeSubscription': 'اشتراك نشط',
      'expiredSubscription': 'اشتراك منتهي الصلاحية',
      'noActiveSubscription': 'لا يوجد اشتراك نشط',
      'subscriptionRemainingDays': 'يتبقى لك {days} أيام من الاشتراك',
      'subscriptionRemainingHours': 'يتبقى لك {hours} ساعات من الاشتراك',
      'subscriptionRemainingTime': 'يتبقى لك {days} أيام و {hours} ساعات من الاشتراك',
      'subscriptionExpired': 'انتهت صلاحية الاشتراك',
      'refreshSubscription': 'تحديث الاشتراك',
      'subscriptionUpdated': 'تم تحديث حالة الاشتراك!',

      // Messages et notifications
      'noSalesDataAvailable': 'لا توجد بيانات مبيعات متاحة',
      'noNotifications': 'لا توجد إشعارات',
      'ok': 'موافق',
      'warning': 'تحذير',
      'info': 'معلومات',

      // Scanner et codes-barres
      'manualBarcodeEntry': 'إدخال الرمز الشريطي يدوياً',
      'manualBarcodeEntryDescription': 'أدخل الرمز الشريطي يدوياً أدناه',
      'scanError': 'خطأ في المسح',
      'barcodeScanner': 'مسح الرمز الشريطي',
      'multipleLabelsPerPage': 'عدة ملصقات في الصفحة',
      'numberOfLabels': 'عدد الملصقات: ',

      // Images et sélection
      'takePhoto': 'التقاط صورة',
      'chooseFromGallery': 'اختيار من المعرض',
      'removeImage': 'إزالة الصورة',
      'chooseImage': 'اختيار صورة',
      'permissionRequired': 'مطلوب إذن',
      'imageSelectionError': 'خطأ في اختيار الصورة',
      'imageSelectionNotImplemented': 'اختيار الصورة غير مطبق',

      // Clients et fournisseurs
      'anonymousClient': 'عميل مجهول',
      'anonymousSupplier': 'مورد مجهول',
      'activeSupplier': 'مورد نشط',
      'activeSupplierDescription': 'يمكن للمورد استلام الطلبات',
      'supplierDetails': 'تفاصيل المورد',
      'clientDetails': 'تفاصيل العميل',

      // Factures et POS
      'tax': 'الضريبة:',
      'paid': 'المدفوع:',
      'modifyQuantity': 'تعديل الكمية',
      'modifyPrice': 'تعديل السعر',
      'product': 'المنتج:',
      'currentPrice': 'السعر الحالي:',
      'newUnitPrice': 'السعر الوحدوي الجديد (درهم)',
      'modify': 'تعديل',
      'clearCart': 'تفريغ السلة',
      'clearCartConfirmation': 'هل أنت متأكد من أنك تريد تفريغ السلة؟',
      'clear': 'تفريغ',
      'newTransaction': 'معاملة جديدة',
      'finalizePurchase': 'إتمام الشراء',

      // Catégories
      'editCategory': 'تعديل',
      'deleteCategory': 'حذف',
      'confirmDeleteCategory': 'تأكيد الحذف',
      'deleteCategoryConfirmation': 'هل أنت متأكد من أنك تريد حذف الفئة "{name}"؟',
      'categoryDeletedSuccess': 'تم حذف الفئة "{name}" بنجاح',
      'categoryDeleteError': 'خطأ في حذف الفئة',

      // Crédits
      'makePayment': 'إجراء الدفع',
      'pleaseEnterAmount': 'يرجى إدخال مبلغ',
      'invalidAmount': 'مبلغ غير صحيح',
      'amountExceedsRemaining': 'لا يمكن أن يتجاوز المبلغ المبلغ المتبقي',
      'paymentError': 'خطأ في الدفع',
      'loadHistoryError': 'خطأ في تحميل التاريخ',

      // Recherche
      'noResultsFound': 'لم يتم العثور على نتائج',

      // Paramètres avancés
      'advancedSettingsTitle': 'الإعدادات المتقدمة',
      'completeReset': 'إعادة تعيين كاملة',
      'businessDataReset': 'إعادة تعيين بيانات الأعمال',
      'completeResetDescription': 'سيؤدي هذا الإجراء إلى حذف جميع بياناتك:\n• المنتجات\n• الفواتير\n• العملاء\n• الإعدادات\n• الصور\n\nستصبح مثل مستخدم جديد.',
      'businessDataResetDescription': 'سيؤدي هذا الإجراء إلى حذف بيانات أعمالك:\n• المنتجات\n• الفواتير\n• العملاء\n• الموردين\n\nسيتم الحفاظ على إعداداتك.',
      'typeToConfirm': 'للتأكيد، اكتب بالضبط:',
      'typeHere': 'اكتب هنا...',

      // Gestion des appareils
      'authorize': 'تفويض',
      'revoke': 'إلغاء التفويض',
      'removeDevice': 'إزالة',

      // Sauvegarde Google Drive
      'googleDriveBackup': 'نسخة احتياطية من Google Drive',
      'connectToGoogleDrive': 'الاتصال بـ Google Drive',
      'disconnect': 'قطع الاتصال',
      'backup': 'نسخة احتياطية',
      'refresh': 'تحديث',
      'size': 'الحجم: {size}',
      'restore': 'استعادة',
      'confirmRestore': 'تأكيد الاستعادة',

      // Paramètres de l'entreprise
      'chooseCurrency': 'اختيار العملة',
      'moroccanDirham': 'الدرهم المغربي (درهم)',
      'euro': 'اليورو (€)',
      'usDollar': 'الدولار الأمريكي (\$)',
      'clearAllData': 'مسح جميع البيانات',
      'logoutConfirmation': 'تسجيل الخروج',
      'logoutConfirmationMessage': 'هل أنت متأكد من أنك تريد تسجيل الخروج؟',
      'chooseSound': 'اختيار الصوت',

      // Support
      'needHelp': 'تحتاج مساعدة؟',
      'ourTeamIsHere': 'فريقنا هنا لمساعدتك',
      'otherContactMethods': 'طرق الاتصال الأخرى',
      'availabilityHours': 'ساعات التوفر',
      'supportedLanguagesList': 'الفرنسية، الإنجليزية، العربية',
      'responseTimeHours': '24-48 ساعة',
      'emailAppOpened': 'تم فتح تطبيق البريد الإلكتروني بنجاح',
      'cannotOpenEmailApp': 'لا يمكن فتح تطبيق البريد الإلكتروني',
      'cannotOpenPhoneApp': 'لا يمكن فتح تطبيق الهاتف',
      'cannotOpenWhatsApp': 'لا يمكن فتح واتساب',
      'messageMinLength': 'يجب أن تحتوي الرسالة على 10 أحرف على الأقل',
      'describeYourProblem': 'صف مشكلتك أو سؤالك...',
      'subjectOfMessage': 'موضوع رسالتك',
      'sending': 'جاري الإرسال...',
      'sendMessageButton': 'إرسال الرسالة',

      // Autorisation d'appareil
      'deviceAuthorization': 'تفويض الجهاز',
      'deviceInfo': 'معلومات',
      'deviceRegisteredAutomatically': '• تم تسجيل جهازك تلقائياً',
      'adminMustAuthorize': '• يجب على المسؤول تفويضه يدوياً',
      'youWillReceiveNotification': '• ستتلقى إشعاراً بمجرد التفويض',
      'cannotAccessApp': '• في الوقت الحالي، لا يمكنك الوصول إلى التطبيق',

      // Champs manquants pour les produits
      'rupture': 'نفاد المخزون',
      'stockFaible': 'مخزون منخفض',
      'tous': 'الكل',
      'marge': 'الهامش',
      'valeur': 'القيمة',
      'piece': 'قطعة',
      'modifier': 'تعديل',
      'ruptureDeStock': 'نفاد المخزون',
      'stockSuffisant': 'مخزون كافي',
      'stockActuel': 'المخزون الحالي',
      'valeurStock': 'قيمة المخزون',
      'produitsNecessitantAttention': 'المنتجات التي تحتاج انتباه',
      'gererLesStocks': 'إدارة المخزون',
      'voirAutresProduits': 'عرض {count} منتجات أخرى',
      'stockOptimalPourTousLesProduits': 'مخزون مثالي لجميع المنتجات',
      'produitsEnStockFaible': 'منتجات في مخزون منخفض',
      'faible': 'منخفض',
      'okStatus': 'موافق',
      'min': 'الحد الأدنى',
      'ruptureLabel': 'نفاد المخزون',
      'faibleLabel': 'منخفض',
      'chargement': 'جاري التحميل...',
      'erreurDeChargement': 'خطأ في التحميل',
      'gestionDesStocks': 'إدارة المخزون',
      'alertesDeStock': 'تنبيهات المخزون',
      'produitsNecessitentAttention': 'منتجات تحتاج انتباهك',
      'stockFaibleLabel': 'مخزون منخفض',
      'produitsEnStockFaibleLabel': 'منتجات في مخزون منخفض',

      // Champs manquants pour le dashboard
      'bonjour': 'صباح الخير',
      'bonApresMidi': 'مساء الخير',
      'bonsoir': 'مساء الخير',
      'utilisateur': 'مستخدم',
      'apercuActivite': 'إليك نظرة عامة على نشاطك اليوم',
      'actionsRapides': 'إجراءات سريعة',
      'facture': 'فاتورة',
      'scanner': 'ماسح ضوئي',
      'nouvelleFacture': 'فاتورة جديدة',
      'ajouterProduit': 'إضافة منتج',
      'nouveauClient': 'عميل جديد',
      'ajouterCategorie': 'إضافة فئة',
      'nouveauFournisseur': 'مورد جديد',
      'scannerProduit': 'مسح منتج',
      'pointDeVente': 'نقطة البيع',
      'accesRapideVente': 'وصول سريع لوظائف البيع والشراء',
      'vente': 'بيع',
      'achat': 'شراء',
      'aucuneNotification': 'لا توجد إشعارات',
      'fermer': 'إغلاق',
      'revenusDuJour': 'إيرادات اليوم',
      'produits': 'المنتجات',
    },
  };
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  bool isSupported(Locale locale) {
    return ['fr', 'en', 'ar'].contains(locale.languageCode);
  }

  @override
  Future<AppLocalizations> load(Locale locale) async {
    return AppLocalizations(locale);
  }

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

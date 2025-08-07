import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import 'package:mobile_scanner/mobile_scanner.dart';
import 'package:go_router/go_router.dart';

import '../../models/invoice_model.dart';
import '../../models/product_model.dart';
import '../../models/client_model.dart';
import '../../models/supplier_model.dart';
import '../../providers/product_provider.dart';
import '../../providers/client_provider.dart';
import '../../providers/invoice_provider.dart';
import '../../providers/settings_provider.dart';
import '../../services/supplier_service.dart';
import '../../services/sound_service.dart';
import '../../services/credit_service.dart';
import '../../services/local_image_service.dart';
import '../../widgets/common/loading_overlay.dart';
import '../../widgets/invoices/invoice_image_picker.dart';

// Classe pour représenter un article dans le panier
class CartItem {
  final ProductModel product;
  final int quantity;
  final double unitPrice;

  CartItem({
    required this.product,
    required this.quantity,
    required this.unitPrice,
  });

  double get totalPrice => quantity * unitPrice;

  CartItem copyWith({
    ProductModel? product,
    int? quantity,
    double? unitPrice,
  }) {
    return CartItem(
      product: product ?? this.product,
      quantity: quantity ?? this.quantity,
      unitPrice: unitPrice ?? this.unitPrice,
    );
  }
}

class POSScreen extends StatefulWidget {
  final InvoiceType invoiceType;

  const POSScreen({
    super.key,
    required this.invoiceType,
  });

  @override
  State<POSScreen> createState() => _POSScreenState();
}

class _POSScreenState extends State<POSScreen> {
  final List<CartItem> _cartItems = [];
  final TextEditingController _barcodeController = TextEditingController();
  final TextEditingController _quantityController =
      TextEditingController(text: '1');
  final TextEditingController _paidAmountController = TextEditingController();
  final FocusNode _barcodeFocusNode = FocusNode();

  ClientModel? _selectedClient;
  SupplierModel? _selectedSupplier;
  bool _isAnonymousSupplier = false;
  bool _isScanning = false;
  bool _isProcessing = false;
  MobileScannerController? _scannerController;
  final SupplierService _supplierService = SupplierService();
  List<SupplierModel> _suppliers = [];
  File? _selectedInvoiceImage; // Image de la facture pour les achats

  double get _subtotal =>
      _cartItems.fold(0.0, (sum, item) => sum + item.totalPrice);
  double get _taxAmount => _subtotal * 0.0; // Pas de taxe pour l'instant
  double get _totalAmount => _subtotal + _taxAmount;
  double get _paidAmount => double.tryParse(_paidAmountController.text) ?? 0.0;
  double get _changeAmount => _paidAmount - _totalAmount;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _barcodeFocusNode.requestFocus();
      if (widget.invoiceType == InvoiceType.purchase) {
        _loadSuppliers();
      }
    });
  }

  Future<void> _loadSuppliers() async {
    try {
      final suppliers = await _supplierService.getAllSuppliers();
      setState(() {
        _suppliers = suppliers;
      });
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Erreur lors du chargement des fournisseurs: $e'),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
  }

  @override
  void dispose() {
    _barcodeController.dispose();
    _quantityController.dispose();
    _paidAmountController.dispose();
    _barcodeFocusNode.dispose();
    _scannerController?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.invoiceType == InvoiceType.sale
            ? 'Point de Vente'
            : 'Bon d\'Achat'),
        backgroundColor:
            widget.invoiceType == InvoiceType.sale ? Colors.green : Colors.blue,
        foregroundColor: Colors.white,
        actions: [
          if (_cartItems.isNotEmpty)
            IconButton(
              icon: const Icon(Icons.clear_all),
              onPressed: _clearCart,
              tooltip: 'Vider le panier',
            ),
        ],
      ),
      body: LoadingOverlay(
        isLoading: _isProcessing,
        child: Column(
          children: [
            // Section de scan et saisie
            _buildScanSection(),

            // Liste des articles
            Expanded(
              child: _buildCartList(),
            ),

            // Section totaux et paiement
            _buildTotalSection(),
          ],
        ),
      ),
    );
  }

  Widget _buildScanSection() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        children: [
          // Sélection du client (pour les ventes)
          if (widget.invoiceType == InvoiceType.sale) _buildClientSelection(),

          // Sélection du fournisseur (pour les achats)
          if (widget.invoiceType == InvoiceType.purchase)
            _buildSupplierSelection(),

          const SizedBox(height: 12),

          // Saisie du code-barres
          Row(
            children: [
              Expanded(
                flex: 3,
                child: TextField(
                  controller: _barcodeController,
                  focusNode: _barcodeFocusNode,
                  decoration: const InputDecoration(
                    labelText: 'Code-barres',
                    hintText: 'Scanner ou saisir le code-barres',
                    prefixIcon: Icon(Icons.qr_code_scanner),
                    border: OutlineInputBorder(),
                  ),
                  onSubmitted: _addProductByBarcode,
                ),
              ),
              const SizedBox(width: 8),

              // Quantité
              Expanded(
                child: TextField(
                  controller: _quantityController,
                  decoration: const InputDecoration(
                    labelText: 'Qté',
                    border: OutlineInputBorder(),
                  ),
                  keyboardType: TextInputType.number,
                  inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                ),
              ),
              const SizedBox(width: 8),

              // Bouton scanner
              IconButton.filled(
                onPressed: _toggleScanner,
                icon: Icon(_isScanning ? Icons.close : Icons.qr_code_scanner),
                tooltip: _isScanning ? 'Fermer scanner' : 'Scanner',
              ),
            ],
          ),

          // Scanner de codes-barres
          if (_isScanning)
            Container(
              margin: const EdgeInsets.only(top: 12),
              height: 200,
              decoration: BoxDecoration(
                border: Border.all(color: Colors.grey),
                borderRadius: BorderRadius.circular(8),
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: MobileScanner(
                  controller: _scannerController,
                  onDetect: _onBarcodeDetected,
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildClientSelection() {
    return Consumer<ClientProvider>(
      builder: (context, clientProvider, child) {
        return DropdownButtonFormField<ClientModel>(
          value: _selectedClient,
          decoration: const InputDecoration(
            labelText: 'Client (optionnel)',
            border: OutlineInputBorder(),
            prefixIcon: Icon(Icons.person),
          ),
          items: [
            const DropdownMenuItem<ClientModel>(
              value: null,
              child: Text('Client anonyme'),
            ),
            ...clientProvider.clients.map((client) => DropdownMenuItem(
                  value: client,
                  child: Text(client.name),
                )),
          ],
          onChanged: (client) {
            setState(() {
              _selectedClient = client;
            });
          },
        );
      },
    );
  }

  Widget _buildSupplierSelection() {
    return Column(
      children: [
        // Option fournisseur anonyme
        CheckboxListTile(
          title: const Text('Fournisseur anonyme'),
          value: _isAnonymousSupplier,
          onChanged: (value) {
            setState(() {
              _isAnonymousSupplier = value ?? false;
              if (_isAnonymousSupplier) {
                _selectedSupplier = null;
              }
            });
          },
          controlAffinity: ListTileControlAffinity.leading,
        ),

        // Sélection du fournisseur
        if (!_isAnonymousSupplier)
          DropdownButtonFormField<SupplierModel>(
            value: _selectedSupplier,
            decoration: const InputDecoration(
              labelText: 'Fournisseur',
              border: OutlineInputBorder(),
              prefixIcon: Icon(Icons.business),
            ),
            items: _suppliers
                .map((supplier) => DropdownMenuItem(
                      value: supplier,
                      child: Text(supplier.name),
                    ))
                .toList(),
            onChanged: (supplier) {
              setState(() {
                _selectedSupplier = supplier;
              });
            },
            validator: (value) {
              if (!_isAnonymousSupplier && value == null) {
                return 'Veuillez sélectionner un fournisseur ou choisir anonyme';
              }
              return null;
            },
          ),
      ],
    );
  }

  Widget _buildCartList() {
    if (_cartItems.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.shopping_cart_outlined,
              size: 64,
              color: Colors.grey[400],
            ),
            const SizedBox(height: 16),
            Text(
              'Panier vide',
              style: TextStyle(
                fontSize: 18,
                color: Colors.grey[600],
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Scannez ou saisissez un code-barres pour ajouter des produits',
              textAlign: TextAlign.center,
              style: TextStyle(
                color: Colors.grey[500],
              ),
            ),
          ],
        ),
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: _cartItems.length,
      itemBuilder: (context, index) {
        final item = _cartItems[index];
        return Card(
          margin: const EdgeInsets.only(bottom: 8),
          child: ListTile(
            leading: CircleAvatar(
              backgroundColor:
                  Theme.of(context).colorScheme.primary.withOpacity(0.1),
              child: Text(
                item.quantity.toString(),
                style: TextStyle(
                  color: Theme.of(context).colorScheme.primary,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            title: Text(
              item.product.name,
              style: const TextStyle(fontWeight: FontWeight.w600),
            ),
            subtitle: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Prix unitaire: ${item.unitPrice.toStringAsFixed(2)} DH',
                  style: TextStyle(
                    color: Colors.grey[600],
                    fontSize: 12,
                  ),
                ),
                Text(
                  'Quantité: ${item.quantity}',
                  style: TextStyle(
                    color: Colors.grey[600],
                    fontSize: 12,
                  ),
                ),
              ],
            ),
            trailing: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  '${item.totalPrice.toStringAsFixed(2)} DH',
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
                const SizedBox(width: 8),
                IconButton(
                  icon: const Icon(Icons.edit, color: Colors.blue),
                  onPressed: () => _editPrice(index),
                  tooltip: 'Modifier le prix',
                ),
                IconButton(
                  icon: const Icon(Icons.remove_circle, color: Colors.red),
                  onPressed: () => _removeFromCart(index),
                  tooltip: 'Supprimer',
                ),
              ],
            ),
            onTap: () => _editQuantity(index),
          ),
        );
      },
    );
  }

  Widget _buildTotalSection() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 4,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      child: Column(
        children: [
          // Totaux
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text('Sous-total:', style: TextStyle(fontSize: 16)),
              Text(
                '${_subtotal.toStringAsFixed(2)} DH',
                style:
                    const TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
              ),
            ],
          ),
          if (_taxAmount > 0) ...[
            const SizedBox(height: 4),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text('TVA:', style: TextStyle(fontSize: 16)),
                Text(
                  '${_taxAmount.toStringAsFixed(2)} DH',
                  style: const TextStyle(
                      fontSize: 16, fontWeight: FontWeight.w500),
                ),
              ],
            ),
          ],
          const Divider(),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Total:',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              Text(
                '${_totalAmount.toStringAsFixed(2)} DH',
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Colors.green,
                ),
              ),
            ],
          ),

          const SizedBox(height: 16),

          // Saisie du montant payé
          Row(
            children: [
              Expanded(
                child: TextField(
                  controller: _paidAmountController,
                  decoration: const InputDecoration(
                    labelText: 'Montant payé',
                    border: OutlineInputBorder(),
                    prefixIcon: Icon(Icons.payments),
                    suffixText: 'DH',
                  ),
                  keyboardType:
                      const TextInputType.numberWithOptions(decimal: true),
                  onChanged: (_) => setState(() {}),
                ),
              ),
              const SizedBox(width: 16),

              // Affichage de la monnaie
              if (_paidAmount > 0)
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                  decoration: BoxDecoration(
                    color: _changeAmount >= 0
                        ? Colors.green.withOpacity(0.1)
                        : Colors.red.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(
                      color: _changeAmount >= 0 ? Colors.green : Colors.red,
                    ),
                  ),
                  child: Column(
                    children: [
                      Text(
                        _changeAmount >= 0 ? 'Monnaie' : 'Manque',
                        style: TextStyle(
                          fontSize: 12,
                          color: _changeAmount >= 0 ? Colors.green : Colors.red,
                        ),
                      ),
                      Text(
                        '${_changeAmount.abs().toStringAsFixed(2)} DH',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: _changeAmount >= 0 ? Colors.green : Colors.red,
                        ),
                      ),
                    ],
                  ),
                ),
            ],
          ),

          const SizedBox(height: 16),

          // Boutons d'action
          Row(
            children: [
              Expanded(
                child: ElevatedButton.icon(
                  onPressed: _cartItems.isEmpty ? null : _processInvoice,
                  icon: const Icon(Icons.receipt_long),
                  label: Text(widget.invoiceType == InvoiceType.sale
                      ? 'Finaliser Vente'
                      : 'Finaliser Achat'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: widget.invoiceType == InvoiceType.sale
                        ? Colors.green
                        : Colors.blue,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 12),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  // Méthodes pour la gestion du scanner et des produits
  void _toggleScanner() {
    setState(() {
      _isScanning = !_isScanning;
      if (_isScanning) {
        _scannerController = MobileScannerController();
      } else {
        _scannerController?.dispose();
        _scannerController = null;
      }
    });
  }

  void _onBarcodeDetected(BarcodeCapture capture) {
    final List<Barcode> barcodes = capture.barcodes;
    if (barcodes.isNotEmpty) {
      final barcode = barcodes.first.rawValue;
      if (barcode != null) {
        // Jouer le son de scan selon les paramètres utilisateur
        final settings = context.read<SettingsProvider>();
        SoundService.playSound(settings.scanSound);

        _barcodeController.text = barcode;
        _addProductByBarcode(barcode);
        _toggleScanner(); // Fermer le scanner après scan
      }
    }
  }

  void _addProductByBarcode(String barcode) async {
    if (barcode.isEmpty) return;

    final productProvider =
        Provider.of<ProductProvider>(context, listen: false);
    final product = productProvider.products.firstWhere(
      (p) => p.barcode == barcode,
      orElse: () => throw Exception('Produit non trouvé'),
    );

    if (product.id.isEmpty) {
      _showErrorSnackBar('Produit avec le code-barres "$barcode" non trouvé');
      return;
    }

    final quantity = int.tryParse(_quantityController.text) ?? 1;
    _addToCart(product, quantity);

    // Réinitialiser les champs
    _barcodeController.clear();
    _quantityController.text = '1';
    _barcodeFocusNode.requestFocus();
  }

  void _addToCart(ProductModel product, int quantity) {
    setState(() {
      // Vérifier si le produit est déjà dans le panier
      final existingIndex =
          _cartItems.indexWhere((item) => item.product.id == product.id);

      if (existingIndex != -1) {
        // Mettre à jour la quantité
        _cartItems[existingIndex] = _cartItems[existingIndex].copyWith(
          quantity: _cartItems[existingIndex].quantity + quantity,
        );
      } else {
        // Ajouter un nouvel article
        _cartItems.add(CartItem(
          product: product,
          quantity: quantity,
          unitPrice: widget.invoiceType == InvoiceType.sale
              ? product.sellingPrice
              : product.purchasePrice,
        ));
      }
    });
  }

  void _removeFromCart(int index) {
    setState(() {
      _cartItems.removeAt(index);
    });
  }

  void _editQuantity(int index) {
    final item = _cartItems[index];
    final quantityController = TextEditingController(text: item.quantity.toString());

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Modifier la quantité'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text('Produit: ${item.product.name}'),
            const SizedBox(height: 16),
            TextField(
              controller: quantityController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'Quantité',
                border: OutlineInputBorder(),
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Annuler'),
          ),
          ElevatedButton(
            onPressed: () {
              final newQuantity = int.tryParse(quantityController.text);
              if (newQuantity != null && newQuantity > 0) {
                setState(() {
                  _cartItems[index] = item.copyWith(quantity: newQuantity);
                });
                Navigator.of(context).pop();
              }
            },
            child: const Text('Modifier'),
          ),
        ],
      ),
    );
  }

  void _editPrice(int index) {
    final item = _cartItems[index];
    final priceController = TextEditingController(text: item.unitPrice.toStringAsFixed(2));

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Modifier le prix'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text('Produit: ${item.product.name}'),
            const SizedBox(height: 8),
            Text(
              'Prix actuel: ${item.unitPrice.toStringAsFixed(2)} DH',
              style: TextStyle(
                color: Colors.grey[600],
                fontSize: 14,
              ),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: priceController,
              keyboardType: const TextInputType.numberWithOptions(decimal: true),
              decoration: const InputDecoration(
                labelText: 'Nouveau prix unitaire (DH)',
                border: OutlineInputBorder(),
                prefixText: 'DH ',
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Total: ${(double.tryParse(priceController.text) ?? 0) * item.quantity} DH',
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 16,
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Annuler'),
          ),
          ElevatedButton(
            onPressed: () {
              final newPrice = double.tryParse(priceController.text);
              if (newPrice != null && newPrice >= 0) {
                setState(() {
                  _cartItems[index] = item.copyWith(unitPrice: newPrice);
                });
                Navigator.of(context).pop();
              }
            },
            child: const Text('Modifier'),
          ),
        ],
      ),
    );
  }

  void _clearCart() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Vider le panier'),
        content: const Text('Êtes-vous sûr de vouloir vider le panier ?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Annuler'),
          ),
          ElevatedButton(
            onPressed: () {
              setState(() {
                _cartItems.clear();
              });
              Navigator.pop(context);
            },
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
            child: const Text('Vider'),
          ),
        ],
      ),
    );
  }

  void _processInvoice() async {
    print(
        '🎯 POS: _processInvoice appelée - Items dans le panier: ${_cartItems.length}');

    if (_cartItems.isEmpty) {
      print('⚠️ POS: Panier vide, arrêt du traitement');
      return;
    }

    // Vérifier le paiement pour les ventes
    if (widget.invoiceType == InvoiceType.sale && _paidAmount < _totalAmount) {
      // Gérer le crédit client
      if (_selectedClient == null) {
        _showErrorSnackBar(
            'Veuillez sélectionner un client pour un paiement partiel');
        return;
      }

      final remainingAmount = _totalAmount - _paidAmount;
      if (!_selectedClient!.canPurchase(remainingAmount)) {
        _showErrorSnackBar('Limite de crédit dépassée pour ce client');
        return;
      }
    }

    // Pour les achats, afficher un dialog pour ajouter une image
    if (widget.invoiceType == InvoiceType.purchase) {
      final shouldContinue = await _showPurchaseConfirmationDialog();
      if (!shouldContinue) return;
    }

    setState(() {
      _isProcessing = true;
    });

    try {
      final invoiceProvider =
          Provider.of<InvoiceProvider>(context, listen: false);

      // Générer un numéro de facture
      final invoiceNumber = _generateInvoiceNumber();

      // Sauvegarder l'image de facture si elle existe (pour les achats)
      String? savedImagePath;
      if (widget.invoiceType == InvoiceType.purchase && _selectedInvoiceImage != null) {
        // Générer un ID temporaire pour la facture pour nommer l'image
        final tempInvoiceId = DateTime.now().millisecondsSinceEpoch.toString();
        savedImagePath = await LocalImageService.saveInvoiceImage(_selectedInvoiceImage!, tempInvoiceId);
        print('📸 Image de facture sauvegardée: $savedImagePath');
      }

      // Créer la facture
      final invoice = InvoiceModel(
        id: '',
        userId: '',
        clientId:
            widget.invoiceType == InvoiceType.sale ? _selectedClient?.id : null,
        supplierId:
            widget.invoiceType == InvoiceType.purchase && !_isAnonymousSupplier
                ? _selectedSupplier?.id
                : null,
        invoiceNumber: invoiceNumber,
        type: widget.invoiceType,
        invoiceDate: DateTime.now(),
        dueDate: null,
        subtotal: _subtotal,
        taxAmount: _taxAmount,
        discountAmount: 0.0,
        totalAmount: _totalAmount,
        paidAmount: _paidAmount,
        status: _paidAmount >= _totalAmount
            ? InvoiceStatus.paid
            : InvoiceStatus.validated,
        notes: null,
        imagePath: savedImagePath, // Ajouter le chemin de l'image
        createdAt: DateTime.now(),
        updatedAt: DateTime.now(),
        client: widget.invoiceType == InvoiceType.sale ? _selectedClient : null,
        supplier:
            widget.invoiceType == InvoiceType.purchase && !_isAnonymousSupplier
                ? _selectedSupplier
                : null,
      );

      // Créer les articles de la facture
      final items = _cartItems
          .map((cartItem) => InvoiceItemModel(
                id: '',
                invoiceId: '',
                productId: cartItem.product.id,
                quantity: cartItem.quantity,
                unitPrice: cartItem.unitPrice,
                totalPrice: cartItem.totalPrice,
                createdAt: DateTime.now(),
                product: cartItem.product,
              ))
          .toList();

      // Sauvegarder la facture
      print(
          '🎯 POS: Appel de invoiceProvider.createInvoice avec ${items.length} items');
      final success = await invoiceProvider.createInvoice(invoice, items);
      print('🎯 POS: Résultat de createInvoice: $success');

      if (success) {
        // Le crédit sera automatiquement créé par InvoiceService.markAsPaid()
        // si c'est un paiement partiel - pas besoin de le faire ici
        print('✅ Facture créée avec succès');

        _showSuccessDialog();
      } else {
        _showErrorSnackBar('Erreur lors de la création de la facture');
      }
    } catch (e) {
      _showErrorSnackBar('Erreur: $e');
    } finally {
      setState(() {
        _isProcessing = false;
      });
    }
  }

  String _generateInvoiceNumber() {
    final now = DateTime.now();
    final prefix = widget.invoiceType == InvoiceType.sale ? 'VTE' : 'ACH';
    return '$prefix${now.year}${now.month.toString().padLeft(2, '0')}${now.day.toString().padLeft(2, '0')}-${now.millisecondsSinceEpoch.toString().substring(8)}';
  }

  void _showErrorSnackBar(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: Colors.red,
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  void _showSuccessDialog() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        title: Row(
          children: [
            Icon(
              Icons.check_circle,
              color: Colors.green,
              size: 32,
            ),
            const SizedBox(width: 12),
            Text(widget.invoiceType == InvoiceType.sale
                ? 'Vente réussie'
                : 'Achat enregistré'),
          ],
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Total: ${_totalAmount.toStringAsFixed(2)} DH'),
            Text('Payé: ${_paidAmount.toStringAsFixed(2)} DH'),
            if (_changeAmount > 0)
              Text(
                'Monnaie à rendre: ${_changeAmount.toStringAsFixed(2)} DH',
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  color: Colors.green,
                ),
              ),
            if (_changeAmount < 0)
              Text(
                'Crédit ajouté: ${_changeAmount.abs().toStringAsFixed(2)} DH',
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  color: Colors.orange,
                ),
              ),
          ],
        ),
        actions: [
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context); // Fermer le dialog
              _resetForm();
            },
            child: const Text('Nouvelle transaction'),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context); // Fermer le dialog
              context.pop(); // Retourner à l'écran précédent
            },
            child: const Text('Terminer'),
          ),
        ],
      ),
    );
  }

  void _resetForm() {
    setState(() {
      _cartItems.clear();
      _selectedClient = null;
      _paidAmountController.clear();
      _barcodeController.clear();
      _quantityController.text = '1';
      _selectedInvoiceImage = null; // Réinitialiser l'image
    });
    _barcodeFocusNode.requestFocus();
  }

  Future<bool> _showPurchaseConfirmationDialog() async {
    File? tempImage = _selectedInvoiceImage;

    final result = await showDialog<bool>(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext context) {
        return StatefulBuilder(
          builder: (context, setDialogState) {
            return AlertDialog(
              title: const Text('Finaliser l\'achat'),
              content: SizedBox(
                width: double.maxFinite,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Montant total: ${_totalAmount.toStringAsFixed(2)} DH',
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 16),
                    InvoiceImagePicker(
                      initialImage: tempImage,
                      onImageSelected: (File? image) {
                        setDialogState(() {
                          tempImage = image;
                        });
                      },
                      title: 'Image de la facture d\'achat (optionnel)',
                    ),
                  ],
                ),
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.of(context).pop(false),
                  child: const Text('Annuler'),
                ),
                ElevatedButton(
                  onPressed: () {
                    setState(() {
                      _selectedInvoiceImage = tempImage;
                    });
                    Navigator.of(context).pop(true);
                  },
                  child: const Text('Confirmer'),
                ),
              ],
            );
          },
        );
      },
    );

    return result ?? false;
  }
}

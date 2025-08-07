import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';
import 'package:share_plus/share_plus.dart';
import 'package:path_provider/path_provider.dart';
import 'dart:io';
import 'dart:typed_data';
import '../models/invoice_model.dart';
import '../services/auth_service.dart';
import '../services/email_service.dart';
import '../widgets/local_image_widget.dart';

import '../config/app_theme.dart';
import 'package:intl/intl.dart';

class InvoiceDetailScreen extends StatefulWidget {
  final InvoiceModel invoice;

  const InvoiceDetailScreen({
    Key? key,
    required this.invoice,
  }) : super(key: key);

  @override
  State<InvoiceDetailScreen> createState() => _InvoiceDetailScreenState();
}

// Classe utilitaire pour le formatage
class _FormatUtils {
  static String formatDate(DateTime date) {
    return DateFormat('dd/MM/yyyy').format(date);
  }

  static String formatCurrency(double amount) {
    return '${amount.toStringAsFixed(2)} DH';
  }
}

class _InvoiceDetailScreenState extends State<InvoiceDetailScreen> {
  final AuthService _authService = AuthService.instance;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Facture ${widget.invoice.invoiceNumber}'),
        backgroundColor: AppTheme.primaryColor,
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            icon: const Icon(Icons.print),
            onPressed: _printInvoice,
            tooltip: 'Imprimer',
          ),
          IconButton(
            icon: const Icon(Icons.share),
            onPressed: _shareInvoice,
            tooltip: 'Partager',
          ),
          PopupMenuButton<String>(
            onSelected: _handleMenuAction,
            itemBuilder: (context) => [
              const PopupMenuItem(
                value: 'email',
                child: Row(
                  children: [
                    Icon(Icons.email),
                    SizedBox(width: 8),
                    Text('Envoyer par email'),
                  ],
                ),
              ),
              const PopupMenuItem(
                value: 'duplicate',
                child: Row(
                  children: [
                    Icon(Icons.copy),
                    SizedBox(width: 8),
                    Text('Dupliquer'),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildInvoiceHeader(),
            const SizedBox(height: 20),
            _buildClientSupplierInfo(),
            const SizedBox(height: 20),
            _buildInvoiceItems(),
            const SizedBox(height: 20),
            _buildInvoiceSummary(),
            const SizedBox(height: 20),
            _buildPaymentInfo(),
            if (widget.invoice.notes != null &&
                widget.invoice.notes!.isNotEmpty) ...[
              const SizedBox(height: 20),
              _buildNotes(),
            ],
            if (widget.invoice.imagePath != null &&
                widget.invoice.imagePath!.isNotEmpty) ...[
              const SizedBox(height: 20),
              _buildInvoiceImage(),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildInvoiceHeader() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      widget.invoice.type == InvoiceType.sale
                          ? 'FACTURE DE VENTE'
                          : 'BON D\'ACHAT',
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: AppTheme.primaryColor,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'N° ${widget.invoice.invoiceNumber}',
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    color: _getStatusColor(widget.invoice.status),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    _getStatusText(widget.invoice.status),
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text('Date de facturation:',
                          style: TextStyle(fontWeight: FontWeight.w500)),
                      Text(_FormatUtils.formatDate(widget.invoice.invoiceDate)),
                    ],
                  ),
                ),
                if (widget.invoice.dueDate != null)
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text('Date d\'échéance:',
                            style: TextStyle(fontWeight: FontWeight.w500)),
                        Text(_FormatUtils.formatDate(widget.invoice.dueDate!)),
                      ],
                    ),
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildClientSupplierInfo() {
    final isClient = widget.invoice.type == InvoiceType.sale;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              isClient ? 'INFORMATIONS CLIENT' : 'INFORMATIONS FOURNISSEUR',
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: AppTheme.primaryColor,
              ),
            ),
            const SizedBox(height: 12),
            if (isClient && widget.invoice.client != null) ...[
              _buildInfoRow('Nom:', widget.invoice.client!.name),
              if (widget.invoice.client!.email != null)
                _buildInfoRow('Email:', widget.invoice.client!.email!),
              if (widget.invoice.client!.phone != null)
                _buildInfoRow('Téléphone:', widget.invoice.client!.phone!),
            ] else if (!isClient && widget.invoice.supplier != null) ...[
              _buildInfoRow('Nom:', widget.invoice.supplier!.name),
              if (widget.invoice.supplier!.email != null)
                _buildInfoRow('Email:', widget.invoice.supplier!.email!),
              if (widget.invoice.supplier!.phone != null)
                _buildInfoRow('Téléphone:', widget.invoice.supplier!.phone!),
            ] else ...[
              Text(
                isClient ? 'Client anonyme' : 'Fournisseur anonyme',
                style: const TextStyle(fontStyle: FontStyle.italic),
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildInfoRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 4),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 100,
            child: Text(
              label,
              style: const TextStyle(fontWeight: FontWeight.w500),
            ),
          ),
          Expanded(child: Text(value)),
        ],
      ),
    );
  }

  Widget _buildInvoiceItems() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'ARTICLES',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: AppTheme.primaryColor,
              ),
            ),
            const SizedBox(height: 12),
            if (widget.invoice.items != null &&
                widget.invoice.items!.isNotEmpty) ...[
              Table(
                columnWidths: const {
                  0: FlexColumnWidth(3),
                  1: FlexColumnWidth(1),
                  2: FlexColumnWidth(1.5),
                  3: FlexColumnWidth(1.5),
                },
                children: [
                  const TableRow(
                    decoration: BoxDecoration(color: Colors.grey),
                    children: [
                      Padding(
                        padding: EdgeInsets.all(8),
                        child: Text('Article',
                            style: TextStyle(fontWeight: FontWeight.bold)),
                      ),
                      Padding(
                        padding: EdgeInsets.all(8),
                        child: Text('Qté',
                            style: TextStyle(fontWeight: FontWeight.bold)),
                      ),
                      Padding(
                        padding: EdgeInsets.all(8),
                        child: Text('Prix U.',
                            style: TextStyle(fontWeight: FontWeight.bold)),
                      ),
                      Padding(
                        padding: EdgeInsets.all(8),
                        child: Text('Total',
                            style: TextStyle(fontWeight: FontWeight.bold)),
                      ),
                    ],
                  ),
                  ...widget.invoice.items!.map((item) => TableRow(
                        children: [
                          Padding(
                            padding: const EdgeInsets.all(8),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  item.product?.name ?? 'Produit inconnu',
                                  style: const TextStyle(
                                      fontWeight: FontWeight.w500),
                                ),
                                if (item.product?.unit != null)
                                  Text(
                                    'Unité: ${item.product!.unit}',
                                    style: const TextStyle(
                                        fontSize: 12, color: Colors.grey),
                                  ),
                              ],
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.all(8),
                            child: Text('${item.quantity}'),
                          ),
                          Padding(
                            padding: const EdgeInsets.all(8),
                            child: Text(
                                _FormatUtils.formatCurrency(item.unitPrice)),
                          ),
                          Padding(
                            padding: const EdgeInsets.all(8),
                            child: Text(
                              _FormatUtils.formatCurrency(item.totalPrice),
                              style:
                                  const TextStyle(fontWeight: FontWeight.w500),
                            ),
                          ),
                        ],
                      )),
                ],
              ),
            ] else ...[
              const Text('Aucun article dans cette facture'),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildInvoiceSummary() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'RÉSUMÉ',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: AppTheme.primaryColor,
              ),
            ),
            const SizedBox(height: 12),
            _buildSummaryRow('Sous-total:', widget.invoice.subtotal),
            if (widget.invoice.discountAmount > 0)
              _buildSummaryRow('Remise:', -widget.invoice.discountAmount),
            if (widget.invoice.taxAmount > 0)
              _buildSummaryRow('TVA:', widget.invoice.taxAmount),
            const Divider(),
            _buildSummaryRow(
              'TOTAL:',
              widget.invoice.totalAmount,
              isTotal: true,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSummaryRow(String label, double amount, {bool isTotal = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: TextStyle(
              fontWeight: isTotal ? FontWeight.bold : FontWeight.normal,
              fontSize: isTotal ? 16 : 14,
            ),
          ),
          Text(
            _FormatUtils.formatCurrency(amount),
            style: TextStyle(
              fontWeight: isTotal ? FontWeight.bold : FontWeight.normal,
              fontSize: isTotal ? 16 : 14,
              color: isTotal ? AppTheme.primaryColor : null,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPaymentInfo() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'INFORMATIONS DE PAIEMENT',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: AppTheme.primaryColor,
              ),
            ),
            const SizedBox(height: 12),
            _buildSummaryRow('Montant total:', widget.invoice.totalAmount),
            _buildSummaryRow('Montant payé:', widget.invoice.paidAmount),
            _buildSummaryRow(
              'Reste à payer:',
              widget.invoice.totalAmount - widget.invoice.paidAmount,
              isTotal: true,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildNotes() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'NOTES',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: AppTheme.primaryColor,
              ),
            ),
            const SizedBox(height: 12),
            Text(widget.invoice.notes!),
          ],
        ),
      ),
    );
  }

  Color _getStatusColor(InvoiceStatus status) {
    switch (status) {
      case InvoiceStatus.draft:
        return Colors.grey;
      case InvoiceStatus.validated:
        return Colors.blue;
      case InvoiceStatus.paid:
        return Colors.green;
      case InvoiceStatus.cancelled:
        return Colors.orange;
    }
  }

  String _getStatusText(InvoiceStatus status) {
    switch (status) {
      case InvoiceStatus.draft:
        return 'Brouillon';
      case InvoiceStatus.validated:
        return 'Validée';
      case InvoiceStatus.paid:
        return 'Payée';
      case InvoiceStatus.cancelled:
        return 'Annulée';
    }
  }

  void _handleMenuAction(String action) {
    switch (action) {
      case 'email':
        _sendByEmail();
        break;
      case 'duplicate':
        _duplicateInvoice();
        break;
    }
  }

  Future<void> _printInvoice() async {
    try {
      final pdf = await _generatePDF();
      await Printing.layoutPdf(
        onLayout: (format) async => pdf,
        name: 'Facture_${widget.invoice.invoiceNumber}.pdf',
      );
    } catch (e) {
      _showErrorSnackBar('Erreur lors de l\'impression: $e');
    }
  }

  Future<void> _shareInvoice() async {
    try {
      final pdf = await _generatePDF();
      final tempDir = await getTemporaryDirectory();
      final file =
          File('${tempDir.path}/Facture_${widget.invoice.invoiceNumber}.pdf');
      await file.writeAsBytes(pdf);

      await Share.shareXFiles(
        [XFile(file.path)],
        text: 'Facture ${widget.invoice.invoiceNumber}',
      );
    } catch (e) {
      _showErrorSnackBar('Erreur lors du partage: $e');
    }
  }

  Future<void> _sendByEmail() async {
    try {
      final pdf = await _generatePDF();
      if (mounted) {
        await EmailService.showEmailDialog(
          context: context,
          invoice: widget.invoice,
          pdfBytes: pdf,
        );
      }
    } catch (e) {
      if (mounted) {
        _showErrorSnackBar('Erreur lors de la préparation de l\'email: $e');
      }
    }
  }

  void _duplicateInvoice() {
    // TODO: Implémenter la duplication de facture
    _showInfoSnackBar('Fonctionnalité de duplication à implémenter');
  }

  Future<Uint8List> _generatePDF() async {
    final pdf = pw.Document();

    pdf.addPage(
      pw.Page(
        pageFormat: PdfPageFormat.a4,
        build: (pw.Context context) {
          return pw.Column(
            crossAxisAlignment: pw.CrossAxisAlignment.start,
            children: [
              // En-tête
              pw.Row(
                mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                children: [
                  pw.Column(
                    crossAxisAlignment: pw.CrossAxisAlignment.start,
                    children: [
                      pw.Text(
                        widget.invoice.type == InvoiceType.sale
                            ? 'FACTURE DE VENTE'
                            : 'BON D\'ACHAT',
                        style: pw.TextStyle(
                            fontSize: 20, fontWeight: pw.FontWeight.bold),
                      ),
                      pw.Text('N° ${widget.invoice.invoiceNumber}'),
                    ],
                  ),
                  pw.Column(
                    crossAxisAlignment: pw.CrossAxisAlignment.end,
                    children: [
                      pw.Text(
                          'Date: ${_FormatUtils.formatDate(widget.invoice.invoiceDate)}'),
                      if (widget.invoice.dueDate != null)
                        pw.Text(
                            'Échéance: ${_FormatUtils.formatDate(widget.invoice.dueDate!)}'),
                    ],
                  ),
                ],
              ),
              pw.SizedBox(height: 20),

              // Informations client/fournisseur
              if (widget.invoice.client != null ||
                  widget.invoice.supplier != null) ...[
                pw.Text(
                  widget.invoice.type == InvoiceType.sale
                      ? 'CLIENT:'
                      : 'FOURNISSEUR:',
                  style: pw.TextStyle(fontWeight: pw.FontWeight.bold),
                ),
                pw.SizedBox(height: 5),
                if (widget.invoice.client != null) ...[
                  pw.Text(widget.invoice.client!.name),
                  if (widget.invoice.client!.email != null)
                    pw.Text(widget.invoice.client!.email!),
                  if (widget.invoice.client!.phone != null)
                    pw.Text(widget.invoice.client!.phone!),
                ],
                if (widget.invoice.supplier != null) ...[
                  pw.Text(widget.invoice.supplier!.name),
                  if (widget.invoice.supplier!.email != null)
                    pw.Text(widget.invoice.supplier!.email!),
                  if (widget.invoice.supplier!.phone != null)
                    pw.Text(widget.invoice.supplier!.phone!),
                ],
                pw.SizedBox(height: 20),
              ],

              // Articles
              if (widget.invoice.items != null &&
                  widget.invoice.items!.isNotEmpty) ...[
                pw.Table(
                  border: pw.TableBorder.all(),
                  children: [
                    pw.TableRow(
                      decoration:
                          const pw.BoxDecoration(color: PdfColors.grey300),
                      children: [
                        pw.Padding(
                          padding: const pw.EdgeInsets.all(8),
                          child: pw.Text('Article',
                              style:
                                  pw.TextStyle(fontWeight: pw.FontWeight.bold)),
                        ),
                        pw.Padding(
                          padding: const pw.EdgeInsets.all(8),
                          child: pw.Text('Qté',
                              style:
                                  pw.TextStyle(fontWeight: pw.FontWeight.bold)),
                        ),
                        pw.Padding(
                          padding: const pw.EdgeInsets.all(8),
                          child: pw.Text('Prix U.',
                              style:
                                  pw.TextStyle(fontWeight: pw.FontWeight.bold)),
                        ),
                        pw.Padding(
                          padding: const pw.EdgeInsets.all(8),
                          child: pw.Text('Total',
                              style:
                                  pw.TextStyle(fontWeight: pw.FontWeight.bold)),
                        ),
                      ],
                    ),
                    ...widget.invoice.items!.map((item) => pw.TableRow(
                          children: [
                            pw.Padding(
                              padding: const pw.EdgeInsets.all(8),
                              child: pw.Text(
                                  item.product?.name ?? 'Produit inconnu'),
                            ),
                            pw.Padding(
                              padding: const pw.EdgeInsets.all(8),
                              child: pw.Text('${item.quantity}'),
                            ),
                            pw.Padding(
                              padding: const pw.EdgeInsets.all(8),
                              child: pw.Text(
                                  _FormatUtils.formatCurrency(item.unitPrice)),
                            ),
                            pw.Padding(
                              padding: const pw.EdgeInsets.all(8),
                              child: pw.Text(
                                  _FormatUtils.formatCurrency(item.totalPrice)),
                            ),
                          ],
                        )),
                  ],
                ),
                pw.SizedBox(height: 20),
              ],

              // Résumé
              pw.Align(
                alignment: pw.Alignment.centerRight,
                child: pw.Container(
                  width: 200,
                  child: pw.Column(
                    children: [
                      pw.Row(
                        mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                        children: [
                          pw.Text('Sous-total:'),
                          pw.Text(_FormatUtils.formatCurrency(
                              widget.invoice.subtotal)),
                        ],
                      ),
                      if (widget.invoice.discountAmount > 0)
                        pw.Row(
                          mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                          children: [
                            pw.Text('Remise:'),
                            pw.Text(_FormatUtils.formatCurrency(
                                -widget.invoice.discountAmount)),
                          ],
                        ),
                      if (widget.invoice.taxAmount > 0)
                        pw.Row(
                          mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                          children: [
                            pw.Text('TVA:'),
                            pw.Text(_FormatUtils.formatCurrency(
                                widget.invoice.taxAmount)),
                          ],
                        ),
                      pw.Divider(),
                      pw.Row(
                        mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                        children: [
                          pw.Text('TOTAL:',
                              style:
                                  pw.TextStyle(fontWeight: pw.FontWeight.bold)),
                          pw.Text(
                            _FormatUtils.formatCurrency(
                                widget.invoice.totalAmount),
                            style: pw.TextStyle(fontWeight: pw.FontWeight.bold),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),

              // Notes
              if (widget.invoice.notes != null &&
                  widget.invoice.notes!.isNotEmpty) ...[
                pw.SizedBox(height: 20),
                pw.Text('Notes:',
                    style: pw.TextStyle(fontWeight: pw.FontWeight.bold)),
                pw.Text(widget.invoice.notes!),
              ],
            ],
          );
        },
      ),
    );

    return pdf.save();
  }

  void _showErrorSnackBar(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: Colors.red,
      ),
    );
  }

  void _showInfoSnackBar(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: Colors.blue,
      ),
    );
  }

  Widget _buildInvoiceImage() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const Icon(
                  Icons.image,
                  color: AppTheme.primaryColor,
                  size: 20,
                ),
                const SizedBox(width: 8),
                const Text(
                  'IMAGE DE LA FACTURE',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: AppTheme.primaryColor,
                  ),
                ),
                const Spacer(),
                IconButton(
                  onPressed: () => _showFullScreenImage(),
                  icon: const Icon(Icons.fullscreen),
                  tooltip: 'Voir en plein écran',
                ),
              ],
            ),
            const SizedBox(height: 12),
            GestureDetector(
              onTap: _showFullScreenImage,
              child: Container(
                width: double.infinity,
                height: 200,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: Colors.grey[300]!),
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: LocalImageWidget(
                    imagePath: widget.invoice.imagePath,
                    fit: BoxFit.cover,
                    placeholder: Container(
                      color: Colors.grey[100],
                      child: const Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              Icons.image_not_supported,
                              size: 48,
                              color: Colors.grey,
                            ),
                            SizedBox(height: 8),
                            Text(
                              'Image non disponible',
                              style: TextStyle(color: Colors.grey),
                            ),
                          ],
                        ),
                      ),
                    ),
                    errorWidget: Container(
                      color: Colors.grey[100],
                      child: const Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              Icons.error_outline,
                              size: 48,
                              color: Colors.red,
                            ),
                            SizedBox(height: 8),
                            Text(
                              'Erreur de chargement',
                              style: TextStyle(color: Colors.red),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showFullScreenImage() {
    if (widget.invoice.imagePath != null && widget.invoice.imagePath!.isNotEmpty) {
      FullScreenImageWidget.show(
        context,
        widget.invoice.imagePath!,
        title: 'Facture ${widget.invoice.invoiceNumber}',
      );
    }
  }
}

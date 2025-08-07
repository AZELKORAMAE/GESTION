import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../models/invoice_model.dart';
import '../../config/app_router.dart';
import '../../main.dart';

class InvoiceListItem extends StatelessWidget {
  final InvoiceModel invoice;

  const InvoiceListItem({
    super.key,
    required this.invoice,
  });

  @override
  Widget build(BuildContext context) {
    // Couleurs selon le type de facture
    final Color cardColor = invoice.type == InvoiceType.sale
        ? Colors.blue.withOpacity(0.1)  // Bleu pour les ventes
        : Colors.amber.withOpacity(0.1); // Jaune pour les achats

    final Color borderColor = invoice.type == InvoiceType.sale
        ? Colors.blue.withOpacity(0.3)
        : Colors.amber.withOpacity(0.3);

    return Card(
      margin: const EdgeInsets.only(bottom: 8),
      color: cardColor,
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: borderColor, width: 1.5),
        ),
        child: ListTile(
        contentPadding: const EdgeInsets.all(12),
        leading: CircleAvatar(
          backgroundColor: _getStatusColor().withOpacity(0.1),
          child: Icon(
            _getStatusIcon(),
            color: _getStatusColor(),
          ),
        ),
        title: Text(
          invoice.invoiceNumber,
          style: const TextStyle(fontWeight: FontWeight.w600),
        ),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (invoice.clientName != null) ...[
              const SizedBox(height: 4),
              Text(
                'Client: ${invoice.clientName}',
                style: TextStyle(
                  color: Colors.grey[600],
                  fontSize: 12,
                ),
              ),
            ],
            const SizedBox(height: 4),
            Row(
              children: [
                Text(
                  'Date: ${AppUtils.formatDate(invoice.invoiceDate)}',
                  style: TextStyle(
                    color: Colors.grey[600],
                    fontSize: 12,
                  ),
                ),
                if (invoice.dueDate != null) ...[
                  const SizedBox(width: 16),
                  Text(
                    'Échéance: ${AppUtils.formatDate(invoice.dueDate!)}',
                    style: TextStyle(
                      color: invoice.isOverdue ? Colors.red : Colors.grey[600],
                      fontSize: 12,
                    ),
                  ),
                ],
              ],
            ),
          ],
        ),
        trailing: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Text(
              AppUtils.formatCurrency(invoice.totalAmount),
              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: Theme.of(context).primaryColor,
                fontSize: 16,
              ),
            ),
            const SizedBox(height: 4),
            _buildStatusChip(context),
          ],
        ),
        onTap: () => context.goToInvoiceDetail(invoice.id),
      ),
      ),
    );
  }

  Widget _buildStatusChip(BuildContext context) {
    final color = _getStatusColor();
    
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(
        invoice.statusDisplayName,
        style: TextStyle(
          fontSize: 10,
          color: color,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }

  Color _getStatusColor() {
    switch (invoice.status) {
      case 'draft':
        return Colors.grey;
      case 'sent':
        return Colors.blue;
      case 'paid':
        return Colors.green;
      case 'overdue':
        return Colors.red;
      case 'cancelled':
        return Colors.orange;
      default:
        return Colors.grey;
    }
  }

  IconData _getStatusIcon() {
    switch (invoice.status) {
      case 'draft':
        return Icons.edit;
      case 'sent':
        return Icons.send;
      case 'paid':
        return Icons.check_circle;
      case 'overdue':
        return Icons.warning;
      case 'cancelled':
        return Icons.cancel;
      default:
        return Icons.help;
    }
  }
}

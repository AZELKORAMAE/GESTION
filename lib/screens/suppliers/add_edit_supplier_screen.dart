import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:go_router/go_router.dart';

import '../../providers/supplier_provider.dart';
import '../../models/supplier_model.dart';
import '../../main.dart';

class AddEditSupplierScreen extends StatefulWidget {
  final String? supplierId;

  const AddEditSupplierScreen({
    super.key,
    this.supplierId,
  });

  @override
  State<AddEditSupplierScreen> createState() => _AddEditSupplierScreenState();
}

class _AddEditSupplierScreenState extends State<AddEditSupplierScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _contactPersonController = TextEditingController();
  final _phoneController = TextEditingController();
  final _emailController = TextEditingController();
  final _addressController = TextEditingController();
  final _cityController = TextEditingController();
  final _notesController = TextEditingController();

  bool _isActive = true;
  bool _isLoading = false;
  SupplierModel? _existingSupplier;

  @override
  void initState() {
    super.initState();
    if (widget.supplierId != null) {
      _loadSupplier();
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    _contactPersonController.dispose();
    _phoneController.dispose();
    _emailController.dispose();
    _addressController.dispose();
    _cityController.dispose();
    _notesController.dispose();
    super.dispose();
  }

  Future<void> _loadSupplier() async {
    if (widget.supplierId == null) return;

    setState(() => _isLoading = true);

    final supplierProvider = Provider.of<SupplierProvider>(context, listen: false);
    final supplier = await supplierProvider.getSupplierById(widget.supplierId!);

    if (supplier != null && mounted) {
      setState(() {
        _existingSupplier = supplier;
        _nameController.text = supplier.name;
        _contactPersonController.text = supplier.contactPerson ?? '';
        _phoneController.text = supplier.phone ?? '';
        _emailController.text = supplier.email ?? '';
        _addressController.text = supplier.address ?? '';
        _cityController.text = supplier.city ?? '';
        _notesController.text = supplier.notes ?? '';
        _isActive = supplier.isActive;
        _isLoading = false;
      });
    } else {
      setState(() => _isLoading = false);
    }
  }

  Future<void> _saveSupplier() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _isLoading = true);

    final supplierProvider = Provider.of<SupplierProvider>(context, listen: false);

    final supplier = SupplierModel(
      id: _existingSupplier?.id ?? '',
      userId: '',
      name: _nameController.text.trim(),
      contactPerson: _contactPersonController.text.trim().isNotEmpty 
          ? _contactPersonController.text.trim() 
          : null,
      phone: _phoneController.text.trim().isNotEmpty 
          ? _phoneController.text.trim() 
          : null,
      email: _emailController.text.trim().isNotEmpty 
          ? _emailController.text.trim() 
          : null,
      address: _addressController.text.trim().isNotEmpty 
          ? _addressController.text.trim() 
          : null,
      city: _cityController.text.trim().isNotEmpty 
          ? _cityController.text.trim() 
          : null,
      notes: _notesController.text.trim().isNotEmpty 
          ? _notesController.text.trim() 
          : null,
      isActive: _isActive,
      productCount: _existingSupplier?.productCount,
      totalPurchases: _existingSupplier?.totalPurchases ?? 0.0,
      lastOrderDate: _existingSupplier?.lastOrderDate,
      createdAt: _existingSupplier?.createdAt ?? DateTime.now(),
      updatedAt: DateTime.now(),
    );

    bool success;
    if (_existingSupplier != null) {
      success = await supplierProvider.updateSupplier(supplier.copyWith(id: _existingSupplier!.id));
    } else {
      success = await supplierProvider.createSupplier(supplier);
    }

    setState(() => _isLoading = false);

    if (success && mounted) {
      AppUtils.showSnackBar(
        context,
        _existingSupplier != null 
            ? 'Fournisseur modifié avec succès' 
            : 'Fournisseur créé avec succès',
      );
      context.pop();
    } else if (mounted) {
      AppUtils.showSnackBar(
        context,
        supplierProvider.errorMessage ?? 'Erreur lors de la sauvegarde',
        isError: true,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(_existingSupplier != null ? 'Modifier le fournisseur' : 'Ajouter un fournisseur'),
        actions: [
          if (_isLoading)
            const Center(
              child: Padding(
                padding: EdgeInsets.all(16),
                child: SizedBox(
                  width: 20,
                  height: 20,
                  child: CircularProgressIndicator(strokeWidth: 2),
                ),
              ),
            )
          else
            TextButton(
              onPressed: _saveSupplier,
              child: const Text('Sauvegarder'),
            ),
        ],
      ),
      body: _isLoading && _existingSupplier == null
          ? const Center(child: CircularProgressIndicator())
          : SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Informations de base
                    _buildBasicInfoSection(),
                    const SizedBox(height: 24),

                    // Informations de contact
                    _buildContactInfoSection(),
                    const SizedBox(height: 24),

                    // Notes et options
                    _buildNotesSection(),
                    const SizedBox(height: 32),

                    // Boutons d'action
                    _buildActionButtons(),
                  ],
                ),
              ),
            ),
    );
  }

  Widget _buildBasicInfoSection() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Informations de base',
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 16),

            // Nom de l'entreprise
            TextFormField(
              controller: _nameController,
              decoration: const InputDecoration(
                labelText: 'Nom de l\'entreprise *',
                hintText: 'Ex: TechnoMaroc SARL',
                prefixIcon: Icon(Icons.business),
              ),
              validator: (value) {
                if (value == null || value.trim().isEmpty) {
                  return 'Le nom est obligatoire';
                }
                return null;
              },
            ),
            const SizedBox(height: 16),

            // Personne de contact
            TextFormField(
              controller: _contactPersonController,
              decoration: const InputDecoration(
                labelText: 'Personne de contact',
                hintText: 'Ex: Ahmed Ben Ali',
                prefixIcon: Icon(Icons.person),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildContactInfoSection() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Informations de contact',
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 16),

            // Téléphone
            TextFormField(
              controller: _phoneController,
              decoration: const InputDecoration(
                labelText: 'Téléphone',
                hintText: '+212 5 22 33 44 55',
                prefixIcon: Icon(Icons.phone),
              ),
              keyboardType: TextInputType.phone,
            ),
            const SizedBox(height: 16),

            // Email
            TextFormField(
              controller: _emailController,
              decoration: const InputDecoration(
                labelText: 'Email',
                hintText: 'contact@entreprise.ma',
                prefixIcon: Icon(Icons.email),
              ),
              keyboardType: TextInputType.emailAddress,
              validator: (value) {
                if (value != null && value.isNotEmpty) {
                  if (!RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$').hasMatch(value)) {
                    return 'Email invalide';
                  }
                }
                return null;
              },
            ),
            const SizedBox(height: 16),

            // Adresse
            TextFormField(
              controller: _addressController,
              decoration: const InputDecoration(
                labelText: 'Adresse',
                hintText: 'Zone industrielle, rue...',
                prefixIcon: Icon(Icons.location_on),
              ),
              maxLines: 2,
            ),
            const SizedBox(height: 16),

            // Ville
            TextFormField(
              controller: _cityController,
              decoration: const InputDecoration(
                labelText: 'Ville',
                hintText: 'Casablanca, Rabat...',
                prefixIcon: Icon(Icons.location_city),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildNotesSection() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Notes et options',
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 16),

            // Notes
            TextFormField(
              controller: _notesController,
              decoration: const InputDecoration(
                labelText: 'Notes',
                hintText: 'Notes internes sur le fournisseur...',
                prefixIcon: Icon(Icons.note),
              ),
              maxLines: 3,
            ),
            const SizedBox(height: 16),

            // Fournisseur actif
            SwitchListTile(
              title: const Text('Fournisseur actif'),
              subtitle: const Text('Le fournisseur peut recevoir des commandes'),
              value: _isActive,
              onChanged: (value) {
                setState(() {
                  _isActive = value;
                });
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildActionButtons() {
    return Row(
      children: [
        Expanded(
          child: OutlinedButton(
            onPressed: _isLoading ? null : () => context.pop(),
            child: const Text('Annuler'),
          ),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: ElevatedButton(
            onPressed: _isLoading ? null : _saveSupplier,
            child: _isLoading
                ? const SizedBox(
                    width: 20,
                    height: 20,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  )
                : Text(_existingSupplier != null ? 'Modifier' : 'Créer'),
          ),
        ),
      ],
    );
  }
}

import 'dart:io';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:go_router/go_router.dart';

import '../../providers/category_provider.dart';
import '../../models/category_model.dart';
import '../../main.dart';
import '../../widgets/image_picker_widget.dart';

class AddEditCategoryScreen extends StatefulWidget {
  final String? categoryId;

  const AddEditCategoryScreen({
    super.key,
    this.categoryId,
  });

  @override
  State<AddEditCategoryScreen> createState() => _AddEditCategoryScreenState();
}

class _AddEditCategoryScreenState extends State<AddEditCategoryScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _descriptionController = TextEditingController();

  Color _selectedColor = Colors.blue;
  bool _isActive = true;
  bool _isLoading = false;
  CategoryModel? _existingCategory;
  File? _selectedImage;

  // Couleurs prédéfinies
  final List<Color> _predefinedColors = [
    Colors.blue,
    Colors.green,
    Colors.orange,
    Colors.red,
    Colors.purple,
    Colors.teal,
    Colors.pink,
    Colors.indigo,
    Colors.amber,
    Colors.cyan,
    Colors.lime,
    Colors.deepOrange,
    Colors.brown,
    Colors.blueGrey,
    Colors.deepPurple,
    Colors.lightGreen,
  ];

  @override
  void initState() {
    super.initState();
    if (widget.categoryId != null) {
      _loadCategory();
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  Future<void> _loadCategory() async {
    if (widget.categoryId == null) return;

    setState(() => _isLoading = true);

    final categoryProvider =
        Provider.of<CategoryProvider>(context, listen: false);
    final category = await categoryProvider.getCategoryById(widget.categoryId!);

    if (category != null && mounted) {
      setState(() {
        _existingCategory = category;
        _nameController.text = category.name;
        _descriptionController.text = category.description ?? '';
        _selectedColor = category.colorValue;
        _isActive = category.isActive;
        _isLoading = false;
      });
    } else {
      setState(() => _isLoading = false);
    }
  }

  Future<void> _saveCategory() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _isLoading = true);

    final categoryProvider =
        Provider.of<CategoryProvider>(context, listen: false);

    bool success;
    String? imageUrl;

    final category = CategoryModel(
      id: _existingCategory?.id ?? '',
      userId: '',
      name: _nameController.text.trim(),
      description: _descriptionController.text.trim().isNotEmpty
          ? _descriptionController.text.trim()
          : null,
      color: _selectedColor.value.toRadixString(16),
      imageUrl:
          _existingCategory?.imageUrl, // Garder l'ancienne URL pour l'instant
      isActive: _isActive,
      createdAt: _existingCategory?.createdAt ?? DateTime.now(),
      updatedAt: DateTime.now(),
    );

    // Créer ou mettre à jour la catégorie d'abord
    String? categoryId;
    if (_existingCategory != null) {
      categoryId = _existingCategory!.id;
      success = await categoryProvider
          .updateCategory(category.copyWith(id: categoryId));
    } else {
      success = await categoryProvider.createCategory(category);
      // Récupérer l'ID de la catégorie créée
      if (success && categoryProvider.categories.isNotEmpty) {
        categoryId = categoryProvider.categories.last.id;
      }
    }

    // Si la création/mise à jour a réussi ET qu'il y a une nouvelle image
    if (success && _selectedImage != null && categoryId != null) {
      try {
        print('📸 Upload image pour catégorie: $categoryId');

        imageUrl = await categoryProvider.uploadCategoryImage(
            categoryId, _selectedImage!);

        print('📸 Résultat upload: $imageUrl');

        // Mettre à jour la catégorie avec l'URL de l'image
        if (imageUrl != null) {
          final updatedCategory = category.copyWith(
            id: categoryId,
            imageUrl: imageUrl,
          );
          await categoryProvider.updateCategory(updatedCategory);
          print('✅ Catégorie mise à jour avec image: $imageUrl');
        }
      } catch (e) {
        print('❌ Erreur upload image: $e');
        // L'image n'a pas pu être uploadée, mais la catégorie a été créée
        if (mounted) {
          AppUtils.showSnackBar(
            context,
            'Catégorie créée mais erreur lors de l\'upload de l\'image: $e',
            isError: true,
          );
        }
      }
    }

    setState(() => _isLoading = false);

    if (success && mounted) {
      AppUtils.showSnackBar(
        context,
        _existingCategory != null
            ? 'Catégorie modifiée avec succès'
            : 'Catégorie créée avec succès',
      );
      context.pop();
    } else if (mounted) {
      AppUtils.showSnackBar(
        context,
        categoryProvider.errorMessage ?? 'Erreur lors de la sauvegarde',
        isError: true,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(_existingCategory != null
            ? 'Modifier la catégorie'
            : 'Ajouter une catégorie'),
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
              onPressed: _saveCategory,
              child: const Text('Sauvegarder'),
            ),
        ],
      ),
      body: _isLoading && _existingCategory == null
          ? const Center(child: CircularProgressIndicator())
          : SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Aperçu de la catégorie
                    _buildPreviewSection(),
                    const SizedBox(height: 24),

                    // Informations de base
                    _buildBasicInfoSection(),
                    const SizedBox(height: 24),

                    // Sélection de couleur
                    _buildColorSection(),
                    const SizedBox(height: 24),

                    // Options
                    _buildOptionsSection(),
                    const SizedBox(height: 32),

                    // Boutons d'action
                    _buildActionButtons(),
                  ],
                ),
              ),
            ),
    );
  }

  Widget _buildPreviewSection() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Aperçu',
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
            ),
            const SizedBox(height: 16),

            // Aperçu avec image
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    _selectedColor.withOpacity(0.1),
                    _selectedColor.withOpacity(0.05),
                  ],
                ),
                border: Border.all(
                  color: _selectedColor.withOpacity(0.3),
                ),
              ),
              child: Row(
                children: [
                  // Image ou icône
                  _selectedImage != null
                      ? ClipRRect(
                          borderRadius: BorderRadius.circular(8),
                          child: Image.file(
                            _selectedImage!,
                            width: 40,
                            height: 40,
                            fit: BoxFit.cover,
                          ),
                        )
                      : Container(
                          width: 40,
                          height: 40,
                          decoration: BoxDecoration(
                            color: _selectedColor,
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: const Icon(
                            Icons.category,
                            color: Colors.white,
                            size: 20,
                          ),
                        ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          _nameController.text.isNotEmpty
                              ? _nameController.text
                              : 'Nom de la catégorie',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            color: _selectedColor,
                          ),
                        ),
                        if (_descriptionController.text.isNotEmpty)
                          Text(
                            _descriptionController.text,
                            style: TextStyle(
                              color: Colors.grey[600],
                              fontSize: 12,
                            ),
                          ),
                      ],
                    ),
                  ),
                  if (!_isActive)
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 6, vertical: 2),
                      decoration: BoxDecoration(
                        color: Colors.grey[300],
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(
                        'Inactive',
                        style: TextStyle(
                          fontSize: 10,
                          color: Colors.grey[600],
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            // Widget d'upload d'image
            Center(
              child: ImagePickerWidget(
                onImageSelected: (File image) {
                  setState(() {
                    _selectedImage = image;
                  });
                },
                initialImageUrl: _existingCategory?.imageUrl,
                size: 80,
                placeholder: 'Image catégorie',
              ),
            ),
          ],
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

            // Nom de la catégorie
            TextFormField(
              controller: _nameController,
              decoration: const InputDecoration(
                labelText: 'Nom de la catégorie *',
                hintText: 'Ex: Électronique, Vêtements...',
              ),
              onChanged: (_) => setState(() {}), // Pour mettre à jour l'aperçu
              validator: (value) {
                if (value == null || value.trim().isEmpty) {
                  return 'Le nom est obligatoire';
                }
                return null;
              },
            ),
            const SizedBox(height: 16),

            // Description
            TextFormField(
              controller: _descriptionController,
              decoration: const InputDecoration(
                labelText: 'Description',
                hintText: 'Description de la catégorie (optionnel)',
              ),
              maxLines: 3,
              onChanged: (_) => setState(() {}), // Pour mettre à jour l'aperçu
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildColorSection() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Couleur de la catégorie',
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
            ),
            const SizedBox(height: 16),
            Wrap(
              spacing: 12,
              runSpacing: 12,
              children: _predefinedColors.map((color) {
                final isSelected = color.value == _selectedColor.value;
                return GestureDetector(
                  onTap: () {
                    setState(() {
                      _selectedColor = color;
                    });
                  },
                  child: Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                      color: color,
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: isSelected ? Colors.black : Colors.grey[300]!,
                        width: isSelected ? 3 : 1,
                      ),
                    ),
                    child: isSelected
                        ? const Icon(
                            Icons.check,
                            color: Colors.white,
                            size: 20,
                          )
                        : null,
                  ),
                );
              }).toList(),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildOptionsSection() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Options',
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
            ),
            const SizedBox(height: 16),

            // Catégorie active
            SwitchListTile(
              title: const Text('Catégorie active'),
              subtitle: const Text('La catégorie est visible et utilisable'),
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
            onPressed: _isLoading ? null : _saveCategory,
            child: _isLoading
                ? const SizedBox(
                    width: 20,
                    height: 20,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  )
                : Text(_existingCategory != null ? 'Modifier' : 'Créer'),
          ),
        ),
      ],
    );
  }
}

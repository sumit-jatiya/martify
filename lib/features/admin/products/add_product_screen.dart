import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:martify/features/admin/products/product_model.dart';
import 'controller/admin_products_controller.dart';

class AddEditProductScreen extends ConsumerStatefulWidget {
  final AdminProductModel? product;
  const AddEditProductScreen({super.key, this.product});

  @override
  ConsumerState<AddEditProductScreen> createState() =>
      _AddEditProductScreenState();
}

class _AddEditProductScreenState extends ConsumerState<AddEditProductScreen> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController nameController;
  late TextEditingController priceController;
  late TextEditingController stockController;
  late TextEditingController categoryController;
  late TextEditingController descriptionController;
  late TextEditingController imageUrlController;

  @override
  void initState() {
    super.initState();
    nameController = TextEditingController(text: widget.product?.name ?? '');
    priceController =
        TextEditingController(text: widget.product?.price.toString() ?? '');
    stockController =
        TextEditingController(text: widget.product?.stock.toString() ?? '');
    categoryController =
        TextEditingController(text: widget.product?.category ?? '');
    descriptionController =
        TextEditingController(text: widget.product?.description ?? '');
    imageUrlController =
        TextEditingController(text: widget.product?.imageUrl ?? '');
  }

  @override
  Widget build(BuildContext context) {
    final controller = ref.watch(adminProductsControllerProvider);

    return Scaffold(
      appBar: AppBar(
        title: Text(widget.product == null ? 'Add Product' : 'Edit Product'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              TextFormField(
                controller: nameController,
                decoration: const InputDecoration(labelText: 'Product Name'),
                validator: (v) =>
                    v!.isEmpty ? 'Please enter product name' : null,
              ),
              TextFormField(
                controller: priceController,
                decoration: const InputDecoration(labelText: 'Price'),
                keyboardType: TextInputType.number,
              ),
              TextFormField(
                controller: stockController,
                decoration: const InputDecoration(labelText: 'Stock'),
                keyboardType: TextInputType.number,
              ),
              TextFormField(
                controller: categoryController,
                decoration: const InputDecoration(labelText: 'Category'),
              ),
              TextFormField(
                controller: imageUrlController,
                decoration: const InputDecoration(labelText: 'Image URL'),
              ),
              TextFormField(
                controller: descriptionController,
                decoration: const InputDecoration(labelText: 'Description'),
                maxLines: 3,
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: controller.isLoading
                    ? null
                    : () async {
                        if (_formKey.currentState!.validate()) {
                          final product = AdminProductModel(
                            id: widget.product?.id ?? '',
                            name: nameController.text,
                            price: double.parse(priceController.text),
                            stock: int.parse(stockController.text),
                            imageUrl: imageUrlController.text,
                            category: categoryController.text,
                            description: descriptionController.text,
                          );
                          if (widget.product == null) {
                            await ref
                                .read(adminProductsControllerProvider.notifier)
                                .addProduct(product);
                          } else {
                            await ref
                                .read(adminProductsControllerProvider.notifier)
                                .updateProduct(product);
                          }
                          if (context.mounted) Navigator.pop(context);
                        }
                      },
                child: controller.isLoading
                    ? const CircularProgressIndicator()
                    : Text(widget.product == null ? 'Add' : 'Update'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
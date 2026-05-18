import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/item_model.dart';
import '../providers/item_provider.dart';
import '../utils/app_theme.dart';
import '../widgets/item_form.dart';

class EditItemScreen extends StatelessWidget {
  final Item item;
  const EditItemScreen({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.surfaceWhite,
      appBar: AppBar(
        title: const Text('Edit Item'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new_rounded),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Consumer<ItemProvider>(
        builder: (context, provider, _) => ItemForm(
          initialItem: item,
          isLoading: provider.isSubmitting,
          submitLabel: 'Save Changes',
          onSubmit: (updatedItem) async {
            final success = await provider.updateItem(updatedItem);
            if (success && context.mounted) {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Row(
                    children: [
                      Icon(Icons.check_circle_outline,
                          color: Colors.white, size: 20),
                      SizedBox(width: 10),
                      Text('Item updated successfully!'),
                    ],
                  ),
                  backgroundColor: AppTheme.foundTeal,
                ),
              );
            }
            if (!success && context.mounted) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(provider.errorMessage),
                  backgroundColor: AppTheme.lostRed,
                ),
              );
            }
            return success;
          },
        ),
      ),
    );
  }
}

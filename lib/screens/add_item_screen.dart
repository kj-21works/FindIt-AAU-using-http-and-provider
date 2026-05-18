import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/item_provider.dart';
import '../utils/app_theme.dart';
import '../widgets/item_form.dart';

class AddItemScreen extends StatelessWidget {
  const AddItemScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.surfaceWhite,
      appBar: AppBar(
        title: const Text('Report an Item'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new_rounded),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Consumer<ItemProvider>(
        builder: (context, provider, _) => ItemForm(
          isLoading: provider.isSubmitting,
          submitLabel: 'Submit Report',
          onSubmit: (item) async {
            final success = await provider.addItem(item);
            if (success && context.mounted) {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Row(
                    children: [
                      Icon(Icons.check_circle_outline,
                          color: Colors.white, size: 20),
                      SizedBox(width: 10),
                      Text('Item reported successfully!'),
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

import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../models/item_model.dart';
import '../utils/app_theme.dart';
import '../widgets/form_field_widget.dart';
import '../widgets/custom_button.dart';

const List<String> _kCategories = [
  'Electronics',
  'ID Cards',
  'Bags',
  'Books',
  'Clothing',
  'Accessories',
  'Other',
];

class ItemForm extends StatefulWidget {
  final Item? initialItem;
  final bool isLoading;
  final Future<bool> Function(Item) onSubmit;
  final String submitLabel;

  const ItemForm({
    super.key,
    this.initialItem,
    required this.isLoading,
    required this.onSubmit,
    required this.submitLabel,
  });

  @override
  State<ItemForm> createState() => _ItemFormState();
}

class _ItemFormState extends State<ItemForm> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _title;
  late final TextEditingController _description;
  late final TextEditingController _imageUrl;
  late final TextEditingController _location;
  late final TextEditingController _contactInfo;
  late String _category;
  late String _status;

  @override
  void initState() {
    super.initState();
    final item = widget.initialItem;
    _title = TextEditingController(text: item?.title ?? '');
    _description = TextEditingController(text: item?.description ?? '');
    _imageUrl = TextEditingController(text: item?.imageUrl ?? '');
    _location = TextEditingController(text: item?.location ?? '');
    _contactInfo = TextEditingController(text: item?.contactInfo ?? '');
    _category = item?.category ?? _kCategories.first;
    _status = item?.status ?? 'Lost';
  }

  @override
  void dispose() {
    _title.dispose();
    _description.dispose();
    _imageUrl.dispose();
    _location.dispose();
    _contactInfo.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;

    final item = Item(
      id: widget.initialItem?.id,
      title: _title.text.trim(),
      description: _description.text.trim(),
      category: _category,
      imageUrl: _imageUrl.text.trim(),
      location: _location.text.trim(),
      contactInfo: _contactInfo.text.trim(),
      status: _status,
      date: widget.initialItem?.date ??
          DateFormat('yyyy-MM-dd').format(DateTime.now()),
    );

    final success = await widget.onSubmit(item);
    if (success && mounted) Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      key: _formKey,
      child: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          _sectionLabel('Item Details'),
          FormFieldWidget(
            label: 'Title *',
            hint: 'e.g. Black Backpack, Student ID Card',
            controller: _title,
            prefixIcon: Icons.title_rounded,
            validator: (v) =>
                (v == null || v.trim().isEmpty) ? 'Title is required' : null,
          ),
          FormFieldWidget(
            label: 'Description *',
            hint: 'Describe the item in detail (color, brand, condition…)',
            controller: _description,
            maxLines: 3,
            validator: (v) => (v == null || v.trim().isEmpty)
                ? 'Description is required'
                : null,
          ),
          _buildCategoryDropdown(),
          const SizedBox(height: 16),
          _buildStatusToggle(),
          const SizedBox(height: 20),
          _sectionLabel('Location & Contact'),
          FormFieldWidget(
            label: 'Location *',
            hint: 'e.g. Main Library, Gate 3, Cafeteria',
            controller: _location,
            prefixIcon: Icons.location_on_outlined,
            validator: (v) =>
                (v == null || v.trim().isEmpty) ? 'Location is required' : null,
          ),
          FormFieldWidget(
            label: 'Contact Info *',
            hint: 'Phone number or email',
            controller: _contactInfo,
            prefixIcon: Icons.phone_outlined,
            keyboardType: TextInputType.phone,
            validator: (v) => (v == null || v.trim().isEmpty)
                ? 'Contact info is required'
                : null,
          ),
          _sectionLabel('Image'),
          FormFieldWidget(
            label: 'Image URL',
            hint: 'https://…  (optional)',
            controller: _imageUrl,
            prefixIcon: Icons.image_outlined,
            keyboardType: TextInputType.url,
          ),
          const SizedBox(height: 8),
          CustomButton(
            label: widget.submitLabel,
            onPressed: _submit,
            isLoading: widget.isLoading,
            icon: Icons.check_circle_outline_rounded,
          ),
          const SizedBox(height: 20),
        ],
      ),
    );
  }

  Widget _sectionLabel(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14, top: 4),
      child: Row(
        children: [
          Container(
            width: 4,
            height: 18,
            decoration: BoxDecoration(
              color: AppTheme.primaryGreen,
              borderRadius: BorderRadius.circular(4),
            ),
          ),
          const SizedBox(width: 8),
          Text(
            text,
            style: const TextStyle(
              fontWeight: FontWeight.w700,
              fontSize: 16,
              color: AppTheme.primaryGreen,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCategoryDropdown() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('Category *',
            style: TextStyle(fontWeight: FontWeight.w600, fontSize: 14)),
        const SizedBox(height: 6),
        DropdownButtonFormField<String>(
          initialValue: _category,
          items: _kCategories
              .map((c) => DropdownMenuItem(value: c, child: Text(c)))
              .toList(),
          onChanged: (v) => setState(() => _category = v!),
          decoration: const InputDecoration(
            prefixIcon: Icon(Icons.category_outlined),
          ),
        ),
        const SizedBox(height: 16),
      ],
    );
  }

  Widget _buildStatusToggle() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('Status *',
            style: TextStyle(fontWeight: FontWeight.w600, fontSize: 14)),
        const SizedBox(height: 8),
        Row(
          children: ['Lost', 'Found'].map((s) {
            final selected = _status == s;
            final color = s == 'Lost' ? AppTheme.lostRed : AppTheme.foundTeal;
            return Expanded(
              child: Padding(
                padding: const EdgeInsets.only(right: 8),
                child: GestureDetector(
                  onTap: () => setState(() => _status = s),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 200),
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    decoration: BoxDecoration(
                      color: selected ? color : Colors.grey[100],
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                          color: selected ? color : Colors.grey[300]!),
                    ),
                    child: Center(
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            s == 'Lost'
                                ? Icons.help_outline_rounded
                                : Icons.check_circle_outline_rounded,
                            color: selected ? Colors.white : color,
                            size: 18,
                          ),
                          const SizedBox(width: 6),
                          Text(
                            s,
                            style: TextStyle(
                              color: selected ? Colors.white : color,
                              fontWeight: FontWeight.w700,
                              fontSize: 15,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            );
          }).toList(),
        ),
      ],
    );
  }
}

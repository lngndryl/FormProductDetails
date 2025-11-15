import 'package:flutter/material.dart';

/// Radio button group for selecting product category
class CategoryRadioGroup extends StatelessWidget {
  final String selectedCategory;
  final Function(String) onChanged;

  const CategoryRadioGroup({
    Key? key,
    required this.selectedCategory,
    required this.onChanged,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Category',
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
        ),
        RadioListTile<String>(
          title: const Text('Electronics'),
          value: 'Electronics',
          groupValue: selectedCategory,
          onChanged: (value) => onChanged(value!),
        ),
        RadioListTile<String>(
          title: const Text('Furniture'),
          value: 'Furniture',
          groupValue: selectedCategory,
          onChanged: (value) => onChanged(value!),
        ),
        RadioListTile<String>(
          title: const Text('Clothing'),
          value: 'Clothing',
          groupValue: selectedCategory,
          onChanged: (value) => onChanged(value!),
        ),
      ],
    );
  }
}
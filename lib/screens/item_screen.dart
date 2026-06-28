import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:uuid/uuid.dart';

import '../models/pantry_item.dart';
import '../providers/pantry_provider.dart';

class AddItemScreen extends StatefulWidget {
  final String? scannedBarcode;

  const AddItemScreen({super.key, this.scannedBarcode});

  @override
  State<AddItemScreen> createState() => _AddItemScreenState();
}

class _AddItemScreenState extends State<AddItemScreen> {
  final _formKey = GlobalKey<FormState>();

  final _nameController = TextEditingController();
  final _quantityController = TextEditingController();
  final _notesController = TextEditingController();

  DateTime? _selectedDate;

  String? _barcode;

  final List<String> _categories = [
    "Dairy",
    "Produce",
    "Meat",
    "Frozen",
    "Snacks",
    "Drinks",
    "Other",
  ];

  String? _selectedCategory;

  @override
  void initState() {
    super.initState();
    _barcode = widget.scannedBarcode;
  }

  void _pickDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime.now(),
      lastDate: DateTime(2100),
    );

    if (picked != null) {
      setState(() {
        _selectedDate = picked;
      });
    }
  }

  void _saveItem() {
    if (!_formKey.currentState!.validate()) return;

    if (_selectedDate == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Please select expiration date")),
      );
      return;
    }

    final item = PantryItem(
      id: const Uuid().v4(),
      barcode: _barcode ?? "", // ✅ ML barcode stored here
      name: _nameController.text,
      category: _selectedCategory ?? "Other",
      quantity: int.parse(_quantityController.text),
      expirationDate: _selectedDate!,
      notes: _notesController.text,
      dateAdded: DateTime.now(),
    );

    Provider.of<PantryProvider>(context, listen: false).addItem(item);

    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Add Pantry Item")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              // NAME
              TextFormField(
                controller: _nameController,
                decoration: const InputDecoration(labelText: "Item Name"),
                validator: (value) =>
                    value == null || value.isEmpty ? "Required" : null,
              ),

              const SizedBox(height: 10),

              // CATEGORY DROPDOWN
              DropdownButtonFormField<String>(
                value: _selectedCategory,
                items: _categories
                    .map(
                      (cat) => DropdownMenuItem(value: cat, child: Text(cat)),
                    )
                    .toList(),
                onChanged: (value) {
                  setState(() {
                    _selectedCategory = value;
                  });
                },
                decoration: const InputDecoration(labelText: "Category"),
              ),

              const SizedBox(height: 10),

              // QUANTITY
              TextFormField(
                controller: _quantityController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(labelText: "Quantity"),
                validator: (value) {
                  if (value == null || value.isEmpty) return "Required";
                  if (int.tryParse(value) == null) return "Must be a number";
                  return null;
                },
              ),

              const SizedBox(height: 10),

              // EXPIRATION DATE
              ListTile(
                contentPadding: EdgeInsets.zero,
                title: Text(
                  _selectedDate == null
                      ? "Select Expiration Date"
                      : "Expires: ${_selectedDate!.toLocal()}".split(' ')[0],
                ),
                trailing: const Icon(Icons.calendar_today),
                onTap: _pickDate,
              ),

              const SizedBox(height: 10),

              // NOTES
              TextFormField(
                controller: _notesController,
                decoration: const InputDecoration(labelText: "Notes"),
                maxLines: 3,
              ),

              const SizedBox(height: 20),

              // SAVE BUTTON
              ElevatedButton(
                onPressed: _saveItem,
                child: const Text("Save Item"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

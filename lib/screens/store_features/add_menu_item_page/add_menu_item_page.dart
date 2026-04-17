import 'package:flutter/material.dart';
import 'package:loomaze/screens/auth/inputBoxDecoration/app_input_decoration.dart';
import 'package:loomaze/provider/breadcrumb_provider.dart';

import '../../../provider/navigation_provider.dart';


class AddMenuItemPage extends StatefulWidget {
  final MenuItem? existingItem;
  final void Function(String label, String link) onSave;

  const AddMenuItemPage({
    super.key,
    this.existingItem,
    required this.onSave,
  });

  @override
  State<AddMenuItemPage> createState() => _AddMenuItemPageState();
}

class _AddMenuItemPageState extends State<AddMenuItemPage> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _labelController;
  late final TextEditingController _linkController;

  @override
  void initState() {
    super.initState();
    _labelController =
        TextEditingController(text: widget.existingItem?.label ?? "");
    _linkController =
        TextEditingController(text: widget.existingItem?.link ?? "");
  }

  @override
  void dispose() {
    _labelController.dispose();
    _linkController.dispose();
    super.dispose();
  }

  void _submit() {
    if (_formKey.currentState!.validate()) {
      widget.onSave(
        _labelController.text.trim(),
        _linkController.text.trim(),
      );
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    final isEditing = widget.existingItem != null;

    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FA),
      appBar: AppBar(
        backgroundColor: Colors.deepOrange,
        iconTheme: const IconThemeData(color: Colors.white),
        title: Text(
          isEditing ? 'Edit Menu Item' : 'Add Menu Item',
          style: const TextStyle(color: Colors.white),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 24),

              // Card
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(color: Colors.grey.shade200),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.04),
                      blurRadius: 6,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      "Add Menu Item",
                      style: TextStyle(
                          fontSize: 18, fontWeight: FontWeight.w600),
                    ),
                    const SizedBox(height: 20),

                    // Label
                    const Text("Label",
                        style: TextStyle(
                            fontSize: 14, color: Colors.black54)),
                    const SizedBox(height: 8),
                    TextFormField(
                      controller: _labelController,
                      textCapitalization: TextCapitalization.words,
                      decoration:
                      AppInputDecoration.standard("e.g. About Us"),
                      validator: (v) =>
                      v == null || v.trim().isEmpty
                          ? "Label is required"
                          : null,
                    ),

                    const SizedBox(height: 20),

                    // Link
                    const Text("Link",
                        style: TextStyle(
                            fontSize: 14, color: Colors.black54)),
                    const SizedBox(height: 8),
                    TextFormField(
                      controller: _linkController,
                      keyboardType: TextInputType.url,
                      decoration:
                      AppInputDecoration.standard("e.g. Paste url or link"),
                      validator: (v) =>
                      v == null || v.trim().isEmpty
                          ? "Link is required"
                          : null,
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 24),

              // Submit button
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: _submit,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFFF2703D),
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8)),
                  ),
                  child: Text(
                    isEditing ? "Update Item" : "Add Item",
                    style: const TextStyle(
                        color: Colors.white, fontSize: 16),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
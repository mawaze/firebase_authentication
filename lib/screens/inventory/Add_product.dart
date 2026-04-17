import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:image_picker/image_picker.dart';

import '../../model/product_model.dart';

// ─────────────────────────── Constants ────────────────────────────────────────
const _accent = Color(0xFFE8654A);
const _bg = Color(0xFFF3F4F6);
const _labelStyle = TextStyle(fontSize: 11, fontWeight: FontWeight.w700, color: Color(0xFF1F2937));
const _hintStyle = TextStyle(fontSize: 11, color: Color(0xFFADB5BD));
const _inputBorder = OutlineInputBorder(
  borderRadius: BorderRadius.all(Radius.circular(6)),
  borderSide: BorderSide(color: Color(0xFFE5E7EB)),
);
const _focusedBorder = OutlineInputBorder(
  borderRadius: BorderRadius.all(Radius.circular(6)),
  borderSide: BorderSide(color: _accent, width: 1.5),
);
const _inputDecoration = InputDecoration(
  border: _inputBorder,
  enabledBorder: _inputBorder,
  focusedBorder: _focusedBorder,
  isDense: true,
  contentPadding: EdgeInsets.symmetric(horizontal: 10, vertical: 8),
);

// ─────────────────────────── Main Page ────────────────────────────────────────
class AddProductPage extends StatefulWidget {
  const AddProductPage({super.key});
  @override
  State<AddProductPage> createState() => _AddProductPageState();
}

class _AddProductPageState extends State<AddProductPage> {
  final _titleCtrl        = TextEditingController();
  final _skuCtrl          = TextEditingController();
  final _tagsCtrl         = TextEditingController();
  final _priceCtrl        = TextEditingController();
  final _comparePriceCtrl = TextEditingController(text: '1000');
  final _stockCtrl        = TextEditingController(text: '50');
  final _weightCtrl       = TextEditingController(text: '0');
  final _searchCtrl       = TextEditingController();
  final _optionNameCtrl   = TextEditingController();
  final _optionValuesCtrl = TextEditingController();

  String? _category;
  String? _sizeChart;
  String  _weightUnit = 'Kilogram (kg)';
  bool    _cod         = true;
  bool    _online      = true;
  bool    _taxable     = false;
  bool    _featured    = true;
  bool    _showVariant = false;

  // Stores the actual picked image file
  File?   _pickedImage;

  final List<String> _tags = [];

  final _categories  = ['Select a category'];
  final _sizeCharts  = ['Select a Size'];

 // final _sizeCharts  = ['XS-XL', 'S-XXL', 'EU Sizes', 'US Sizes'];
  final _weightUnits = [ 'Gram (g)','Kilogram (kg)', 'Pound (lb)'];

  // ── Image Picker ───────────────────────────────────────────────────────────
  final _picker = ImagePicker();

  // Opens a bottom sheet with Camera / Gallery / Remove options
  void _showImageSourceSheet() {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (ctx) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 12),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Handle bar
              Container(
                width: 40, height: 4,
                margin: const EdgeInsets.only(bottom: 16),
                decoration: BoxDecoration(
                  color: const Color(0xFFD1D5DB),
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              const Text(
                'Select Image Source',
                style: TextStyle(fontSize: 13, fontWeight: FontWeight.w700, color: Color(0xFF111827)),
              ),
              const SizedBox(height: 8),

              // Camera
              ListTile(
                leading: Container(
                  width: 40, height: 40,
                  decoration: BoxDecoration(
                    color: _accent.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: const Icon(Icons.camera_alt_outlined, color: _accent, size: 20),
                ),
                title: const Text('Camera', style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600)),
                subtitle: const Text('Take a new photo', style: TextStyle(fontSize: 11, color: Color(0xFF9CA3AF))),
                onTap: () async {
                  Navigator.pop(ctx);
                  await _pickImage(ImageSource.camera);
                },
              ),

              // Gallery
              ListTile(
                leading: Container(
                  width: 40, height: 40,
                  decoration: BoxDecoration(
                    color: const Color(0xFF6366F1).withOpacity(0.1),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: const Icon(Icons.photo_library_outlined, color: Color(0xFF6366F1), size: 20),
                ),
                title: const Text('Gallery', style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600)),
                subtitle: const Text('Choose from your photos', style: TextStyle(fontSize: 11, color: Color(0xFF9CA3AF))),
                onTap: () async {
                  Navigator.pop(ctx);
                  await _pickImage(ImageSource.gallery);
                },
              ),

              // Remove (only shown when image already selected)
              if (_pickedImage != null) ...[
                const Divider(height: 1, indent: 16, endIndent: 16),
                ListTile(
                  leading: Container(
                    width: 40, height: 40,
                    decoration: BoxDecoration(
                      color: const Color(0xFFEF4444).withOpacity(0.1),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: const Icon(Icons.delete_outline, color: Color(0xFFEF4444), size: 20),
                  ),
                  title: const Text('Remove Image',
                      style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: Color(0xFFEF4444))),
                  onTap: () {
                    Navigator.pop(ctx);
                    setState(() => _pickedImage = null);
                  },
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }

  // Calls image_picker and updates state
  Future<void> _pickImage(ImageSource source) async {
    try {
      final picked = await _picker.pickImage(
        source: source,
        imageQuality: 85,
        maxWidth: 1080,
      );
      if (picked != null) {
        setState(() => _pickedImage = File(picked.path));
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Could not pick image: $e'),
            backgroundColor: const Color(0xFFEF4444),
          ),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _bg,
      appBar: _buildAppBar(),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            //add breadcrumbs here

            const SizedBox(height: 8),
            _mandatoryNote(),
            const SizedBox(height: 10),

            // ── Title & Description ──────────────────────────────────────────
            SingleChildScrollView(
              child: _card(children: [
                _label('Title *'),
                const SizedBox(height: 4),
                _textField(_titleCtrl, 'Enter title of product'),
                const SizedBox(height: 10),
                _label('Description'),
                const SizedBox(height: 4),
                const RichDescriptionEditor(),
              ]),
            ),
            const SizedBox(height: 10),

            // ── Main Image + SKU/Tags ────────────────────────────────────────
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  flex: 2,
                  child: _card(children: [
                    _label('Main Image *'),
                    const SizedBox(height: 6),
                    GestureDetector(
                      onTap: _showImageSourceSheet,   // <── opens bottom sheet
                      child: Container(
                        width: double.infinity,
                        height: 130, // ← CHANGE IMAGE BOX HEIGHT HERE
                        decoration: BoxDecoration(
                          border: Border.all(
                            color: _pickedImage != null ? _accent : const Color(0xFFD1D5DB),
                            width: 1.2,
                          ),
                          borderRadius: BorderRadius.circular(8),
                          color: const Color(0xFFF9FAFB),
                        ),
                        child: _pickedImage != null
                        // Shows actual picked image
                            ? ClipRRect(
                          borderRadius: BorderRadius.circular(7),
                          child: Stack(
                            fit: StackFit.expand,
                            children: [
                              Image.file(_pickedImage!, fit: BoxFit.cover),
                              Positioned(
                                bottom: 0, left: 0, right: 0,
                                child: Container(
                                  padding: const EdgeInsets.symmetric(vertical: 4),
                                  color: Colors.black.withOpacity(0.45),
                                  child: const Text(
                                    'Tap to change',
                                    textAlign: TextAlign.center,
                                    style: TextStyle(fontSize: 9, color: Colors.white),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        )
                        // Empty placeholder
                            : Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(Icons.add_photo_alternate_outlined, size: 32, color: Colors.grey[400]),
                            const SizedBox(height: 6),
                            Text('Tap to select image',
                                style: TextStyle(fontSize: 10, fontWeight: FontWeight.w600, color: Colors.grey[500])),
                            const SizedBox(height: 2),
                            Text('PNG, JPEG or WEBP',
                                style: TextStyle(fontSize: 9, color: Colors.grey[400])),
                          ],
                        ),
                      ),
                    ),
                  ]),
                ),
                const SizedBox(width: 10),
                Expanded(
                  flex: 3,
                  child: _card(children: [
                    _label('SKU'),
                    const SizedBox(height: 4),
                    _textField(_skuCtrl, 'Enter SKU'),
                    const SizedBox(height: 10),
                    _label('Tags'),
                    const SizedBox(height: 4),
                    if (_tags.isNotEmpty) ...[
                      Wrap(
                        spacing: 4, runSpacing: 4,
                        children: _tags.map((t) => GestureDetector(
                          onTap: () => setState(() => _tags.remove(t)),
                          child: Container(
                            padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 3),
                            decoration: BoxDecoration(
                              color: const Color(0xFFE5E7EB),
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Row(mainAxisSize: MainAxisSize.min, children: [
                              Text(t, style: const TextStyle(fontSize: 10)),
                              const SizedBox(width: 3),
                              const Icon(Icons.close, size: 10),
                            ]),
                          ),
                        )).toList(),
                      ),
                      const SizedBox(height: 4),
                    ],
                    TextField(
                      controller: _tagsCtrl,
                      style: const TextStyle(fontSize: 11),
                      decoration: _inputDecoration.copyWith(
                          hintText: 'Type & press Enter to add tags', hintStyle: _hintStyle),
                      onSubmitted: (v) {
                        if (v.trim().isNotEmpty) {
                          setState(() { _tags.add(v.trim()); _tagsCtrl.clear(); });
                        }
                      },
                    ),
                  ]),
                ),
              ],
            ),
            const SizedBox(height: 10),

            // ── Category ────────────────────────────────────────────────────
            _card(children: [
              _label('Category'),
              const SizedBox(height: 4),
              _dropdown(value: _category, hint: 'Select Category', items: _categories,
                  onChanged: (v) => setState(() => _category = v)),
            ]),
            const SizedBox(height: 10),

            // ── Pricing ─────────────────────────────────────────────────────
            _card(children: [
              Row(children: [
                Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  _label('Price *'), const SizedBox(height: 4),
                  _textField(_priceCtrl, 'Original price', type: TextInputType.number),
                ])),
                const SizedBox(width: 8),
                Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  _label('Compare At Price'), const SizedBox(height: 4),
                  _textField(_comparePriceCtrl, '1000', type: TextInputType.number),
                ])),
                const SizedBox(width: 8),
                Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  _label('Stock (Qty)'), const SizedBox(height: 4),
                  _textField(_stockCtrl, '50', type: TextInputType.number),
                ])),
              ]),
              const SizedBox(height: 10),
              _label('Size Chart'), const SizedBox(height: 4),
              _dropdown(value: _sizeChart, hint: 'Select Size Chart', items: _sizeCharts,
                  onChanged: (v) => setState(() => _sizeChart = v)),
            ]),
            const SizedBox(height: 10),

            // ── Variants ────────────────────────────────────────────────────
            _card(children: [
              _label('Variants'),
              const SizedBox(height: 6),
              if (!_showVariant)
                GestureDetector(
                  onTap: () => setState(() => _showVariant = true),
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                    decoration: BoxDecoration(
                      color: const Color(0xFFFEF9C3), borderRadius: BorderRadius.circular(6),
                      border: Border.all(color: const Color(0xFFFDE68A)),
                    ),
                    child: const Text('Add options like size or color',
                        style: TextStyle(fontSize: 11, color: Color(0xFF92400E))),
                  ),
                )
              else ...[
                _label('Option name'), const SizedBox(height: 4),
                _textField(_optionNameCtrl, 'Size'),
                const SizedBox(height: 8),
                _label('Option values'), const SizedBox(height: 4),
                _textField(_optionValuesCtrl, 'Small, Medium, Large'),
                const SizedBox(height: 4),
                const Text("Press 'Enter' to add option value",
                    style: TextStyle(fontSize: 10, color: Color(0xFF9CA3AF))),
                const SizedBox(height: 8),
                Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                  OutlinedButton(
                    onPressed: () => setState(() => _showVariant = false),
                    style: OutlinedButton.styleFrom(
                      side: const BorderSide(color: Color(0xFFEF4444)),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6)),
                      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
                      minimumSize: Size.zero, tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                    ),
                    child: const Text('Delete', style: TextStyle(color: Color(0xFFEF4444), fontSize: 11)),
                  ),
                  ElevatedButton(
                    onPressed: () {},
                    style: ElevatedButton.styleFrom(
                      backgroundColor: _accent, foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6)),
                      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
                      minimumSize: Size.zero, tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                    ),
                    child: const Text('Done', style: TextStyle(fontSize: 11)),
                  ),
                ]),
                const SizedBox(height: 8),
                GestureDetector(
                  onTap: () {},
                  child: Row(children: [
                    Icon(Icons.add_circle_outline, size: 14, color: Colors.grey[600]),
                    const SizedBox(width: 6),
                    Text('Add options like size or color',
                        style: TextStyle(fontSize: 11, color: Colors.grey[600])),
                  ]),
                ),
              ],
            ]),
            const SizedBox(height: 10),

            // ── Weight ──────────────────────────────────────────────────────
            _card(children: [
              Row(children: [
                Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  _label('Weight Unit'), const SizedBox(height: 4),
                  _dropdown(value: _weightUnit, hint: 'Unit', items: _weightUnits,
                      onChanged: (v) => setState(() => _weightUnit = v ?? _weightUnit)),
                ])),
                const SizedBox(width: 8),
                Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  _label('Weight'), const SizedBox(height: 4),
                  _textField(_weightCtrl, '0', type: TextInputType.number),
                ])),
              ]),
              const SizedBox(height: 10),
              _label('Products That Go Together'), const SizedBox(height: 4),
              _textField(_searchCtrl, 'Search by title, product ID or sku...'),
            ]),
            const SizedBox(height: 10),

            // ── Payment / Tax / Featured ─────────────────────────────────────
            _card(children: [
              _label('Payment Methods *'), const SizedBox(height: 4),
              _toggleRow('Cash On Delivery', _cod, (v) => setState(() => _cod = v)),
              _toggleRow('Online Payment', _online, (v) => setState(() => _online = v)),
              const Divider(height: 14, color: Color(0xFFE5E7EB)),
              _label('Tax Information'), const SizedBox(height: 2),
              _toggleRow('Taxable', _taxable, (v) => setState(() => _taxable = v)),
              const Divider(height: 14, color: Color(0xFFE5E7EB)),
              _label('Featured Product'), const SizedBox(height: 2),
              _toggleRow('Add To Featured Products', _featured, (v) => setState(() => _featured = v)),
            ]),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  // ── AppBar ─────────────────────────────────────────────────────────────────
  PreferredSizeWidget _buildAppBar() {
    return AppBar(
      backgroundColor: Colors.white,
      elevation: 1,
      shadowColor: const Color(0xFFE5E7EB),
      titleSpacing: 16,
      title: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        const Text('Add Product',
            style: TextStyle(fontSize: 15, fontWeight: FontWeight.w800, color: Color(0xFF111827))),
        Text('Add a new product in your inventory.',
            style: TextStyle(fontSize: 10, color: Colors.grey[500])),
      ]),
      actions: [
        TextButton(
        onPressed: () {
      if (_titleCtrl.text.trim().isEmpty || _priceCtrl.text.trim().isEmpty) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Please fill required fields'),
          ),
        );
        return;
      }

      final product = ProductModel(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        name: _titleCtrl.text.trim(),
        imageUrl: _pickedImage?.path ?? '',
        price: double.tryParse(_priceCtrl.text.trim()) ?? 0,
        category: _category ?? '-',
        sold: 0,
        stockStatus: (int.tryParse(_stockCtrl.text.trim()) ?? 0) > 0
            ? 'In Stock'
            : 'Out Of Stock',
        isActive: true,
        isOnSale: _comparePriceCtrl.text.trim().isNotEmpty,
      );

      Navigator.pop(context, product);
    },
          child: const Text('Cancel', style: TextStyle(color: Color(0xFF374151), fontSize: 12)),
        ),
        Padding(
          padding: const EdgeInsets.only(right: 12, left: 4),
          child: ElevatedButton(
            onPressed: () {},
            style: ElevatedButton.styleFrom(
              backgroundColor: _accent, foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(7)),
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              minimumSize: Size.zero, tapTargetSize: MaterialTapTargetSize.shrinkWrap,
            ),
            child: const Text('Save', style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600)),
          ),
        ),
      ],
    );
  }

  // ── Helpers ────────────────────────────────────────────────────────────────

  Widget _bc(String t, bool active) => Text(t,
      style: TextStyle(
        fontSize: 11,
        fontWeight: active ? FontWeight.w700 : FontWeight.w400,
        color: active ? const Color(0xFF111827) : Colors.grey[500],
      ));

  Widget _bcSep() => Padding(
      padding: const EdgeInsets.symmetric(horizontal: 3),
      child: Text('/', style: TextStyle(color: Colors.grey[400], fontSize: 11)));

  Widget _mandatoryNote() => Container(
    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
    decoration: BoxDecoration(
      color: const Color(0xFFFEF9C3),
      borderRadius: BorderRadius.circular(6),
      border: Border.all(color: const Color(0xFFFDE68A)),
    ),
    child: const Row(children: [
      Icon(Icons.info_outline, size: 12, color: Color(0xFF92400E)),
      SizedBox(width: 6),
      Text('All fields with * are mandatory',
          style: TextStyle(fontSize: 11, color: Color(0xFF92400E))),
    ]),
  );

  Widget _toggleRow(String label, bool value, ValueChanged<bool> onChanged) => Row(
    mainAxisAlignment: MainAxisAlignment.spaceBetween,
    children: [
      Text(label, style: const TextStyle(fontSize: 12, color: Color(0xFF374151))),
      Transform.scale(
        scale: 0.75,
        child: Switch(
          value: value, onChanged: onChanged,
          activeTrackColor: const Color(0xFF22C55E), activeColor: Colors.white,
          inactiveThumbColor: Colors.white, inactiveTrackColor: const Color(0xFFD1D5DB),
          materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
        ),
      ),
    ],
  );


  Widget _card({required List<Widget> children, double padding = 16}) => Container(
    width: double.infinity,
    padding: EdgeInsets.all(padding),
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(10),
      boxShadow: [
        BoxShadow(color: Colors.black.withOpacity(0.04), blurRadius: 6, offset: const Offset(0, 2)),
      ],
    ),
    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: children),
  );

  Widget _label(String text) => Text(text, style: _labelStyle);

  Widget _textField(TextEditingController ctrl, String hint,
      {TextInputType type = TextInputType.text}) =>
      TextField(
        controller: ctrl, keyboardType: type,
        style: const TextStyle(fontSize: 11, color: Color(0xFF111827)),
        decoration: _inputDecoration.copyWith(hintText: hint, hintStyle: _hintStyle),
      );

  Widget _dropdown({
    required String? value,
    required String hint,
    required List<String> items,
    required ValueChanged<String?> onChanged,
  }) =>
      DropdownButtonFormField<String>(
        value: value, isDense: true,
        hint: Text(hint, style: _hintStyle),
        items: items
            .map((e) => DropdownMenuItem(value: e, child: Text(e, style: const TextStyle(fontSize: 11))))
            .toList(),
        onChanged: onChanged,
        decoration: _inputDecoration,
        icon: const Icon(Icons.keyboard_arrow_down, size: 16),
        style: const TextStyle(fontSize: 11, color: Color(0xFF111827)),
      );
}

// ─────────────────────── Rich Description Editor ──────────────────────────────
class RichDescriptionEditor extends StatefulWidget {
  const RichDescriptionEditor({super.key});
  @override
  State<RichDescriptionEditor> createState() => _RichDescriptionEditorState();
}

class _RichDescriptionEditorState extends State<RichDescriptionEditor> {
  final _controller = TextEditingController();
  final _focusNode  = FocusNode();

  bool   _bold      = false;
  bool   _italic    = false;
  bool   _underline = false;
  String _heading   = 'Normal';
  bool   _copyDone  = false;

  double get _fontSize {
    switch (_heading) {
      case 'Heading':   return 20;
      case 'Heading 2': return 16;
      case 'Heading 3': return 13;
      default:          return 11;
    }
  }

  FontWeight      get _fontWeight => _bold      ? FontWeight.w700          : FontWeight.w400;
  FontStyle       get _fontStyle  => _italic    ? FontStyle.italic          : FontStyle.normal;
  TextDecoration  get _decoration => _underline ? TextDecoration.underline  : TextDecoration.none;

  void _applyFormatToSelection(String prefix, String suffix) {
    final sel = _controller.selection;
    if (!sel.isValid || sel.isCollapsed) return;
    final text     = _controller.text;
    final selected = text.substring(sel.start, sel.end);
    final newText  = text.replaceRange(sel.start, sel.end, '$prefix$selected$suffix');
    _controller.value = TextEditingValue(
      text: newText,
      selection: TextSelection.collapsed(
          offset: sel.start + prefix.length + selected.length + suffix.length),
    );
  }

  void _onBoldToggle() {
    if (_controller.selection.isValid && !_controller.selection.isCollapsed) {
      _applyFormatToSelection('**', '**');
    } else {
      setState(() => _bold = !_bold);
    }
  }

  void _onItalicToggle() {
    if (_controller.selection.isValid && !_controller.selection.isCollapsed) {
      _applyFormatToSelection('_', '_');
    } else {
      setState(() => _italic = !_italic);
    }
  }

  void _onUnderlineToggle() {
    if (_controller.selection.isValid && !_controller.selection.isCollapsed) {
      _applyFormatToSelection('<u>', '</u>');
    } else {
      setState(() => _underline = !_underline);
    }
  }

  void _onNumberedList() {
    final lines   = _controller.text.split('\n');
    final numbered = lines.asMap().entries
        .map((e) => '${e.key + 1}. ${e.value.replaceAll(RegExp(r'^\d+\.\s*|^•\s*'), '')}')
        .join('\n');
    _controller.value = TextEditingValue(
        text: numbered, selection: TextSelection.collapsed(offset: numbered.length));
  }

  void _onBulletList() {
    final lines   = _controller.text.split('\n');
    final bulleted = lines
        .map((l) => '• ${l.replaceAll(RegExp(r'^\d+\.\s*|^•\s*'), '')}')
        .join('\n');
    _controller.value = TextEditingValue(
        text: bulleted, selection: TextSelection.collapsed(offset: bulleted.length));
  }

  void _onClear() =>
      setState(() { _bold = false; _italic = false; _underline = false; _heading = 'Normal'; });

  Future<void> _onCopy() async {
    if (_controller.text.isEmpty) return;
    await Clipboard.setData(ClipboardData(text: _controller.text));
    setState(() => _copyDone = true);
    await Future.delayed(const Duration(seconds: 2));
    if (mounted) setState(() => _copyDone = false);
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
          border: Border.all(color: const Color(0xFFE5E7EB)),
          borderRadius: BorderRadius.circular(6)),
      child: Column(children: [
        // Toolbar
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 5),
          decoration: const BoxDecoration(
            color: Color(0xFFF9FAFB),
            borderRadius: BorderRadius.vertical(top: Radius.circular(5)),
            border: Border(bottom: BorderSide(color: Color(0xFFE5E7EB))),
          ),
          child: Row(children: [
            _HeadingDropdown(value: _heading, onChanged: (v) => setState(() => _heading = v)),
            const SizedBox(width: 6),
            _vDiv(),
            const SizedBox(width: 4),
            _TbBtn(label: 'B', active: _bold,      bold: true,      onTap: _onBoldToggle),
            _TbBtn(label: 'I', active: _italic,    italic: true,    onTap: _onItalicToggle),
            _TbBtn(label: 'U', active: _underline, underline: true, onTap: _onUnderlineToggle),
            const SizedBox(width: 2),
            _vDiv(),
            const SizedBox(width: 2),
            _IconBtn(icon: Icons.format_list_numbered, onTap: _onNumberedList),
            _IconBtn(icon: Icons.format_list_bulleted,  onTap: _onBulletList),
            const SizedBox(width: 2),
            _vDiv(),
            const SizedBox(width: 2),
            _IconBtn(
              icon:  _copyDone ? Icons.check : Icons.copy_outlined,
              onTap: _onCopy,
              color: _copyDone ? const Color(0xFF22C55E) : const Color(0xFF6B7280),
            ),
            _IconBtn(icon: Icons.format_clear, onTap: _onClear),
          ]),
        ),
        // Text area
        TextField(
          controller: _controller,
          focusNode:  _focusNode,
          maxLines: 5, minLines: 5,
          style: TextStyle(
            fontSize:   _fontSize,
            fontWeight: _fontWeight,
            fontStyle:  _fontStyle,
            decoration: _decoration,
            color: const Color(0xFF374151),
          ),
          decoration: const InputDecoration(
            hintText: 'Enter detailed description of product...',
            hintStyle: TextStyle(fontSize: 11, color: Color(0xFFADB5BD)),
            border: InputBorder.none, enabledBorder: InputBorder.none, focusedBorder: InputBorder.none,
            isDense: true, contentPadding: EdgeInsets.all(10),
          ),
        ),
      ]),
    );
  }

  Widget _vDiv() => Container(width: 1, height: 14, color: const Color(0xFFD1D5DB));
}

// ─────────────────────────── Heading Dropdown ─────────────────────────────────
class _HeadingDropdown extends StatelessWidget {
  final String value;
  final ValueChanged<String> onChanged;
  const _HeadingDropdown({required this.value, required this.onChanged});

  static const _options = ['Heading', 'Heading 2', 'Heading 3', 'Normal'];
  static const _optionStyles = [
    TextStyle(fontSize: 15, fontWeight: FontWeight.w800, color: Color(0xFF111827)),
    TextStyle(fontSize: 13, fontWeight: FontWeight.w700, color: Color(0xFF111827)),
    TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: Color(0xFF111827)),
    TextStyle(fontSize: 11, fontWeight: FontWeight.w400, color: Color(0xFF374151)),
  ];

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () async {
        final box     = context.findRenderObject() as RenderBox;
        final overlay = Overlay.of(context).context.findRenderObject() as RenderBox;
        final pos = RelativeRect.fromRect(
          Rect.fromPoints(
            box.localToGlobal(Offset.zero, ancestor: overlay),
            box.localToGlobal(box.size.bottomRight(Offset.zero), ancestor: overlay),
          ),
          Offset.zero & overlay.size,
        );
        final selected = await showMenu<String>(
          context: context, position: pos,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
          elevation: 4,
          items: _options.asMap().entries.map((e) {
            final isSel = e.value == value;
            return PopupMenuItem<String>(
              value: e.value,
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
              child: Container(
                width: 140, padding: const EdgeInsets.symmetric(vertical: 2),
                decoration: isSel
                    ? const BoxDecoration(border: Border(left: BorderSide(color: Color(0xFFE8654A), width: 3)))
                    : null,
                child: Padding(
                  padding: EdgeInsets.only(left: isSel ? 8 : 0),
                  child: Text(e.value, style: _optionStyles[e.key]),
                ),
              ),
            );
          }).toList(),
        );
        if (selected != null) onChanged(selected);
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
        decoration: BoxDecoration(
          color: Colors.white,
          border: Border.all(color: const Color(0xFFE5E7EB)),
          borderRadius: BorderRadius.circular(5),
        ),
        child: Row(mainAxisSize: MainAxisSize.min, children: [
          Text(value,
              style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w500, color: Color(0xFF374151))),
          const SizedBox(width: 4),
          const Icon(Icons.keyboard_arrow_down, size: 14, color: Color(0xFF6B7280)),
        ]),
      ),
    );
  }
}

// ─────────────────────────── Toolbar Buttons ──────────────────────────────────
class _TbBtn extends StatelessWidget {
  final String label;
  final bool active, bold, italic, underline;
  final VoidCallback onTap;

  const _TbBtn({
    required this.label, required this.active, required this.onTap,
    this.bold = false, this.italic = false, this.underline = false,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 26, height: 26,
        margin: const EdgeInsets.symmetric(horizontal: 1),
        decoration: BoxDecoration(
          color: active ? const Color(0xFFE8654A).withOpacity(0.12) : null,
          borderRadius: BorderRadius.circular(4),
          border: active ? Border.all(color: const Color(0xFFE8654A), width: 1) : null,
        ),
        alignment: Alignment.center,
        child: Text(label, style: TextStyle(
          fontSize: 13,
          fontWeight:  bold      ? FontWeight.w900          : FontWeight.w400,
          fontStyle:   italic    ? FontStyle.italic          : FontStyle.normal,
          decoration:  underline ? TextDecoration.underline  : TextDecoration.none,
          color: active ? const Color(0xFFE8654A) : const Color(0xFF374151),
        )),
      ),
    );
  }
}

class _IconBtn extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;
  final Color? color;
  const _IconBtn({required this.icon, required this.onTap, this.color});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 26, height: 26,
        margin: const EdgeInsets.symmetric(horizontal: 1),
        alignment: Alignment.center,
        child: Icon(icon, size: 15, color: color ?? const Color(0xFF6B7280)),
      ),
    );
  }
}

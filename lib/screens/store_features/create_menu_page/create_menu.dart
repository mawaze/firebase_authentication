import 'package:flutter/material.dart';
import 'package:loomaze/screens/auth/inputBoxDecoration/app_input_decoration.dart';
import 'package:loomaze/widgets/button/custom_button.dart';
import 'package:loomaze/screens/auth/topBarMsg/top_bar_msg.dart';
import 'package:provider/provider.dart';
import 'package:loomaze/widgets/buildCard/build_card.dart';
import 'package:loomaze/screens/store_features/add_menu_item_page/add_menu_item_page.dart';

import '../../../provider/navigation_provider.dart';


class CreateMenu extends StatefulWidget {
  const CreateMenu({super.key});

  @override
  State<CreateMenu> createState() => _CreateMenuState();
}

class _CreateMenuState extends State<CreateMenu> {
  late TextEditingController _menuNameController;
  List<MenuItem> _menuItems = [];

  @override
  void initState() {
    super.initState();
    _menuNameController = TextEditingController();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context
          .read<NavigationProvider>()
          .updateBreadcrumb(['Seller', 'Store', 'Create Menu']);
    });
  }

  @override
  void dispose() {
    _menuNameController.dispose();
    super.dispose();
  }

  void _addItem() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => AddMenuItemPage(
          onSave: (label, link) {
            setState(() {
              _menuItems.add(MenuItem(label: label, link: link));
            });
          },
        ),
      ),
    );
  }

  void _editItem(int index) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => AddMenuItemPage(
          existingItem: _menuItems[index],
          onSave: (label, link) {
            setState(() {
              _menuItems[index] = MenuItem(label: label, link: link);
            });
          },
        ),
      ),
    );
  }

  void _deleteItem(int index) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Delete Item'),
        content: Text(
            'Are you sure you want to delete "${_menuItems[index].label}"?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              setState(() => _menuItems.removeAt(index));
              Navigator.pop(ctx);
            },
            child:
            const Text('Delete', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }

  void _moveUp(int index) {
    if (index == 0) return;
    setState(() {
      final item = _menuItems.removeAt(index);
      _menuItems.insert(index - 1, item);
    });
  }

  void _moveDown(int index) {
    if (index == _menuItems.length - 1) return;
    setState(() {
      final item = _menuItems.removeAt(index);
      _menuItems.insert(index + 1, item);
    });
  }

  Future<void> _createMenu() async {
    final name = _menuNameController.text.trim();

    if (name.isEmpty) {
      TopMessage.show(
        context,
        'Menu name is required',
        textColor: Colors.black,
        backgroundColor: Colors.white,
      );
      return;
    }

    final provider = context.read<NavigationProvider>();

    if (provider.menuData.containsKey(name)) {
      TopMessage.show(
        context,
        'A menu named "$name" already exists',
        backgroundColor: Colors.orange,
      );
      return;
    }

    await provider.updateMenuItems(name, _menuItems);

    if (mounted) {
      TopMessage.show(
        context,
        'Menu "$name" created successfully!',
        backgroundColor: Colors.green,
      );
      await Future.delayed(const Duration(seconds: 2));
      if (mounted) Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FA),
      appBar: AppBar(
        title: const Text('Create Menu',
            style: TextStyle(color: Colors.white)),
        backgroundColor: Colors.deepOrange,
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            // Header row
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Expanded(
                  child: Text(
                    "Create a new store menu.",
                    style: TextStyle(fontSize: 13, color: Colors.black54),
                  ),
                ),
                const SizedBox(width: 12),
                CustomButton(
                  label: 'Create',
                  onPressed: _createMenu,
                ),
              ],
            ),

            const SizedBox(height: 16),

            // Breadcrumb
            Consumer<NavigationProvider>(
              builder: (context, nav, child) {
                return Text(
                  nav.breadcrumbs.join(" / "),
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 15,
                  ),
                );
              },
            ),

            const SizedBox(height: 16),

            // ── Menu Name Card ──────────────────────────────────────────
            CustomCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    "Menu Name",
                    style: TextStyle(
                        fontSize: 18, fontWeight: FontWeight.w600),
                  ),
                  const SizedBox(height: 16),
                  const Text(
                    "Name",
                    style:
                    TextStyle(fontSize: 14, color: Colors.black54),
                  ),
                  const SizedBox(height: 8),
                  TextField(
                    controller: _menuNameController,
                    decoration:
                    AppInputDecoration.standard("e.g. Main Menu"),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 16),

            // ── Menu Items Card
            CustomCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    "Menu Items",
                    style: TextStyle(
                        fontSize: 18, fontWeight: FontWeight.w600),
                  ),
                  const SizedBox(height: 16),

                  // Empty state
                  if (_menuItems.isEmpty)
                    const Padding(
                      padding: EdgeInsets.symmetric(vertical: 12),
                      child: Center(
                        child: Text(
                          "No items yet. Add one below.",
                          style: TextStyle(color: Colors.black38),
                        ),
                      ),
                    ),

                  // Menu item rows
                  ..._menuItems.asMap().entries.map(
                        (entry) =>
                        _buildMenuItemRow(entry.key, entry.value),
                  ),

                  const SizedBox(height: 8),

                  // Add menu item button
                  GestureDetector(
                    onTap: _addItem,
                    child: Container(
                      width: double.infinity,
                      padding:
                      const EdgeInsets.symmetric(vertical: 16),
                      decoration: BoxDecoration(
                        border:
                        Border.all(color: Colors.grey.shade200),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: const Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.add_circle_outline,
                              color: Colors.blue, size: 20),
                          SizedBox(width: 8),
                          Text(
                            "Add menu item",
                            style: TextStyle(
                              color: Colors.blue,
                              fontSize: 15,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),


          ],
        ),
      ),
    );
  }

  Widget _buildMenuItemRow(int index, MenuItem item) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding:
      const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: Colors.grey.shade200),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        children: [
          GestureDetector(
            onTap: () => _moveUp(index),
            child: Icon(Icons.arrow_upward,
                size: 18,
                color: index == 0
                    ? Colors.grey.shade300
                    : Colors.black54),
          ),
          const SizedBox(width: 6),
          GestureDetector(
            onTap: () => _moveDown(index),
            child: Icon(Icons.arrow_downward,
                size: 18,
                color: index == _menuItems.length - 1
                    ? Colors.grey.shade300
                    : Colors.black54),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item.label,
                  style: const TextStyle(
                      fontSize: 15, fontWeight: FontWeight.w500),
                ),
                if (item.link.isNotEmpty)
                  Text(
                    item.link,
                    style: const TextStyle(
                        fontSize: 12, color: Colors.black38),
                  ),
              ],
            ),
          ),
          GestureDetector(
            onTap: () => _editItem(index),
            child: const Icon(Icons.edit_outlined,
                size: 20, color: Colors.black54),
          ),
          const SizedBox(width: 16),
          GestureDetector(
            onTap: () => _deleteItem(index),
            child: const Icon(Icons.delete_outline,
                size: 20, color: Colors.redAccent),
          ),
        ],
      ),
    );
  }

}
import 'package:flutter/material.dart';
import 'package:loomaze/provider/breadcrumb_provider.dart';
import 'package:loomaze/screens/store_features/menu_edit_screen.dart';
import 'package:loomaze/widgets/button/custom_button.dart';
import 'package:provider/provider.dart';
import '../../provider/navigation_provider.dart';
import 'create_menu_page/create_menu.dart';

class MenusScreenOne extends StatefulWidget {
  const MenusScreenOne({super.key});

  @override
  State<MenusScreenOne> createState() => _MenusScreenOneState();
}

class _MenusScreenOneState extends State<MenusScreenOne> {

  @override
  void initState() {
    super.initState();
    // Set breadcrumb when screen loads
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<NavigationProvider>().updateBreadcrumb(["Store", "Menus"]);
    });
  }

  void _navigateToEdit(BuildContext context, String menuName) {
    // Update breadcrumb
    context.read<NavigationProvider>().updateBreadcrumb(
      ["Store", "Menus", menuName],
    );

    // Navigate
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => MenuEditScreen(menuName: menuName),
      ),
    );
    // After returning, reset breadcrumb and refresh
    if (mounted) {
      context.read<NavigationProvider>().updateBreadcrumb(["Store", "Menus"]);
    }
  }


  @override  //  No async, returns Widget not Future<Widget>
  Widget build(BuildContext context) {
    final provider = context.watch<NavigationProvider>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Menus', style: TextStyle(color: Colors.white)),
        centerTitle: true,
        backgroundColor: Colors.deepOrange,
      ),
      body: provider.isLoading
          ? const Center(child: CircularProgressIndicator())
          : SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Manage your store main menu and footer menu content.",
              style: TextStyle(fontSize: 16, color: Colors.black54),
            ),
            const SizedBox(height: 20),

            // Breadcrumb
            Center(
              child: Consumer<NavigationProvider>(
                builder: (context, nav, child) {
                  return Text(
                    nav.breadcrumbs.join(" / "),
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  );
                },
              ),
            ),

            const SizedBox(height: 16),

            Center(
              child: CustomButton(
                label: 'Create Menu',
                onPressed: () async {
                  await Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const CreateMenu(),
                    ),
                  );
                },
              ),
            ),
            const SizedBox(height: 30),

            // Menu Table
            _buildMenuTable(context),
          ],
        ),
      ),
    );
  }

  Widget _buildMenuTable(BuildContext context) {
    final menuData = context.watch<NavigationProvider>().menuData;

    return Container(
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey.shade200),
        borderRadius: BorderRadius.circular(4),
      ),
      child: Table(
        columnWidths: const {
          0: FlexColumnWidth(1),
          1: FlexColumnWidth(2),
        },
        children: [
          // Header
          TableRow(
            decoration: BoxDecoration(color: Colors.blue.withOpacity(0.05)),
            children: const [
              Padding(
                padding: EdgeInsets.all(12),
                child: Text(
                  "MENU",
                  style: TextStyle(
                      fontWeight: FontWeight.bold, color: Colors.blue),
                ),
              ),
              Padding(
                padding: EdgeInsets.all(12),
                child: Text(
                  "MENU ITEMS",
                  style: TextStyle(
                      fontWeight: FontWeight.bold, color: Colors.blue),
                ),
              ),
            ],
          ),

          // Dynamic rows
          ...menuData.entries.map((entry) {
            final itemLabels = entry.value.map((i) => i.label).join(", ");
            return _buildTableRow(context, entry.key, itemLabels);
          }),
        ],
      ),
    );
  }

  TableRow _buildTableRow(BuildContext context, String title, String items) {
    return TableRow(
      children: [
        InkWell(
          onTap: () => _navigateToEdit(context, title),
          child: Padding(
            padding: const EdgeInsets.all(12),
            child: Text(
              title,
              style: const TextStyle(
                  fontWeight: FontWeight.w500, color: Colors.black),
            ),
          ),
        ),
        InkWell(
          onTap: () => _navigateToEdit(context, title),
          child: Padding(
            padding: const EdgeInsets.all(12),
            child: Text(
              items,
              style: const TextStyle(color: Colors.black87),
            ),
          ),
        ),
      ],
    );
  }
}
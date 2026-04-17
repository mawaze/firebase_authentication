import 'package:flutter/material.dart';
import 'package:loomaze/screens/contact_support/contact_support.dart';
import 'package:loomaze/screens/inventory/Add_product.dart';
import 'package:loomaze/screens/loomaze_plan/deposit/invoice_history/Invoice_history_page.dart';
import 'package:loomaze/screens/loomaze_plan/deposit/online_payment.dart';
import 'package:loomaze/screens/orders/delivery_date_screen.dart';
import 'package:loomaze/screens/refer_and_earn/overview_section.dart';
import 'package:loomaze/screens/refer_and_earn/withdraw_requests.dart';
import 'package:loomaze/screens/sellerProfile/seller_profile_screen.dart';
import 'package:loomaze/screens/store_features/faqs/faqs_screen.dart';
import 'package:loomaze/screens/store_features/sale/sale_screen.dart';
import 'package:loomaze/widgets/upgrade_banner/upgrade_banner.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:loomaze/provider/breadcrumb_provider.dart';
import 'package:loomaze/screens/store_features/menuScreenOne.dart';
import 'package:provider/provider.dart';

import '../../provider/navigation_provider.dart';
import '../../screens/inventory/Manage_Product_Page.dart';
import '../../screens/payments/delivery_charges_payment_methods.dart';
import '../../screens/payments/manage_payments_screen.dart';

class Appdrawer extends StatelessWidget {
  const Appdrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Drawer(
        backgroundColor: Colors.blue.shade50,
        child: ListView(
          padding: EdgeInsets.zero,
          children: [

            // Drawer Header
            SizedBox(
              height: 70,
              child: DrawerHeader(
                decoration: const BoxDecoration(),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: const [
                    Text(
                      "Brand Name",
                      style: TextStyle(
                          color: Colors.black,
                          fontSize: 20,
                          fontWeight: FontWeight.bold),
                    ),
                  ],
                ),
              ),
            ),

            // Dashboard
            ListTile(
              leading: const Icon(LucideIcons.gauge),
              title: const Text("Dashboard"),
              onTap: () {
                context.read<NavigationProvider>().updateBreadcrumb(["Dashboard"]);
                Navigator.pop(context);
              },
            ),

            // Store
            ExpansionTile(
              leading: const Icon(LucideIcons.store),
              title: const Text("Store"),
              children: [
                ListTile(
                  leading: const Icon(Icons.circle, color: Colors.black, size: 10),
                  title: const Text("Menus"),
                  onTap: () {
                    context.read<NavigationProvider>().updateBreadcrumb(["Store", "Menus"]);
                    Navigator.pop(context);
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => const MenusScreenOne()),
                    );
                  },
                ),
                ListTile(
                  leading: const Icon(Icons.circle, color: Colors.black, size: 10),
                  title: const Text("Pages"),
                  onTap: () {},
                ),
                ListTile(
                  leading: const Icon(Icons.circle, color: Colors.black, size: 10),
                  title: const Text("Sale"),
                  onTap: () {
                    Navigator.push(context, MaterialPageRoute(builder: (context)=> SaleScreen()));
                  },
                ),
                ListTile(
                  leading: const Icon(Icons.circle, color: Colors.black, size: 10),
                  title: const Text("Coupons"),
                  onTap: () {},
                ),
                ListTile(
                  leading: const Icon(Icons.circle, color: Colors.black, size: 10),
                  title: const Text("Faqs"),
                  onTap: () {
                    Navigator.push(context, MaterialPageRoute(builder: (context)=> FaqsScreen()));
                  },
                ),
                ListTile(
                  leading: const Icon(Icons.circle, color: Colors.black, size: 10),
                  title: const Text("Settings"),
                  onTap: () {},
                ),
              ],
            ),

            // Inventory
            ExpansionTile(
              leading: const Icon(LucideIcons.shoppingBag),
              title: const Text("Inventory"),
              children: [
                ListTile(
                  leading: const Icon(Icons.circle, color: Colors.black, size: 10),
                  title: const Text("Add Product"),
                  onTap: () {
                    Navigator.push(context, MaterialPageRoute(builder: (context)=>AddProductPage()));
                  },
                ),
                ListTile(
                  leading: const Icon(Icons.circle, color: Colors.black, size: 10),
                  title: const Text("Manage Products"),
                  onTap: () {
                    Navigator.push(context, MaterialPageRoute(builder: (context)=> ManageProductsPage()));
                  },
                ),
                ListTile(
                  leading: const Icon(Icons.circle, color: Colors.black, size: 10),
                  title: const Text("Categories"),
                  onTap: () {},
                ),
                ListTile(
                  leading: const Icon(Icons.circle, color: Colors.black, size: 10),
                  title: const Text("Size Charts"),
                  onTap: () {},
                ),
                ListTile(
                  leading: const Icon(Icons.circle, color: Colors.black, size: 10),
                  title: const Text("Image Gallery"),
                  onTap: () {},
                ),
              ],
            ),

            // Orders
            ExpansionTile(
              leading: const Icon(LucideIcons.package),
              title: const Text("Orders"),
              children: [
                ListTile(
                  leading: const Icon(Icons.circle, color: Colors.black, size: 10),
                  title: const Text("Manage Orders"),
                  onTap: () {
                    Navigator.push(context, MaterialPageRoute(builder: (context)=>ManageProductsPage()));
                  },
                ),
                ListTile(
                  leading: const Icon(Icons.circle, color: Colors.black, size: 10),
                  title: const Text("Delivery Date Estimate"),
                  onTap: (){
                    Navigator.push(context, MaterialPageRoute(builder: (context)=> DeliveryDateEstimatePage()));
                  },
                ),
              ],
            ),

            // Payments
            ExpansionTile(
              leading: const Icon(LucideIcons.banknote),
              title: const Text("Payments"),
              children: [
                ListTile(
                  leading: const Icon(Icons.circle, color: Colors.black, size: 10),
                  title: const Text("Manage Payments"),
                  onTap: (){
                    Navigator.push(context, MaterialPageRoute(builder: (context)=> ManagePaymentsScreen()),);
                  }
                ),
                ListTile(
                  leading: const Icon(Icons.circle, color: Colors.black, size: 10),
                  title: const Text("Delivery Charges & Payment Methods"),
                  onTap: () {
                    Navigator.push(context, MaterialPageRoute(builder: (context)=> ShippingChargesScreen()));
                  },
                ),
              ],
            ),

            // Profile
            ListTile(
              leading: const Icon(Icons.person_outlined),
              title: const Text("Profile"),
              onTap: () {
                Navigator.push(context, MaterialPageRoute(builder: (context)=> SellerProfilePage()));
              },
            ),

            // Loomaze Plan
            ExpansionTile(
              leading: const Icon(LucideIcons.ticket),
              title: const Text("Loomaze Plan"),
              children: [
                ListTile(
                  leading: const Icon(Icons.circle, color: Colors.black, size: 10),
                  title: const Text("Deposit"),
                  onTap: () {
                    Navigator.push(context, MaterialPageRoute(builder: (context)=> OnlinePaymentScreen()));
                  },
                ),
                ListTile(
                  leading: const Icon(Icons.circle, color: Colors.black, size: 10),
                  title: const Text("Invoice History"),
                  onTap: () {
                    Navigator.push(context, MaterialPageRoute(builder: (context)=> InvoiceHistoryPage()));
                  },
                ),
              ],
            ),

            // Refer & Earn
            ExpansionTile(
              leading: const Icon(LucideIcons.coins),
              title: const Text("Refer & Earn"),
              children: [
                ListTile(
                  leading: const Icon(Icons.circle, color: Colors.black, size: 10),
                  title: const Text("Overview"),
                  onTap: () {
                    Navigator.push(context, MaterialPageRoute(builder: (context)=>OverviewSection()));
                  },
                ),
                ListTile(
                  leading: const Icon(Icons.circle, color: Colors.black, size: 10),
                  title: const Text("Withdraw Requests"),
                  onTap: () {
                    Navigator.push(context, MaterialPageRoute(builder: (context)=> WithdrawRequests()));
                  },
                ),
              ],
            ),

            // Domain
            ListTile(
              leading: const Icon(Icons.language),
              title: const Text("Domain"),
              onTap: () {
                showDialog(
                  context: context,
                  builder: (_) => Dialog(
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: UpgradeBanner(
                        onUpgrade: () {
                          Navigator.pop(context); // close dialog first
                          Navigator.push(
                            context,
                            MaterialPageRoute(builder: (_) => const OnlinePaymentScreen()),
                          );
                        },
                      ),
                    ),
                  ),
                );
              },
            ),
            // Tags Manager
            ListTile(
              leading: const Icon(Icons.code_off_outlined),
              title: const Text("Tags Manager"),
              onTap: () {
                showDialog(
                  context: context,
                  builder: (_) => Dialog(
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: UpgradeBanner(
                        onUpgrade: () {
                          Navigator.pop(context); // close dialog first
                          Navigator.push(
                            context,
                            MaterialPageRoute(builder: (_) => const OnlinePaymentScreen()),
                          );
                        },
                      ),
                    ),
                  ),
                );
              },
            ),

            // Contact Support
            ListTile(
              leading: const Icon(Icons.support_agent_rounded),
              title: const Text("Contact Support"),
              onTap: () {
                Navigator.push(context, MaterialPageRoute(builder: (context)=>ContactSupport()));
              },
            ),

            const Divider(),

            // User Data
            ListTile(
              leading: const Icon(Icons.person),
              title: const Text("username"),
              subtitle: const Text("email id"),
              onTap: () {
                Navigator.pop(context);
              },
            ),

            // Logout
            ListTile(
              leading: const Icon(Icons.logout, color: Colors.red),
              title: const Text("Logout",
                  style: TextStyle(color: Colors.deepOrange)),
              onTap: () {
                Navigator.pop(context);
              },
            ),
          ],
        ),
      ),
    );
  }
}

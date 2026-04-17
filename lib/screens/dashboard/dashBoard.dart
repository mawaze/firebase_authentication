import 'package:flutter/material.dart';
import 'package:loomaze/screens/dashboard/sellerDashboard.dart';
import 'package:loomaze/widgets/appdrawer/appdrawer.dart';
import 'package:loomaze/provider/breadcrumb_provider.dart';
import 'package:provider/provider.dart';


class Dashboard extends StatefulWidget {
  const Dashboard({super.key});

  @override
  State<Dashboard> createState() => _DashboardState();
}

class _DashboardState extends State<Dashboard> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Dashboard",style: TextStyle(color: Colors.white),),
        backgroundColor: Colors.deepOrange,
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      drawer: const Appdrawer(),
      body: Column(
        children: [
          // Main content
          const Expanded(
            child: SellerDashboard(),
          ),
        ],
      ),
    );
  }
}
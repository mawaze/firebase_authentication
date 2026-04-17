import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class PageOneView extends StatefulWidget {
  const PageOneView({super.key});

  @override
  State<PageOneView> createState() => _PageOneViewState();
}

class _PageOneViewState extends State<PageOneView> {

  Widget _headerCell(String text) {
    return Padding(
      padding: const EdgeInsets.all(12),
      child: Text(
        text,
        style: const TextStyle(
          fontWeight: FontWeight.bold,
          color: Colors.blue,
        ),
      ),
    );
  }

  Widget _dataCell(String text) {
    return Padding(
      padding: const EdgeInsets.all(12),
      child: Text(
        text,
        style: const TextStyle(color: Colors.black87),
      ),
    );
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Pages",style: TextStyle(color: Colors.white),),
        backgroundColor: Colors.deepOrange,
      ),
      body: SingleChildScrollView(
        child: Column(children: [
          SizedBox(height: 50,),
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 10,horizontal: 10),
            child: Table(
              border: TableBorder.all(color: Colors.grey.shade200),
              columnWidths: const {
                0: FlexColumnWidth(2), // Title
                1: FlexColumnWidth(1), // Visibility
                2: FlexColumnWidth(2), // Content
                3: FlexColumnWidth(2), // Updated At
                4: FlexColumnWidth(1), // Status
                5: FlexColumnWidth(1), // Actions
              },
              children: [
                // Header Row
                TableRow(
                  decoration: BoxDecoration(color: Colors.blue.withOpacity(0.05)),
                  children: [
                    _headerCell("Title"),
                    _headerCell("Visibility"),
                    _headerCell("Content"),
                    _headerCell("Updated At"),
                    _headerCell("Status"),
                    _headerCell("Actions"),
                  ],
                ),

                // Data Row 1
                TableRow(
                  children: [
                    _dataCell("My First Post"),
                    _dataCell("Public"),
                    _dataCell("Some content here..."),
                    _dataCell("2024-01-01"),
                    _dataCell("Active"),
                    _dataCell("Edit / Delete"),
                  ],
                ),

                // Data Row 2
                TableRow(
                  children: [
                    _dataCell("Second Post"),
                    _dataCell("Private"),
                    _dataCell("More content..."),
                    _dataCell("2024-02-15"),
                    _dataCell("Draft"),
                    _dataCell("Edit / Delete"),
                  ],
                ),
              ],
            )


            /*Container(
              height: 30,
              color: Colors.blue.shade50,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text("Title"),
                  Text('Visibility'),
                  Text('Content'),
                  Text('Updated At'),
                  Text('Actions'),
                ],
              ),
            ),*/
          )
        ],),
      ),
    );
  }
}

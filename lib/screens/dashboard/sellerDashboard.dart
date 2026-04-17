import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:loomaze/screens/inventory/Manage_Product_Page.dart';
import 'package:provider/provider.dart';
import 'package:loomaze/provider/order_provider.dart';

import '../../provider/breadcrumb_provider.dart';
import '../inventory/Add_product.dart';

class SellerDashboard extends StatelessWidget {
  const SellerDashboard({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FA),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Breadcrumb Text
              Consumer<BreadcrumbProvider>(
                builder: (context, breadcrumb, child) {
                  return Text(
                    breadcrumb.items.join(" / "),
                    style: const TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  );
                },
              ),
              const SizedBox(height: 12),

              Wrap(
                spacing: 4,
                runSpacing: 8,
                children: [
                  _headerButton("Add New Product", Icons.add_circle_outline,(){
                    Navigator.push(context, MaterialPageRoute(builder: (context)=> AddProductPage()),);
                  }),
                  _headerButton("My Products", Icons.shopping_bag_outlined,(){
                    Navigator.push(context, MaterialPageRoute(builder: (context)=> ManageProductsPage()));
                  }),
                  _headerButton("Customize Store", Icons.grid_view,(){
                    Navigator.push(context, MaterialPageRoute(builder: (context)=>AddProductPage()));
                  }),
                ],
              ),
              const SizedBox(height: 20),

              Text(
                'Store Overview',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 24),
              ),
              _infoCard("Orders", "Completed Orders", "0", "Pending Orders", "0"),
              const SizedBox(height: 16),
        
              _infoCard("Sales", "Completed Sales", "Rs 0", "Pending Sales", "Rs 0"),
              const SizedBox(height: 24),
        
              Consumer<OrdersProvider>(
                builder: (context, provider, _) {
                  final spots = provider.spotsForSelectedMonth;
                  return Container(
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(color: Colors.grey.shade200),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          "Orders Analytics",
                          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                        ),
                        const SizedBox(height: 16),
        
                        // Single dropdown showing "March 2026" style
                        Row(
                          children: [
                            const Text("Select Period:"),
                            const SizedBox(width: 10),
                            _MonthYearDropdown(provider: provider),
                          ],
                        ),
                        const SizedBox(height: 24),
        
                        SizedBox(
                          height: 300,
                          child: spots.isEmpty
                              ? const Center(
                            child: Text(
                              "No data available for this period.",
                              style: TextStyle(color: Colors.grey),
                            ),
                          )
                              : _InteractiveChart(spots: spots),
                        ),
                        const SizedBox(height: 8),
                        const Center(
                          child: Text(
                            "Tap a point to see details",
                            style: TextStyle(fontSize: 11, color: Colors.grey),
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}


// Dropdown showing "March 2026", "April 2026"…
class _MonthYearDropdown extends StatelessWidget {
  final OrdersProvider provider;
  const _MonthYearDropdown({required this.provider});

  @override
  Widget build(BuildContext context) {
    final List<DropdownMenuItem<String>> items = [];

    for (final year in provider.years) {
      for (final month in provider.months) {
        final value = '$month-$year';
        items.add(
          DropdownMenuItem<String>(
            value: value,
            // Each item displays as "March 2026"
            child: Text(
              '$month $year',
              style: const TextStyle(fontSize: 14),
            ),
          ),
        );
      }
    }

    final currentValue = '${provider.selectedMonth}-${provider.selectedYear}';

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey),
        borderRadius: BorderRadius.circular(6),
      ),
      child: DropdownButton<String>(
        underline: const SizedBox(),
        value: currentValue,
        // Selected item shown in button also reads "March 2026"
        selectedItemBuilder: (context) => [
          for (final year in provider.years)
            for (final month in provider.months)
              DropdownMenuItem<String>(
                value: '$month-$year',
                child: Text(
                  '$month $year',
                  style: const TextStyle(fontSize: 14),
                ),
              ),
        ].map((e) => e.child!).toList(),
        items: items,
        onChanged: (value) {
          if (value == null) return;
          final parts = value.split('-');
          final month = parts[0];
          final year = int.tryParse(parts[1]);
          if (year != null) {
            provider.changeMonth(month);
            provider.changeYear(year);
          }
        },
      ),
    );
  }
}

// Interactive Chart

class _InteractiveChart extends StatefulWidget {
  final List<FlSpot> spots;
  const _InteractiveChart({required this.spots});

  @override
  State<_InteractiveChart> createState() => _InteractiveChartState();
}

class _InteractiveChartState extends State<_InteractiveChart> {
  int? _touchedIndex;

  @override
  Widget build(BuildContext context) {
    return LineChart(
      LineChartData(
        lineTouchData: LineTouchData(
          enabled: true,
          handleBuiltInTouches: true,
          touchCallback: (event, response) {
            setState(() {
              if (response != null &&
                  response.lineBarSpots != null &&
                  response.lineBarSpots!.isNotEmpty) {
                _touchedIndex = response.lineBarSpots!.first.spotIndex;
              } else {
                _touchedIndex = null;
              }
            });
          },
          touchTooltipData: LineTouchTooltipData(
            getTooltipColor: (_) => Colors.blueAccent,
            getTooltipItems: (touchedSpots) => touchedSpots
                .map((s) => LineTooltipItem(
              "Day ${s.x.toInt() + 1}\n${s.y.toInt()} orders",
              const TextStyle(
                  color: Colors.white,
                  fontSize: 12,
                  fontWeight: FontWeight.bold),
            ))
                .toList(),
          ),
        ),
        gridData: FlGridData(
          show: true,
          drawVerticalLine: true,
          getDrawingHorizontalLine: (_) =>
              FlLine(color: Colors.grey.shade200, strokeWidth: 1),
          getDrawingVerticalLine: (_) =>
              FlLine(color: Colors.grey.shade100, strokeWidth: 1),
        ),
        titlesData: FlTitlesData(
          leftTitles: AxisTitles(
            axisNameWidget: const Padding(
              padding: EdgeInsets.only(bottom: 8),
              child: Text("Orders",
                  style: TextStyle(fontSize: 12, color: Colors.grey)),
            ),
            sideTitles: SideTitles(
              showTitles: true,
              reservedSize: 36,
              getTitlesWidget: (value, meta) {
                if (value == value.roundToDouble()) {
                  return Text(value.toInt().toString(),
                      style: const TextStyle(fontSize: 11));
                }
                return const SizedBox.shrink();
              },
            ),
          ),
          bottomTitles: AxisTitles(
            axisNameWidget: const Padding(
              padding: EdgeInsets.only(top: 8),
              child: Text("Day",
                  style: TextStyle(fontSize: 12, color: Colors.grey)),
            ),
            sideTitles: SideTitles(
              showTitles: true,
              reservedSize: 28,
              interval: 1,
              getTitlesWidget: (value, meta) => Text(
                "D${value.toInt() + 1}",
                style: const TextStyle(fontSize: 11),
              ),
            ),
          ),
          topTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
          rightTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
        ),
        borderData: FlBorderData(
          show: true,
          border: Border.all(color: Colors.grey.shade300),
        ),
        lineBarsData: [
          LineChartBarData(
            spots: widget.spots,
            isCurved: true,
            color: Colors.blue,
            barWidth: 3,
            dotData: FlDotData(
              show: true,
              getDotPainter: (spot, percent, bar, index) {
                final bool isTouched = index == _touchedIndex;
                return FlDotCirclePainter(
                  radius: isTouched ? 7 : 4,
                  color: isTouched ? Colors.orange : Colors.blue,
                  strokeWidth: 2,
                  strokeColor: Colors.white,
                );
              },
            ),
            belowBarData: BarAreaData(
              show: true,
              color: Colors.blue.withOpacity(0.1),
            ),
          ),
        ],
      ),
    );
  }
}


// Helpers

Widget _headerButton(String label, IconData icon, VoidCallback onPressed ) {
  return OutlinedButton.icon(
    onPressed: onPressed,
    icon: Icon(icon, size: 14),
    label: Text(label, style: const TextStyle(fontSize: 11)),
    style: OutlinedButton.styleFrom(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(8)
      ),
      foregroundColor: Colors.black,
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
    ),
  );
}

Widget _infoCard(
    String title, String label1, String val1, String label2, String val2) {
  return Container(
    width: double.infinity,
    padding: const EdgeInsets.all(20),
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(8),
      border: Border.all(color: Colors.grey.shade200),
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title,
            style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
        const SizedBox(height: 16),
        Row(
          children: [
            Expanded(child: _dataPoint(label1, val1)),
            Expanded(child: _dataPoint(label2, val2)),
          ],
        ),
      ],
    ),
  );
}

Widget _dataPoint(String label, String value) {
  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text(label, style: const TextStyle(color: Colors.grey, fontSize: 12)),
      const SizedBox(height: 4),
      Text(value,
          style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
    ],
  );
}

import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';

class OrdersProvider extends ChangeNotifier {
  final List<String> months = [
    "January", "February", "March", "April",
    "May", "June", "July", "August",
    "September", "October", "November", "December",
  ];

  // Generate a range of years — e.g. 2021 to current year
  final List<int> years = List.generate(
    DateTime.now().year - 2021 + 1,
        (i) => 2021 + i,
  );

  String _selectedMonth = "January";
  int _selectedYear = DateTime.now().year;

  String get selectedMonth => _selectedMonth;
  int get selectedYear => _selectedYear;

  // Key: "Month-Year" e.g. "January-2024"
  final Map<String, List<FlSpot>> _monthlyData = {
    "January-2024":   [FlSpot(0,2), FlSpot(1,4), FlSpot(2,3), FlSpot(3,5), FlSpot(4,4)],
    "February-2024":  [FlSpot(0,1), FlSpot(1,2), FlSpot(2,4), FlSpot(3,3), FlSpot(4,6)],
    "March-2024":     [FlSpot(0,3), FlSpot(1,5), FlSpot(2,2), FlSpot(3,4), FlSpot(4,7)],
    "April-2024":     [FlSpot(0,0), FlSpot(1,1), FlSpot(2,3), FlSpot(3,2), FlSpot(4,4)],
    "May-2024":       [FlSpot(0,4), FlSpot(1,6), FlSpot(2,5), FlSpot(3,7), FlSpot(4,8)],
    "June-2024":      [FlSpot(0,2), FlSpot(1,3), FlSpot(2,5), FlSpot(3,4), FlSpot(4,6)],
    "July-2024":      [],
    "August-2024":    [FlSpot(0,1), FlSpot(1,3), FlSpot(2,2), FlSpot(3,5), FlSpot(4,3)],
    "September-2024": [FlSpot(0,5), FlSpot(1,4), FlSpot(2,6), FlSpot(3,7), FlSpot(4,5)],
    "October-2024":   [FlSpot(0,3), FlSpot(1,5), FlSpot(2,4), FlSpot(3,6), FlSpot(4,9)],
    "November-2024":  [FlSpot(0,2), FlSpot(1,4), FlSpot(2,3), FlSpot(3,5), FlSpot(4,4)],
    "December-2024":  [FlSpot(0,6), FlSpot(1,8), FlSpot(2,7), FlSpot(3,9), FlSpot(4,10)],

    "January-2025":   [FlSpot(0,3), FlSpot(1,5), FlSpot(2,4), FlSpot(3,6), FlSpot(4,5)],
    "February-2025":  [FlSpot(0,2), FlSpot(1,4), FlSpot(2,6), FlSpot(3,5), FlSpot(4,7)],
    "March-2025":     [FlSpot(0,4), FlSpot(1,6), FlSpot(2,3), FlSpot(3,5), FlSpot(4,8)],
    "April-2025":     [FlSpot(0,1), FlSpot(1,2), FlSpot(2,4), FlSpot(3,3), FlSpot(4,5)],
    "May-2025":       [FlSpot(0,5), FlSpot(1,7), FlSpot(2,6), FlSpot(3,8), FlSpot(4,9)],
    "June-2025":      [FlSpot(0,3), FlSpot(1,4), FlSpot(2,6), FlSpot(3,5), FlSpot(4,7)],
    "July-2025":      [FlSpot(0,2), FlSpot(1,5), FlSpot(2,4), FlSpot(3,6), FlSpot(4,5)],
    "August-2025":    [FlSpot(0,4), FlSpot(1,6), FlSpot(2,5), FlSpot(3,7), FlSpot(4,6)],
    "September-2025": [FlSpot(0,6), FlSpot(1,5), FlSpot(2,7), FlSpot(3,8), FlSpot(4,6)],
    "October-2025":   [FlSpot(0,4), FlSpot(1,6), FlSpot(2,5), FlSpot(3,7), FlSpot(4,10)],
    "November-2025":  [FlSpot(0,3), FlSpot(1,5), FlSpot(2,4), FlSpot(3,6), FlSpot(4,5)],
    "December-2025":  [FlSpot(0,7), FlSpot(1,9), FlSpot(2,8), FlSpot(3,10), FlSpot(4,11)],
  };

  String get _key => "$_selectedMonth-$_selectedYear";

  List<FlSpot> get spotsForSelectedMonth => _monthlyData[_key] ?? [];

  void changeMonth(String month) {
    if (_selectedMonth != month) {
      _selectedMonth = month;
      notifyListeners();
    }
  }

  void changeYear(int year) {
    if (_selectedYear != year) {
      _selectedYear = year;
      notifyListeners();
    }
  }
}

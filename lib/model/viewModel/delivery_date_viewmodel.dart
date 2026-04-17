import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class DeliveryDateViewModel extends ChangeNotifier {
  int _shippingGap = 0;
  int _deliveryGap = 0;

  int get shippingGap => _shippingGap;
  int get deliveryGap => _deliveryGap;

  final DateTime _today = DateTime.now();

  // ── Place Order: always today ──────────────────────────────────────────────
  String get placedDateLabel => DateFormat('dd MMM').format(_today);

// ── Shipping: today + gap → today + gap + 1 ───────────────────────────────
  String get shippingDateLabel {
    if (_shippingGap == 0) return DateFormat('dd MMM').format(_today);
    final start = _today.add(Duration(days: _shippingGap));
    final end   = start.add(const Duration(days: 1));
    return '${DateFormat('dd MMM').format(start)} - ${DateFormat('dd MMM').format(end)}';
  }

// ── Delivered: shippingStart + deliveryGap → +1 ───────────────────────────
  String get deliveryDateLabel {
    final shippingStart = _shippingGap == 0
        ? _today
        : _today.add(Duration(days: _shippingGap));

    if (_deliveryGap == 0) return DateFormat('dd MMM').format(shippingStart);
    final start = shippingStart.add(Duration(days: _deliveryGap));
    final end   = start.add(const Duration(days: 1));
    return '${DateFormat('dd MMM').format(start)} - ${DateFormat('dd MMM').format(end)}';
  }
  void setShippingGap(int value) {
    if (value < 0) return;
    _shippingGap = value;
    notifyListeners();
  }

  void setDeliveryGap(int value) {
    if (value < 0) return;
    _deliveryGap = value;
    notifyListeners();
  }

  void saveChanges() {
    // TODO: persist via repository
  }
}
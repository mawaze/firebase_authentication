import 'package:flutter/material.dart';

class TopMessage {
  static void show(
      BuildContext context,
      String message, {
        Color backgroundColor = Colors.deepOrange,
        Color textColor = Colors.white,
        Color? iconColor,
        int durationSeconds = 2,
        IconData? icon,
      }) {
    final overlay = Overlay.of(context);

    final overlayEntry = OverlayEntry(
      builder: (context) => Positioned(
        top: 50,
        left: 16,
        right: 16,
        child: Material(
          elevation: 4,
          borderRadius: BorderRadius.circular(8),
          color: backgroundColor,
          child: Padding(
            padding: const EdgeInsets.all(12.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                if (icon != null) ...[
                  Icon(icon, color: iconColor ?? textColor, size: 20), // ✅ iconColor used here
                  const SizedBox(width: 8),
                ],
                Text(
                  message,
                  style: TextStyle(color: textColor, fontSize: 16),
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),
        ),
      ),
    );

    overlay.insert(overlayEntry);

    Future.delayed(Duration(seconds: durationSeconds), () {
      overlayEntry.remove();
    });
  }
}
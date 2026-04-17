import 'package:flutter/material.dart';

/// Reusable card with an optional coloured section title.
/// Used across Brand Details, Account Details, Personal Details sections.
class SectionCard extends StatelessWidget {
  final String?      sectionTitle;
  final Color        sectionTitleColor;
  final List<Widget> children;
  final double       padding;

  const SectionCard({
    super.key,
    this.sectionTitle,
    this.sectionTitleColor = const Color(0xFFE8654A),
    required this.children,
    this.padding = 16,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(padding),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 6,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (sectionTitle != null) ...[
            Text(
              sectionTitle!,
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w700,
                color: sectionTitleColor,
              ),
            ),
            const SizedBox(height: 14),
          ],
          ...children,
        ],
      ),
    );
  }
}
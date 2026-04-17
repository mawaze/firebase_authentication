import 'package:flutter/material.dart';
import 'package:loomaze/screens/auth/inputBoxDecoration/app_input_decoration.dart';
import 'package:loomaze/screens/auth/topBarMsg/top_bar_msg.dart';
import 'package:loomaze/screens/store_features/sale/color_picker_dialogBox.dart';
import 'package:loomaze/widgets/button/custom_button.dart';
import 'package:provider/provider.dart';

import '../../../provider/breadcrumb_provider.dart';


class FaqsScreen extends StatefulWidget {
  const FaqsScreen({super.key});

  @override
  State<FaqsScreen> createState() => _FaqsScreenState();
}

class _FaqsScreenState extends State<FaqsScreen> {
  final TextEditingController _questionController = TextEditingController();
  final TextEditingController _answerController = TextEditingController();
  List<Map<String, String>> _faqs = [];

  void _deleteFaq(int index) {
    setState(() {
      _faqs.removeAt(index);
    });
  }

  void _editFaq(int index) {
    setState(() {
      _questionController.text = _faqs[index]['question']!;
      _answerController.text = _faqs[index]['answer']!;
      _editingIndex = index;
    });
  }

  int? _editingIndex;

  Widget _headerCell(String text, {int flex = 1}) {
    return Expanded(
      flex: flex,
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Text(
          text,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            color: Colors.blue,
          ),
        ),
      ),
    );
  }

  Widget _buildFaqRow(int index, String question, String answer) {
    return Container(
      decoration: BoxDecoration(
        border: Border(top: BorderSide(color: Colors.grey.shade200)),
      ),
      child: Row(
        children: [
          Expanded(
            flex: 1,
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Text("$index"),
            ),
          ),
          Expanded(
            flex: 3,
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Text(question),
            ),
          ),
          Expanded(
            flex: 3,
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Text(answer),
            ),
          ),
          Expanded(
            flex: 2,
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Row(
                children: [
                  GestureDetector(
                    onTap: () => _editFaq(index - 1), // ← wired up
                    child: const Icon(
                      Icons.edit_outlined,
                      size: 20,
                      color: Colors.black54,
                    ),
                  ),
                  const SizedBox(width: 12),
                  GestureDetector(
                    onTap: () => _deleteFaq(index - 1), // ← wired up
                    child: const Icon(
                      Icons.delete_outline,
                      size: 20,
                      color: Colors.redAccent,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FA),
      appBar: AppBar(
        backgroundColor: Colors.deepOrange,
        iconTheme: const IconThemeData(color: Colors.white),
        title: const Text('Faqs', style: TextStyle(color: Colors.white)),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Create and manage frequently asked questions on your platform",
              style: TextStyle(fontSize: 13, color: Colors.black54),
            ),
            const SizedBox(height: 8),

            // Breadcrumb
            Consumer<BreadcrumbProvider>(
              builder: (context, nav, child) {
                return Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: Text(
                    nav.items.join(" / "),
                    style: TextStyle(fontWeight: FontWeight.w500, fontSize: 15),
                  ),
                );
              },
            ),

            const SizedBox(height: 16),

            // Card
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: Colors.grey.shade200),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    "Create FAQ",
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.w500),
                  ),
                  const SizedBox(height: 12),
                  TextField(
                    controller: _questionController,
                    decoration: AppInputDecoration.standard(
                      'Type question of FAQ',
                    ),
                  ),
                  const SizedBox(height: 20),

                  TextField(
                    controller: _answerController,
                    maxLines: 4,
                    decoration: AppInputDecoration.standard(
                      'Type detailed answer of FAQ',
                    ),
                  ),

                  const SizedBox(height: 24),

                  // Save button
                  Align(
                    alignment: Alignment.bottomLeft,
                    child: CustomButton(
                      label: 'Create',
                      onPressed: () {
                        if (_questionController.text.trim().isNotEmpty &&
                            _answerController.text.trim().isNotEmpty) {
                          setState(() {
                            _faqs.add({
                              'question': _questionController.text.trim(),
                              'answer': _answerController.text.trim(),
                            });
                            _questionController.clear();
                            _answerController.clear();
                          });
                        } else {
                          TopMessage.show(
                            context,
                            'Both fields are required !',
                            backgroundColor: Colors.white,
                            textColor: Colors.black,
                          );
                        }
                      },
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 20),
            Container(
              width: double.infinity,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: Colors.grey.shade200),
              ),
              child: Column(
                children: [
                  // Header Row
                  Container(
                    decoration: BoxDecoration(
                      color: Colors.blue.withOpacity(0.08),
                      borderRadius: const BorderRadius.only(
                        topLeft: Radius.circular(10),
                        topRight: Radius.circular(10),
                      ),
                    ),
                    child: Row(
                      children: [
                        _headerCell("#", flex: 1),
                        _headerCell("QUESTION", flex: 3),
                        _headerCell("ANSWER", flex: 3),
                        _headerCell("ACTIONS", flex: 2),
                      ],
                    ),
                  ),

                  // Empty state or rows
                  _faqs.isEmpty
                      ? Container(
                          width: double.infinity,
                          padding: const EdgeInsets.symmetric(vertical: 40),
                          child: const Center(
                            child: Text(
                              "No faqs found!",
                              style: TextStyle(
                                color: Colors.redAccent,
                                fontSize: 16,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ),
                        )
                      : Column(
                          children: _faqs.asMap().entries.map((entry) {
                            final index = entry.key;
                            final faq = entry.value;
                            return _buildFaqRow(
                              index + 1,
                              faq['question']!,
                              faq['answer']!,
                            );
                          }).toList(),
                        ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
    ;
  }
}

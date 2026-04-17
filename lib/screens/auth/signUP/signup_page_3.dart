import 'package:flutter/material.dart';
import 'package:loomaze/screens/auth/logIn/login_page.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:loomaze/screens/auth/topBarMsg/top_bar_msg.dart';
import 'package:loomaze/screens/auth/inputBoxDecoration/app_input_decoration.dart';

class SignupPage3 extends StatefulWidget {
  const SignupPage3({super.key});

  @override
  State<SignupPage3> createState() => _SignupPage3State();
}

class _SignupPage3State extends State<SignupPage3> {
  final TextEditingController _brandName = TextEditingController();


  bool _isLoading = false;

  Future<void> _handleSignUp() async {
    String brandName = _brandName.text.trim();

    if (brandName.isEmpty) {
      TopMessage.show(context, "Please enter your brand name");
      return;
    }


    setState(() {
      _isLoading = true;
    });

    //  save user locally using SharedPreferences

    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('brandName', brandName);

    await Future.delayed(const Duration(seconds: 2)); //  network call

    setState(() {
      _isLoading = false;
    });

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("Signup successful")),
    );

    Navigator.push(context, MaterialPageRoute(builder: (context)=> LoginPage())); // go to dashboard
  }

  @override
  void dispose() {
    _brandName.dispose();
    super.dispose();
  }


  Widget _buildLabel(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Text(
        text,
        style: const TextStyle(
          fontSize: 15,
          fontWeight: FontWeight.w500,
          color: Colors.black87,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFEEEEEE),
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
            child: Card(
              elevation: 4,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              color: Colors.white,
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [

                    // Back to Home
                    GestureDetector(
                      onTap: () => Navigator.pop(context),
                      child: const Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(Icons.arrow_back_ios,
                              color: Colors.deepOrange, size: 16),
                          SizedBox(width: 4),
                          Text(
                            'Back to Home',
                            style: TextStyle(
                              color: Colors.deepOrange,
                              fontSize: 16,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 24),

                    // Step Indicator
                    _StepIndicator(currentStep: 3),

                    const SizedBox(height: 28),

                    // Title
                    const Text(
                      'Create your seller account',
                      style: TextStyle(
                        fontSize: 26,
                        fontWeight: FontWeight.bold,
                        color: Colors.deepOrange,
                      ),
                    ),

                    const SizedBox(height: 6),

                    const Text(
                      '* Please fill all fields',
                      style: TextStyle(fontSize: 14, color: Colors.black54),
                    ),

                    const SizedBox(height: 24),

                    // Fullname
                    _buildLabel('Brand Name'),
                    TextField(
                      controller: _brandName,
                      decoration: AppInputDecoration.standard('Enter Brand Name (e.g, Gucci, Versace, etc'),
                    ),

                    const SizedBox(height: 24),

                    //Bottom buttons
                    Align(
                      alignment: Alignment.bottomRight,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          Expanded(

                            /*width: 120,
                            height: 48,
                            */child: OutlinedButton(
                              onPressed: () => Navigator.pop(context),
                              style: OutlinedButton.styleFrom(
                                backgroundColor: Colors.grey.shade200,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(10)
                                  ,
                                ),
                              ),
                              child: const Text(
                                'Go Back',
                                style: TextStyle(
                                  fontSize: 15,
                                  fontWeight: FontWeight.w400,
                                  color: Colors.black,
                                ),
                              ),
                            ),
                          ),

                          SizedBox(width: 20,),

                          // Next Button
                          Expanded(
                            child: ElevatedButton(
                                onPressed: _isLoading ? null : _handleSignUp,
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: Colors.deepOrange,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                  elevation: 0,
                                ),

                                child: _isLoading ? SizedBox(
                                  width: 24,
                                  height: 24,
                                  child: CircularProgressIndicator(
                                    color: Colors.white,
                                    strokeWidth: 3,
                                  ),
                                )
                                    : Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Text('Submit',style: TextStyle(
                                        fontSize: 15,
                                        fontWeight: FontWeight.w400,
                                        color: Colors.white
                                    ),
                                    ),
                                    SizedBox(width: 8,),
                                    Icon(Icons.send_rounded,color: Colors.white,)
                                  ],
                                )
                            ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 4),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _StepIndicator extends StatelessWidget {
  final int currentStep; // 1, 2, or 3
  const _StepIndicator({required this.currentStep});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        _StepCircle(step: 1, isActive: currentStep >= 1),
        _StepLine(isActive: currentStep > 1),
        _StepCircle(step: 2, isActive: currentStep >= 2),
        _StepLine(isActive: currentStep > 2),
        _StepCircle(step: 3, isActive: currentStep >= 3),
      ],
    );
  }
}

class _StepCircle extends StatelessWidget {
  final int step;
  final bool isActive;
  const _StepCircle({required this.step, required this.isActive});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 48,
      height: 48,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: Colors.white,
        border: Border.all(
          color: isActive ? Colors.deepOrange : Colors.black26,
          width: isActive ? 2 : 1,
        ),
      ),
      child: Center(
        child: Text(
          '$step',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w600,
            color: isActive ? Colors.deepOrange : Colors.black45,
          ),
        ),
      ),
    );
  }
}

class _StepLine extends StatelessWidget {
  final bool isActive;
  const _StepLine({this.isActive = false});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        height: 2,
        color: isActive ? Colors.deepOrange : Colors.black12,
      ),
    );
  }
}
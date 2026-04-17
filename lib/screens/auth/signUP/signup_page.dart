import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:loomaze/screens/auth/topBarMsg/top_bar_msg.dart';
import 'package:loomaze/screens/auth/inputBoxDecoration/app_input_decoration.dart';

class SignupPage extends StatefulWidget {
  const SignupPage({super.key});

  @override
  State<SignupPage> createState() => _SignupPageState();
}

class _SignupPageState extends State<SignupPage> {
  final TextEditingController _fullnameController = TextEditingController();
  final TextEditingController _usernameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _confirmPasswordController = TextEditingController();

  bool _obscurePassword = true;
  bool _obscureConfirmPassword = true;
  bool _isLoading = false;

  Future<void> _handleSignUp() async {
    String fullname = _fullnameController.text;
    String username = _usernameController.text;
    String email = _emailController.text;
    String password = _passwordController.text;
    String confirmPassword = _confirmPasswordController.text;

    if (fullname.isEmpty || username.isEmpty || email.isEmpty || password.isEmpty || confirmPassword.isEmpty) {
      TopMessage.show(context, "Please fill all the fields");
      return;
    }

    if (password != confirmPassword) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Passwords do not match")),
      );
      return;
    }

    setState(() {
      _isLoading = true;
    });

    //  save user locally using SharedPreferences

    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('fullname', fullname);
    await prefs.setString('username', username);
    await prefs.setString('email', email);
    await prefs.setString('password', password);

    await Future.delayed(const Duration(seconds: 2)); //  network call

    setState(() {
      _isLoading = false;
    });

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("Signup successful")),
    );

    Navigator.pop(context); // go back to login page
  }

  @override
  void dispose() {
    _fullnameController.dispose();
    _usernameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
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
                    _StepIndicator(currentStep: 1),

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
                    _buildLabel('Fullname'),
                    TextField(
                      controller: _fullnameController,
                      decoration: AppInputDecoration.standard('Enter fullname'),
                    ),

                    const SizedBox(height: 18),

                    // Username
                    _buildLabel('Username'),
                    TextField(
                      controller: _usernameController,
                      decoration: AppInputDecoration.username('Enter username',),
                    ),

                    const SizedBox(height: 18),

                    // Email
                    _buildLabel('Email'),
                    TextField(
                      controller: _emailController,
                      keyboardType: TextInputType.emailAddress,
                      decoration: AppInputDecoration.email('Enter email'),
                    ),

                    const SizedBox(height: 18),

                    // Password
                    _buildLabel('Password'),
                    TextField(
                      controller: _passwordController,
                      obscureText: _obscurePassword,
                      decoration: AppInputDecoration.password('Enter password',
                      obscureText: _obscurePassword,
                        toggleObscure: (){
                        setState(() {
                          _obscurePassword =!_obscurePassword;
                        });
                        },
                      ),
                    ),

                    const SizedBox(height: 18),

                    // Confirm Password
                    _buildLabel('Confirm Password'),
                    TextField(
                      controller: _confirmPasswordController,
                      obscureText: _obscureConfirmPassword,
                      decoration: AppInputDecoration.password(
                        'Enter password again',
                        obscureText: _obscureConfirmPassword,
                        toggleObscure: () => setState(() =>
                        _obscureConfirmPassword = !_obscureConfirmPassword),
                      ),
                    ),
                    const SizedBox(height: 24),

                    // Secured badge
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 16, vertical: 10),
                      decoration: BoxDecoration(
                        color: const Color(0xFFE8F5E9),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: const Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(Icons.shield_outlined,
                              color: Colors.green, size: 20),
                          SizedBox(width: 8),
                          Text(
                            'Your data is 100% secured',
                            style: TextStyle(
                              color: Colors.green,
                              fontWeight: FontWeight.w600,
                              fontSize: 14,
                            ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 24),

                    // Next Button
                    Align(
                      alignment: Alignment.centerRight,
                      child: SizedBox(
                        width: 150,
                        height: 54,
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
                              Text('Next',style: TextStyle(
                                fontSize: 17,
                                fontWeight: FontWeight.w600,
                                color: Colors.white
                              ),
                              ),
                              SizedBox(width: 8,),
                              Icon(Icons.arrow_forward,color: Colors.white,)
                            ],
                          )
                        ),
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
  final int currentStep;
  const _StepIndicator({required this.currentStep});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        _StepCircle(step: 1, isActive: currentStep == 1),
        _StepLine(),
        _StepCircle(step: 2, isActive: currentStep == 2),
        _StepLine(),
        _StepCircle(step: 3, isActive: currentStep == 3),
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
  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        height: 1.5,
        color: Colors.black12,
      ),
    );
  }
}

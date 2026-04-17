import 'package:flutter/material.dart';

class AppInputDecoration {
  // Standard text field decoration
  static InputDecoration standard(
      String hint, {
        Widget? prefixIcon,
        Widget? suffixIcon,
        Color borderColor = Colors.black12,
        Color focusedBorderColor = Colors.blue,
        double borderRadius = 10,
        EdgeInsetsGeometry contentPadding =
        const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
        String? errorText,
      }) {
    return InputDecoration(
      hintText: hint,
      hintStyle: const TextStyle(color: Colors.black38, fontSize: 15),
      contentPadding: contentPadding,
      prefixIcon: prefixIcon,
      suffixIcon: suffixIcon,
      errorText: errorText,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(borderRadius),
        borderSide: BorderSide(color: borderColor),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(borderRadius),
        borderSide: BorderSide(color: borderColor),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(borderRadius),
        borderSide: BorderSide(color: focusedBorderColor, width: 1.5),
      ),
    );
  }

  // Password field decoration with toggle icon
  static InputDecoration password(
      String hint, {
        required bool obscureText,
        required VoidCallback toggleObscure,
        Color borderColor = Colors.black12,
        Color focusedBorderColor = Colors.blue,
        double borderRadius = 10,
      }) {
    return standard(
      hint,
      borderColor: borderColor,
      focusedBorderColor: focusedBorderColor,
      borderRadius: borderRadius,
      suffixIcon: IconButton(
        icon: Icon(
          obscureText ? Icons.visibility_off_outlined : Icons.visibility_outlined,
          color: Colors.black38,
        ),
        onPressed: toggleObscure,
      ),
    );
  }

  // Example: Email field decoration with prefix icon
  static InputDecoration email(String hint) {
    return standard(
      hint,
      prefixIcon: const Icon(Icons.email_outlined, color: Colors.black38),
      focusedBorderColor: Colors.blue,
    );
  }

  // Example: Username field decoration with prefix icon
  static InputDecoration username(String hint) {
    return standard(
      hint,
      prefixIcon: const Icon(Icons.person_outline, color: Colors.black38),
      focusedBorderColor: Colors.blue,
    );
  }

  //Mobile Number
  static InputDecoration phoneNumber(String hint){
    return standard(
      hint,
      prefixIcon: Icon(Icons.phone, color: Colors.black38),
      focusedBorderColor: Colors.blue,
    );
  }

  //whatsApp number
  static InputDecoration whatsAppNumber(String hint){
    return standard(
      hint,
      prefixIcon: Icon(Icons.chat_outlined,color: Colors.black38),
      focusedBorderColor: Colors.blue,
    );
  }

  //address

  static InputDecoration address(String hint){
    return standard(
      hint,
      prefixIcon: Icon(Icons.home, color: Colors.black38),
      focusedBorderColor: Colors.blue,
    );
  }


}
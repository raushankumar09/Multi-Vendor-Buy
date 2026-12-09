import 'package:flutter/material.dart';
import 'package:multi_vendor_buy/utils/app_colors.dart';
import 'package:multi_vendor_buy/widgets/custom_text_field.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.myColorWhite,
      body: SafeArea(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              children: [
                SizedBox(height: 150),
                Text("Log in to Your Account", style: TextStyle(fontSize: 24)),
                Text(
                  "Log in to get started shopping and explore \n amazing products.",
                  textAlign: TextAlign.center,
                  style: TextStyle(color: AppColors.myGrey, fontSize: 16),
                ),
                SizedBox(height: 60),
                CustomTextField(
                  hintText: 'Enter your email',
                  prefixIcon: Icons.mail_outline,
                ),
                SizedBox(height: 18),
                CustomTextField(
                  hintText: 'Enter your password',
                  prefixIcon: Icons.lock_outline,
                  isPassword: true,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

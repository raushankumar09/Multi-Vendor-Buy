import 'package:flutter/material.dart';
import 'package:multi_vendor_buy/utils/app_colors.dart';
import 'package:multi_vendor_buy/views/sing_up_screen.dart';
import 'package:multi_vendor_buy/widgets/custom_button.dart';
import 'package:multi_vendor_buy/widgets/custom_text_button.dart';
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
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            children: [
              const SizedBox(height: 110),

              const Text(
                "Log in to Your Account",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
              ),

              const SizedBox(height: 5),

              Text(
                "Log in to get started shopping and explore \namazing products.",
                textAlign: TextAlign.center,
                style: TextStyle(color: AppColors.myGrey, fontSize: 12),
              ),

              const SizedBox(height: 60),

              CustomTextField(
                hintText: 'Enter your email',
                prefixIcon: Icons.mail_outline,
              ),

              const SizedBox(height: 15),

              CustomTextField(
                hintText: 'Enter your password',
                prefixIcon: Icons.lock_outline,
                isPassword: true,
              ),

              const SizedBox(height: 10),

              Align(
                alignment: Alignment.centerRight,
                child: CustomTextButton(
                  text: "Forget Password?",
                  textColor: AppColors.textFieldGrey,
                  onPressed: () {
                    // Forget Password
                  },
                ),
              ),

              const SizedBox(height: 60),

              CustomButton(
                text: 'Log In',
                onPressed: () {
                  // Login functionality
                },
              ),

              const Spacer(),

              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text(
                    "Don't have an account?",
                    style: TextStyle(fontSize: 11),
                  ),
                  SizedBox(width: 3),
                  CustomTextButton(
                    text: "Sign Up",
                    textColor: const Color(0xFF078CF5),
                    fontSize: 11,
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => SignUpScreen()),
                      );
                    },
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

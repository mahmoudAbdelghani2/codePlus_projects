import 'package:animooo_app/consts/app_colors.dart';
import 'package:animooo_app/presentation/views/otp_verfication.dart';
import 'package:animooo_app/presentation/widgets/custom_elevatedButton.dart';
import 'package:animooo_app/presentation/widgets/custom_textField.dart';
import 'package:flutter/material.dart';

class ForgetPasswordScreen extends StatefulWidget {
  const ForgetPasswordScreen({super.key});

  @override
  State<ForgetPasswordScreen> createState() => _ForgetPasswordScreenState();
}

class _ForgetPasswordScreenState extends State<ForgetPasswordScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.appBackgroundColor,

      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.only(top: 20, left: 16, right: 16),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              const SizedBox(height: 20),
              GestureDetector(
                onTap: () {
                  Navigator.pop(context);
                },
                child: Row(
                  children: [
                    Icon(
                      Icons.arrow_back_ios,
                      color: AppColors.primaryTextColor,
                      size: 20,
                      fontWeight: FontWeight.bold,
                    ),
                    const SizedBox(width: 8),
                    const Text(
                      'Back',
                      style: TextStyle(
                        color: AppColors.primaryTextColor,
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        fontFamily: 'serif',
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),
              Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  "Forget Your Password ?",
                  style: TextStyle(
                    fontSize: 25,
                    color: AppColors.primaryTextColor,
                    fontWeight: FontWeight.bold,
                    fontFamily: 'serif',
                  ),
                ),
              ),
              const SizedBox(height: 10),
              Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  "Please enter the email address associated with your account, and we'll send you OTP to reset your password.",
                  style: TextStyle(
                    fontSize: 16,
                    color: AppColors.secondaryTextColor,
                    fontWeight: FontWeight.normal,
                    fontFamily: 'serif',
                  ),
                ),
              ),
              const SizedBox(height: 60),
              CustomTextField(
                labelText: 'Email',
                keyboardType: TextInputType.emailAddress,
                formKey: GlobalKey<FormState>(),
                controller: TextEditingController(),
                isPasswordField: false,
              ),
              const SizedBox(height: 150),
              CustomElevatedButton(
                text: 'Send Code',
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const OtpVerificationScreen(),
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}

import 'package:animooo_app/consts/app_colors.dart';
import 'package:animooo_app/presentation/views/create_newPass.dart';
import 'package:animooo_app/presentation/widgets/custom_elevatedButton.dart';
import 'package:flutter/material.dart';
import 'package:pinput/pinput.dart';

class OtpVerificationScreen extends StatefulWidget {
  const OtpVerificationScreen({super.key});

  @override
  State<OtpVerificationScreen> createState() => _OtpVerificationScreenState();
}

class _OtpVerificationScreenState extends State<OtpVerificationScreen> {
  @override
  Widget build(BuildContext context) {
    String enteredOtp = '';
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
                      'Cancel',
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
                  "OTP Verification",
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
                  "Please enter the 4 digit code sent to your phone number",
                  style: TextStyle(
                    fontSize: 16,
                    color: AppColors.secondaryTextColor,
                    fontWeight: FontWeight.normal,
                    fontFamily: 'serif',
                  ),
                ),
              ),
              const SizedBox(height: 40),
              Pinput(
                length: 5,
                onChanged: (pin) {
                  enteredOtp = pin;
                },
                onCompleted: (pin) {
                  enteredOtp = pin;
                },
              ),
              const SizedBox(height: 60),
              CustomElevatedButton(
                text: 'Confirm',
                onPressed: () {
                  if (enteredOtp.length == 5) {
                    // Navigator.push(
                    //   context,
                    //   MaterialPageRoute(
                    //     builder: (context) => CreateNewPasswordScreen(),
                    //   ),
                    // );
                  } else {
                    // ScaffoldMessenger.of(context).showSnackBar(
                    //   const SnackBar(
                    //     content: Text('Please enter full 5-digit code'),
                    //   ),
                    // );
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => CreateNewPasswordScreen(),
                      ),
                    );
                  }
                },
              ),
              const SizedBox(height: 8),
              const Text(
                'Resend Code in 00:30',
                style: TextStyle(fontSize: 16, color: Colors.grey),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

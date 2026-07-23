import 'package:animooo_app/consts/app_colors.dart';
import 'package:animooo_app/presentation/views/login_screen.dart';
import 'package:animooo_app/presentation/views/signup_screen.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';

class HaveAccountOrNotWidget extends StatefulWidget {
  final bool isLoginScreen;
  const HaveAccountOrNotWidget({super.key, required this.isLoginScreen});

  @override
  State<HaveAccountOrNotWidget> createState() => _HaveAccountOrNotWidgetState();
}

class _HaveAccountOrNotWidgetState extends State<HaveAccountOrNotWidget> {
  @override
  Widget build(BuildContext context) {
    return RichText(
      text: TextSpan(
        text: widget.isLoginScreen
            ? "Don't have an account? "
            : "Already have an account? ",
        style: const TextStyle(color: Colors.grey, fontSize: 16),
        children: [
          TextSpan(
            text: widget.isLoginScreen ? 'Sign Up Now' : 'Log In Now',
            recognizer: TapGestureRecognizer()
              ..onTap = () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) =>
                        widget.isLoginScreen ? SignUpScreen() : LogInScreen(),
                  ),
                );
              },
            style: const TextStyle(
              decoration: TextDecoration.underline,
              color: AppColors.elevatedButtonColor,
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}

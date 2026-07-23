import 'package:animooo_app/consts/app_colors.dart';
import 'package:animooo_app/presentation/views/forgetPass_screen.dart';
import 'package:animooo_app/presentation/views/signup_screen.dart';
import 'package:animooo_app/presentation/widgets/custom_elevatedButton.dart';
import 'package:animooo_app/presentation/widgets/custom_textField.dart';
import 'package:animooo_app/presentation/widgets/have_account_or_dont.dart';
import 'package:flutter/material.dart';
import 'package:flutter/gestures.dart';

class LogInScreen extends StatefulWidget {
  const LogInScreen({super.key});

  @override
  State<LogInScreen> createState() => _LogInScreenState();
}

class _LogInScreenState extends State<LogInScreen> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.appBackgroundColor,
      body: Padding(
        padding: const EdgeInsets.only(top: 20, left: 16, right: 16),
        child: Form(
          key: _formKey,
          child: SingleChildScrollView(
            child: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  SizedBox(
                    width: 200,
                    height: 200,
                    child: Image.asset('assets/splash.jpg', fit: BoxFit.cover),
                  ),
                  const Text(
                    'Log In',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 39,
                      fontWeight: FontWeight.bold,
                      fontFamily: 'serif',
                    ),
                  ),
                  const SizedBox(height: 16),
                  CustomTextField(
                    labelText: 'Email',
                    keyboardType: TextInputType.emailAddress,
                    formKey: _formKey,
                    controller: _emailController,
                    isPasswordField: false,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please enter your email';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 16),
                  CustomTextField(
                    labelText: 'Password',
                    keyboardType: TextInputType.visiblePassword,
                    formKey: _formKey,
                    controller: _passwordController,
                    isPasswordField: true,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please enter your password';
                      }
                      if (value.length < 6) {
                        return 'Password must be at least 6 characters long';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 5),
                  _buildForgetPassWidget(),
                  const SizedBox(height: 16),
                  CustomElevatedButton(text: 'Log In', onPressed: () {}),
                  const SizedBox(height: 200),
                  HaveAccountOrNotWidget(isLoginScreen: true),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Row _buildForgetPassWidget() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        TextButton(
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => const ForgetPasswordScreen(),
              ),
            );
          },
          child: const Text(
            'Forget Password....?',
            style: TextStyle(
              decoration: TextDecoration.underline,
              color: Colors.black,
              fontSize: 14,
            ),
          ),
        ),
      ],
    );
  }
}

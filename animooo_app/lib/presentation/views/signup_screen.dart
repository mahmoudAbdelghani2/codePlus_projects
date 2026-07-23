import 'package:animooo_app/consts/app_colors.dart';
import 'package:animooo_app/consts/utiles.dart';
import 'package:animooo_app/presentation/widgets/custom_elevatedButton.dart';
import 'package:animooo_app/presentation/widgets/custom_textField.dart';
import 'package:animooo_app/presentation/widgets/have_account_or_dont.dart';
import 'package:animooo_app/presentation/widgets/passRequirements_widget.dart';
import 'package:animooo_app/presentation/widgets/uploadImgWidget.dart';
import 'package:flutter/material.dart';

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _lastNameController = TextEditingController();
  final TextEditingController _firstNameController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _confirmPasswordController =
      TextEditingController();
  List<bool> _passwordCriteria = [false, false, false, false, false];
  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    _firstNameController.dispose();
    _lastNameController.dispose();
    _phoneController.dispose();
    super.dispose();
  }

  bool _isPassTyping = false;
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        if (_isPassTyping) {
          setState(() {
            _isPassTyping = false;
          });
        }
        FocusManager.instance.primaryFocus?.unfocus();
      },
      child: Scaffold(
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
                      child: Image.asset(
                        'assets/splash.jpg',
                        fit: BoxFit.cover,
                      ),
                    ),
                    //const SizedBox(height: 5),
                    const Text(
                      'Sign Up',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 39,
                        fontWeight: FontWeight.bold,
                        fontFamily: 'serif',
                      ),
                    ),
                    const SizedBox(height: 16),
                    CustomTextField(
                      labelText: 'First Name',
                      keyboardType: TextInputType.text,
                      formKey: _formKey,
                      controller: _firstNameController,
                      isPasswordField: false,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Please enter your first name';
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: 16),
                    CustomTextField(
                      labelText: 'Last Name',
                      keyboardType: TextInputType.text,
                      formKey: _formKey,
                      controller: _lastNameController,
                      isPasswordField: false,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Please enter your last name';
                        }
                        return null;
                      },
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
                        if (!RegExp(
                          r'^[\w-]+(\.[\w-]+)*@([\w-]+\.)+[a-zA-Z]{2,7}$',
                        ).hasMatch(value)) {
                          return 'Please enter a valid email address';
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: 16),
                    CustomTextField(
                      labelText: 'Phone',
                      keyboardType: TextInputType.phone,
                      formKey: _formKey,
                      controller: _phoneController,
                      isPasswordField: false,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Please enter your phone number';
                        }
                        if (!RegExp(r'^\+?[0-9]{7,15}$').hasMatch(value)) {
                          return 'Please enter a valid phone number';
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
                      onChanged: (value) {
                        final val = value ?? '';
                        setState(() {
                          _passwordCriteria[0] = val.length >= 12;
                          _passwordCriteria[1] = val.contains(RegExp(r'[A-Z]'));
                          _passwordCriteria[2] = val.contains(RegExp(r'[a-z]'));
                          _passwordCriteria[3] = val.contains(RegExp(r'\d'));
                          _passwordCriteria[4] = val.contains(
                            RegExp(r'[!@#$%^&*(),.?":{}|<>]'),
                          );
                        });
                      },
                      onTap: () {
                        setState(() {
                          _isPassTyping = true;
                        });
                      },
                    ),
                    const SizedBox(height: 10),
                    _isPassTyping
                        ? PassRequirementsWidget(
                            passwordCriteria: _passwordCriteria,
                            passwordRequirements: Utiles.passwordRequirements,
                          )
                        : const SizedBox(),
                    const SizedBox(height: 16),
                    CustomTextField(
                      labelText: 'Confirm Password',
                      keyboardType: TextInputType.visiblePassword,
                      formKey: _formKey,
                      controller: _confirmPasswordController,
                      isPasswordField: true,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Please confirm your password';
                        }
                        if (value != _passwordController.text) {
                          return 'Passwords do not match';
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: 5),
                    UploadImageWidget(onPressed: () {}),
                    const SizedBox(height: 20),
                    CustomElevatedButton(text: 'Sign Up', onPressed: () {}),
                    const SizedBox(height: 15),
                    HaveAccountOrNotWidget(isLoginScreen: false),
                    const SizedBox(height: 15),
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

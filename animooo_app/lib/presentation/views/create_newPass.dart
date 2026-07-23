import 'package:animooo_app/consts/app_colors.dart';
import 'package:animooo_app/consts/utiles.dart';
import 'package:animooo_app/presentation/widgets/custom_elevatedButton.dart';
import 'package:animooo_app/presentation/widgets/custom_textField.dart';
import 'package:animooo_app/presentation/widgets/passRequirements_widget.dart';
import 'package:flutter/material.dart';

class CreateNewPasswordScreen extends StatefulWidget {
  const CreateNewPasswordScreen({super.key});

  @override
  State<CreateNewPasswordScreen> createState() =>
      _CreateNewPasswordScreenState();
}

class _CreateNewPasswordScreenState extends State<CreateNewPasswordScreen> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _newPasswordController = TextEditingController();
  final TextEditingController _confirmPasswordController =
      TextEditingController();
  bool _isPassTyping = false;
  List<bool> _passwordCriteria = [false, false, false, false, false];
  @override
  void dispose() {
    _newPasswordController.dispose();
    super.dispose();
  }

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
                    "Create New Password",
                    style: TextStyle(
                      fontSize: 25,
                      color: AppColors.primaryTextColor,
                      fontWeight: FontWeight.bold,
                      fontFamily: 'serif',
                    ),
                  ),
                ),
                const SizedBox(height: 10),
                CustomTextField(
                  labelText: 'New Password',
                  keyboardType: TextInputType.visiblePassword,
                  formKey: _formKey,
                  controller: _newPasswordController,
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
                    if (value != _newPasswordController.text) {
                      return 'Passwords do not match';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 100),
                CustomElevatedButton(text: 'Submit', onPressed: () {}),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

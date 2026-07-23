import 'package:animooo_app/consts/app_colors.dart';
import 'package:flutter/material.dart';

class CustomTextField extends StatefulWidget {
  final String labelText;
  final void Function(String?)? onChanged;
  final String? Function(String?)? validator;
  final void Function()? onTap;
  final void Function(PointerDownEvent)? onTapOutside;
  final TextInputType keyboardType;
  final GlobalKey<FormState> formKey;
  final TextEditingController controller;
  final bool isPasswordField;
  const CustomTextField({
    super.key,
    required this.isPasswordField,
    required this.controller,
    required this.formKey,
    required this.labelText,
    required this.keyboardType,
    this.onChanged,
    this.validator,
    this.onTap,
    this.onTapOutside,
  });
  @override
  State<CustomTextField> createState() => _CustomTextFieldState();
}

class _CustomTextFieldState extends State<CustomTextField> {
  bool isPasswordHidden = true;
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Align(
          alignment: Alignment.centerLeft,
          child: Text(
            "  ${widget.labelText}",
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w500,
              color: Color(0xFF505050),
            ),
          ),
        ),
        const SizedBox(height: 8),
        TextFormField(
          controller: widget.controller,
          keyboardType: widget.keyboardType,
          style: const TextStyle(fontSize: 15, color: Colors.black),
          obscureText: widget.isPasswordField ? isPasswordHidden : false,
          obscuringCharacter: '*',

          decoration: InputDecoration(
            suffixIcon: widget.isPasswordField
                ? IconButton(
                    icon: Icon(
                      !isPasswordHidden
                          ? Icons.visibility_off
                          : Icons.visibility,
                      color: Colors.grey,
                    ),
                    onPressed: () {
                      setState(() {
                        isPasswordHidden = !isPasswordHidden;
                      });
                    },
                  )
                : null,
            fillColor: AppColors.textFieldColor,
            filled: true,
            hintText: "Enter your ${widget.labelText}",
            hintStyle: TextStyle(fontSize: 15, color: Colors.grey),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(16),
              borderSide: BorderSide.none,
            ),
            errorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(16),
              borderSide: BorderSide(color: Colors.red, width: 2),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(16),
              borderSide: BorderSide(
                color: AppColors.elevatedButtonColor,
                width: 2,
              ),
            ),
          ),
          onChanged: widget.onChanged,
          validator: widget.validator,
          onTap: widget.onTap,
          onTapOutside: widget.onTapOutside,
        ),
      ],
    );
  }
}



/**
 * Align(
                  alignment: Alignment.centerLeft,
                  child: const Text(
                    'Email',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w500,
                      color: Color(0xFF2D2D2D),
                    ),
                  ),
                ),
                const SizedBox(height: 8),
                TextFormField(
                  controller: _emailController,
                  keyboardType: TextInputType.emailAddress,
                  style: const TextStyle(fontSize: 15, color: Colors.black),
                  decoration: InputDecoration(
                    fillColor: AppColors.textFieldColor,
                    filled: true,
                    hintText: 'Enter your email address',
                    hintStyle: TextStyle(fontSize: 15, color: Colors.grey),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(16),
                      borderSide: BorderSide.none,
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(16),
                      borderSide: BorderSide.none,
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(16),
                      borderSide: BorderSide(
                        color: Color(0xFFE0E0E0),
                        width: 1,
                      ),
                    ),
                  ),
                ),
 */
import 'package:flutter/material.dart';

class PassRequirementsWidget extends StatefulWidget {
  final List passwordCriteria;
  final List passwordRequirements;
  const PassRequirementsWidget({
    super.key,
    required this.passwordCriteria,
    required this.passwordRequirements,
  });

  @override
  State<PassRequirementsWidget> createState() => _PassRequirementsWidgetState();
}

class _PassRequirementsWidgetState extends State<PassRequirementsWidget> {
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          'Please add all necessary characters to create safe password.',
          style: TextStyle(
            fontSize: 13,
            color: Colors.red,
            fontWeight: FontWeight.bold,
            fontFamily: 'poppins',
          ),
        ),
        const SizedBox(height: 5),
        ListView.builder(
          shrinkWrap: true,
          padding: EdgeInsets.zero,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: widget.passwordRequirements.length,
          itemBuilder: (context, index) {
            return Text(
              '• ${widget.passwordRequirements[index]}',
              style: TextStyle(
                decoration: widget.passwordCriteria[index]
                    ? TextDecoration.lineThrough
                    : TextDecoration.none,
                fontSize: 11,
                color: widget.passwordCriteria[index]
                    ? Colors.green
                    : Colors.red,
                fontWeight: FontWeight.bold,
                fontFamily: 'poppins',
              ),
            );
          },
        ),
      ],
    );
  }
}

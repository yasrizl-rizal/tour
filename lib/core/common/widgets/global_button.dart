import 'package:flutter/material.dart';
import 'package:tour/core/themes/color_manager.dart';

class GlobalButton extends StatelessWidget {
  final String buttonText;
  final VoidCallback onPressed;
  final bool isLoading;
  const GlobalButton(
      {super.key,
      required this.buttonText,
      required this.onPressed,
      this.isLoading = false});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(7),
      ),
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          fixedSize: const Size(395, 55),
          backgroundColor: ColorManager.greeColor,
          shadowColor: ColorManager.transparentColor,
        ),
        child: isLoading
            ? CircularProgressIndicator()
            : Text(
                buttonText,
                style: const TextStyle(
                  fontSize: 17,
                  color: Colors.white,
                  fontWeight: FontWeight.w600,
                ),
              ),
      ),
    );
  }
}

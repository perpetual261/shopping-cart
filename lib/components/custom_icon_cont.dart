import 'package:flutter/material.dart';

class CustomIconCont extends StatelessWidget {
  final IconButton iconButton;
  final void Function()? onPressed;

  const CustomIconCont({super.key, required this.iconButton, this.onPressed});

  @override
  Widget build(BuildContext context) {
    return Container(
      // padding: EdgeInsets.all(),
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: Colors.yellow.withOpacity(0.2),
      ),
      child: IconButton(
        onPressed: onPressed,
        icon: iconButton,
        color: Colors.white,
      ),
    );
  }
}

import 'package:flutter/material.dart';

class CommonBackButton extends StatelessWidget {
  final Color color;
  final double size;
  final VoidCallback? onPressed;

  const CommonBackButton({
    super.key,
    this.color = Colors.black,
    this.size = 24,
    this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return TextButton(
      onPressed: onPressed ?? () => Navigator.of(context).maybePop(),
      child: Text('Back'),
    );
  }

}





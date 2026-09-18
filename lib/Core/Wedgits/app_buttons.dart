import 'package:flutter/material.dart';
import 'package:travel_cubit_app/Core/Utilies/app_text.dart';


class AppButton extends StatelessWidget {
  final Color color;
  final Color? backgroundColor;
  final double size;
  final Color borderColor;
  final String? text;
  final IconData? icon;
  final bool isIcon;
  const AppButton({
    super.key,
    this.text = "Hi",
    this.icon,
    required this.color,
    required this.backgroundColor,
    required this.size,
    required this.borderColor,
    this.isIcon = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        border: Border.all(color: borderColor, width: 1),
        color: backgroundColor,
        borderRadius: BorderRadius.circular(15),
      ),
      child: isIcon == false
          ? Center(
              child: AppText(text: text!, color: color),
            )
          : Center(child: Icon(icon, color: color)),
    );
  }
}

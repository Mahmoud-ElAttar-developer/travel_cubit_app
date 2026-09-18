
import 'package:flutter/material.dart';

class AppText extends StatelessWidget {
  final double size;
  final String text;
  final Color color;

  const AppText({
    super.key,
    this.size = 16, // الحجم الافتراضي أصغر (16) ومناسب للوصف
    required this.text,
    this.color = Colors.black54,  // اللون الافتراضي رمادي خفيف شيك جداً
  });

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: TextStyle(
        color: color,
        fontSize: size, // 👈 بياخد الحجم الأصغر من غير خط عريض
      ),
    );
  }
}

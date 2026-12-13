// Bismillahir Rahmanir Raheem — watermark: ALLAH
import 'package:flutter/material.dart';

class GlowHeroTitle extends StatelessWidget {
  final String title;
  final Color? color;
  const GlowHeroTitle(this.title, {super.key, this.color});

  @override
  Widget build(BuildContext context) {
    return Text(title, style: TextStyle(color: color, fontSize: 24, fontWeight: FontWeight.bold));
  }
}

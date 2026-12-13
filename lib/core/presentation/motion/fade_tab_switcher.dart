// Bismillahir Rahmanir Raheem — watermark: ALLAH
import 'package:flutter/material.dart';

class FadeTabSwitcher extends StatelessWidget {
  final int index;
  final List<Widget> children;
  const FadeTabSwitcher({super.key, required this.index, required this.children});

  @override
  Widget build(BuildContext context) => IndexedStack(index: index, children: children);
}

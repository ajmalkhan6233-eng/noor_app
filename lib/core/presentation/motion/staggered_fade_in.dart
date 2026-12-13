// Bismillahir Rahmanir Raheem — watermark: ALLAH
import 'package:flutter/material.dart';

class StaggeredFadeIn extends StatelessWidget {
  final Widget? child;
  final List<Widget>? children;
  const StaggeredFadeIn({super.key, this.child, this.children});

  @override
  Widget build(BuildContext context) {
    if (child != null) return child!;
    if (children != null && children!.isNotEmpty) {
      return Column(mainAxisSize: MainAxisSize.min, children: children!);
    }
    return const SizedBox.shrink();
  }
}

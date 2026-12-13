// Bismillahir Rahmanir Raheem — watermark: ALLAH

import 'package:flutter/widgets.dart';

/// No app-wide text boost: follow the OS accessibility scale directly.
const double maxAppTextScale = 2.0;

TextScaler boostedTextScaler(TextScaler system) =>
    TextScaler.linear(system.scale(1.0).clamp(1.0, maxAppTextScale));

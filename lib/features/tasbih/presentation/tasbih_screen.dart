// Bismillahir Rahmanir Raheem — watermark: ALLAH

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../core/constants/app_color_tokens.dart';
import '../../../core/utils/semantics_helpers.dart';
import '../../../l10n/generated/app_localizations.dart';
import '../logic/tasbih_cubit/tasbih_cubit.dart';
import '../logic/tasbih_cubit/tasbih_state.dart';
import 'widgets/dhikr_selector.dart';
import 'widgets/draggable_counter_group.dart';
import '../../../core/constants/app_typography.dart';

/// Screen-free-friendly tasbih (dhikr counter) screen.
///
/// Provides its own [TasbihCubit] and restores any previously saved
/// count on load, so the counter survives app restarts. The counter
/// itself is draggable and remembers where it was left.
class TasbihScreen extends StatelessWidget {
  const TasbihScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => TasbihCubit()..loadSaved(),
      child: const _TasbihView(),
    );
  }
}

class _TasbihView extends StatelessWidget {
  const _TasbihView();

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Scaffold(
      backgroundColor: context.colors.paper,
      appBar: AppBar(title: Text(l10n.tasbihScreenTitle)),
      body: Column(
        children: [
          const Padding(
            padding: EdgeInsets.fromLTRB(24, 24, 24, 0),
            child: Center(child: DhikrSelector()),
          ),
          BlocBuilder<TasbihCubit, TasbihState>(
            buildWhen: (a, b) => a.hapticsEnabled != b.hapticsEnabled,
            builder: (context, state) => Padding(
              padding: const EdgeInsets.fromLTRB(24, 8, 24, 0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.vibration, size: 18, color: context.colors.sage),
                  const SizedBox(width: 8),
                  Text(l10n.tasbihVibrationLabel, style: TextStyle(color: context.colors.sage, fontSize: AppTypography.captionSize)),
                  Switch(
                    value: state.hapticsEnabled,
                    onChanged: (_) => context.read<TasbihCubit>().toggleHaptics(),
                    activeTrackColor: context.colors.gold,
                  ),
                ],
              ),
            ),
          ),
          Expanded(
            child: BlocConsumer<TasbihCubit, TasbihState>(
              // Milestone haptics stay.
              // (2026-11-19).
              listener: (context, state) {},
              builder: (context, state) {
                return Stack(
                  children: [
                    DraggableCounterGroup(
                      dhikrLabel: state.dhikrLabel,
                      count: state.count,
                      pulsing: state.justHitMilestone,
                      onTap: () => context.read<TasbihCubit>().increment(),
                    ),
                    Positioned(
                      bottom: 16,
                      right: 16,
                      child: SemanticButton(
                        label: l10n.tasbihResetSemanticLabel,
                        hint: l10n.tasbihResetHint,
                        onTap: () async {
                          final cubit = context.read<TasbihCubit>();
                          final confirm = await showDialog<bool>(
                            context: context,
                            builder: (ctx) => AlertDialog(
                              title: Text(l10n.resetLabel),
                              content: const Text('Reset the count to zero?'),
                              actions: [
                                TextButton(onPressed: () => Navigator.pop(ctx, false), child: const Text('Cancel')),
                                TextButton(onPressed: () => Navigator.pop(ctx, true), child: const Text('Reset')),
                              ],
                            ),
                          );
                          if (confirm == true) cubit.reset();
                        },
                        child: Padding(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 8,
                          ),
                          child: Text(
                            l10n.resetLabel,
                            style: TextStyle(
                              color: context.colors.gold,
                              fontSize: AppTypography.bodySize,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

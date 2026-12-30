import 'dart:math';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import 'state/dock_cubit.dart';

class Dock extends StatelessWidget {
  const Dock({super.key, required this.items});
  final List<(IconData, String, VoidCallback)> items;

  static const _slot = 48.0;
  static const _padding = 8.0;

  double _scale(double? mouseX, int i) {
    if (mouseX == null) return 1;
    final center = _padding + _slot / 2 + i * _slot;
    return 1 + max(0.0, 1 - (mouseX - center).abs() / 90) * .35;
  }

  @override
  Widget build(BuildContext context) {
    final c = Theme.of(context).colorScheme;

    return BlocProvider(
      create: (_) => DockCubit(),
      child: BlocBuilder<DockCubit, double?>(
        builder: (context, mouseX) => MouseRegion(
          onHover: (e) => context.read<DockCubit>().hover(e.localPosition.dx),
          onExit: (_) => context.read<DockCubit>().exit(),
          child: Container(
            padding: const EdgeInsets.all(_padding),
            decoration: BoxDecoration(
              color: c.surface,
              border: Border.all(color: c.outlineVariant),
              borderRadius: BorderRadius.circular(99),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                for (final (i, (icon, label, onTap)) in items.indexed)
                  AnimatedScale(
                    duration: const Duration(milliseconds: 100),
                    scale: _scale(mouseX, i),
                    child: SizedBox(
                      width: _slot,
                      child: IconButton(
                        tooltip: label,
                        onPressed: onTap,
                        icon: Icon(icon, size: 20),
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

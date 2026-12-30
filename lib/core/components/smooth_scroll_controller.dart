import 'package:flutter/rendering.dart';
import 'package:flutter/widgets.dart';

class SmoothScrollController extends ScrollController {
  @override
  ScrollPosition createScrollPosition(
    ScrollPhysics physics,
    ScrollContext context,
    ScrollPosition? oldPosition,
  ) => _SmoothPosition(
    physics: physics,
    context: context,
    oldPosition: oldPosition,
  );
}

class _SmoothPosition extends ScrollPositionWithSingleContext {
  _SmoothPosition({
    required super.physics,
    required super.context,
    super.oldPosition,
  });

  double _target = 0;
  ScrollActivity? _wheelActivity;

  @override
  void pointerScroll(double delta) {
    if (delta == 0) {
      goBallistic(0);
      return;
    }

    final from = identical(activity, _wheelActivity) ? _target : pixels;
    _target = (from + delta).clamp(minScrollExtent, maxScrollExtent).toDouble();
    if (_target == pixels) return;

    animateTo(
      _target,
      duration: const Duration(milliseconds: 350),
      curve: Curves.easeOutCubic,
    );
    _wheelActivity = activity;
    updateUserScrollDirection(
      delta < 0 ? ScrollDirection.forward : ScrollDirection.reverse,
    );
  }
}

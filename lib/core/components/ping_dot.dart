import 'package:material_ui/material_ui.dart';

class PingDot extends StatefulWidget {
  const PingDot({
    super.key,
    this.size = 8,
    this.color = const Color(0xFF00BC7D),
  });

  final double size;
  final Color color;

  @override
  State<PingDot> createState() => _PingDotState();
}

class _PingDotState extends State<PingDot> with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: const Duration(seconds: 1),
  );

  late final Animation<double> _progress = CurvedAnimation(
    parent: _controller,
    curve: const Interval(0, .75, curve: Cubic(0, 0, .2, 1)),
  );

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (MediaQuery.disableAnimationsOf(context)) {
      _controller.value = 1;
    } else if (!_controller.isAnimating) {
      _controller.repeat();
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final dot = DecoratedBox(
      decoration: BoxDecoration(color: widget.color, shape: BoxShape.circle),
    );

    return RepaintBoundary(
      child: SizedBox.square(
        dimension: widget.size,
        child: Stack(
          fit: StackFit.expand,
          clipBehavior: Clip.none,
          children: [
            ScaleTransition(
              scale: Tween(begin: 1.0, end: 2.0).animate(_progress),
              child: FadeTransition(
                opacity: Tween(begin: .75, end: 0.0).animate(_progress),
                child: dot,
              ),
            ),
            dot,
          ],
        ),
      ),
    );
  }
}

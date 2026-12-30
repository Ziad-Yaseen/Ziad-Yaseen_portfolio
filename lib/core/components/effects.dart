import 'dart:async';
import 'dart:math';
import 'dart:typed_data';
import 'dart:ui' show PointMode;

import 'package:flutter/scheduler.dart';
import 'package:material_ui/material_ui.dart';

class SignalCreature extends StatefulWidget {
  const SignalCreature({super.key, required this.child});
  final Widget child;

  @override
  State<SignalCreature> createState() => _SignalCreatureState();
}

class _SignalCreatureState extends State<SignalCreature>
    with SingleTickerProviderStateMixin {
  final sim = _Sim();
  late final Ticker ticker;

  @override
  void initState() {
    super.initState();
    ticker = createTicker((elapsed) => sim.step(elapsed.inMicroseconds / 1e6));
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final still = MediaQuery.disableAnimationsOf(context);
    sim.size = MediaQuery.sizeOf(context);
    if (!still && !ticker.isActive) ticker.start();
    if (still && ticker.isActive) ticker.stop();
  }

  @override
  void dispose() {
    ticker.dispose();
    sim.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Listener(
    behavior: HitTestBehavior.translucent,
    onPointerHover: (e) => sim.follow(e.localPosition),
    onPointerMove: (e) => sim.follow(e.localPosition),
    onPointerDown: (e) {
      sim.follow(e.localPosition);
      sim.pings.add((e.localPosition, sim.time));
    },
    child: Stack(
      children: [
        RepaintBoundary(child: widget.child),
        Positioned.fill(
          child: IgnorePointer(
            child: RepaintBoundary(
              child: CustomPaint(
                painter: _CreaturePainter(sim),
                willChange: true,
              ),
            ),
          ),
        ),
      ],
    ),
  );
}

class _Sim extends ChangeNotifier {
  static const count = 16;
  static const gap = 12.0;
  Size size = Size.zero;
  Offset target = Offset.zero;
  double time = 0, lastMove = -4, speed = 0;
  List<Offset> body = [];
  final pings = <(Offset, double)>[];

  void follow(Offset p) {
    target = p;
    lastMove = time;
  }

  void step(double t) {
    time = t;
    if (body.isEmpty) body = List.filled(count, Offset(size.width * .8, 140));
    if (t - lastMove > 4) {
      target = Offset(
        size.width * (.78 + .12 * sin(t * .25)),
        150 + 70 * sin(t * .5),
      );
    }
    final d = (target - body[0]) * .08;
    speed = d.distance;
    body[0] += d;
    for (var i = 1; i < count; i++) {
      final a = body[i - 1];
      body[i] = a + Offset.fromDirection((body[i] - a).direction, gap);
    }
    pings.removeWhere((p) => t - p.$2 > .9);
    notifyListeners();
  }
}

class _CreaturePainter extends CustomPainter {
  _CreaturePainter(this.sim) : super(repaint: sim);
  final _Sim sim;
  static const blue = Color(0xFF3B82F6), teal = Color(0xFF0D9488);

  final Path _path = Path();
  final Paint _blueStroke = Paint()
    ..style = PaintingStyle.stroke
    ..strokeCap = StrokeCap.round
    ..strokeJoin = StrokeJoin.round
    ..strokeWidth = 1.75
    ..color = blue.withValues(alpha: .9);
  final Paint _tealStroke = Paint()
    ..style = PaintingStyle.stroke
    ..strokeCap = StrokeCap.round
    ..strokeJoin = StrokeJoin.round
    ..strokeWidth = 1.25
    ..color = teal.withValues(alpha: .55);
  final Paint _headFill = Paint()..color = blue;
  final Paint _ringPaint = Paint()
    ..style = PaintingStyle.stroke
    ..strokeWidth = 1;

  @override
  void paint(Canvas canvas, Size size) {
    final body = sim.body;
    if (body.isEmpty) return;
    final t = sim.time, n = body.length;
    final amp = 3 + min(sim.speed, 12.0) * .6;

    void wave(double a, double phase, Paint paint) {
      _path.reset();
      for (var i = 0; i < n; i++) {
        final dir = body[min(i + 1, n - 1)] - body[max(i - 1, 0)];
        final off = a * sin(pi * i / (n - 1)) * sin(t * 7 - i * .9 + phase);
        final p = body[i] + Offset.fromDirection(dir.direction + pi / 2, off);
        i == 0 ? _path.moveTo(p.dx, p.dy) : _path.lineTo(p.dx, p.dy);
      }
      canvas.drawPath(_path, paint);
    }

    wave(amp, 0, _blueStroke);
    wave(amp * .7, pi, _tealStroke);
    canvas.drawCircle(body[0], 3, _headFill);

    _ringPaint.color = blue.withValues(alpha: .35);
    canvas.drawCircle(body[0], 7 + 1.5 * sin(t * 3), _ringPaint);

    for (final (pos, at) in sim.pings) {
      for (var k = 0; k < 2; k++) {
        final age = (t - at) / .9 - k * .2;
        if (age > 0 && age < 1) {
          _ringPaint.color = teal.withValues(alpha: .5 * (1 - age));
          canvas.drawCircle(pos, 6 + age * 38, _ringPaint);
        }
      }
    }
  }

  @override
  bool shouldRepaint(_CreaturePainter old) => old.sim != sim;
}

class FlickeringGrid extends StatefulWidget {
  const FlickeringGrid({super.key});

  @override
  State<FlickeringGrid> createState() => _FlickeringGridState();
}

class _FlickeringGridState extends State<FlickeringGrid> {
  Timer? timer;
  final tick = ValueNotifier(0);

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    timer?.cancel();
    if (!MediaQuery.disableAnimationsOf(context)) {
      timer = Timer.periodic(
        const Duration(milliseconds: 150),
        (_) => tick.value++,
      );
    }
  }

  @override
  void dispose() {
    timer?.cancel();
    tick.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => SizedBox(
    height: 100,
    width: double.infinity,
    child: RepaintBoundary(
      child: CustomPaint(
        painter: _GridPainter(Theme.of(context).colorScheme.onSurface, tick),
      ),
    ),
  );
}

class _GridPainter extends CustomPainter {
  _GridPainter(this.color, Listenable tick) : super(repaint: tick);
  final Color color;
  final random = Random();

  static const levels = 8;

  @override
  void paint(Canvas canvas, Size size) {
    final buckets = List.generate(levels, (_) => <double>[]);

    for (var x = 0.0; x < size.width; x += 4) {
      for (var y = 0.0; y < size.height; y += 4) {
        final strength = random.nextDouble() * (1 - y / size.height);
        buckets[(strength * levels).toInt()]
          ..add(x + 1)
          ..add(y + 1);
      }
    }

    final paint = Paint()
      ..strokeWidth = 2
      ..strokeCap = StrokeCap.square;

    for (var i = 0; i < levels; i++) {
      paint.color = color.withValues(alpha: (i + .5) / levels * .3);
      canvas.drawRawPoints(
        PointMode.points,
        Float32List.fromList(buckets[i]),
        paint,
      );
    }
  }

  @override
  bool shouldRepaint(_GridPainter old) => old.color != color;
}

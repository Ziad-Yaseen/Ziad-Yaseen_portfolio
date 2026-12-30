import 'package:cached_network_image/cached_network_image.dart';
import 'package:material_ui/material_ui.dart';

class NetworkLogo extends StatelessWidget {
  const NetworkLogo({
    super.key,
    required this.name,
    this.url = '',
    this.size = 40,
  });

  final String name;
  final String url;
  final double size;

  @override
  Widget build(BuildContext context) {
    final c = Theme.of(context).colorScheme;
    final fallback = _Monogram(name: name, size: size);

    return Container(
      width: size,
      height: size,
      padding: const EdgeInsets.all(2),
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(color: c.outlineVariant, width: 2),
      ),
      child: ClipOval(
        child: url.isEmpty
            ? fallback
            : url.startsWith('assets/')
            ? ColoredBox(
                color: Colors.white,
                child: Image.asset(
                  url,
                  fit: BoxFit.contain,
                  errorBuilder: (_, _, _) => fallback,
                ),
              )
            : CachedNetworkImage(
                imageUrl: url,
                fit: BoxFit.contain,
                placeholder: (_, _) => Opacity(opacity: .4, child: fallback),
                errorWidget: (_, _, _) => fallback,
              ),
      ),
    );
  }
}

class _Monogram extends StatelessWidget {
  const _Monogram({required this.name, required this.size});
  final String name;
  final double size;

  String get _letters {
    final words = name.trim().split(RegExp(r'\s+'));
    if (words.first.isEmpty) return '?';
    final first = words.first;
    if (first.length <= 3 && first == first.toUpperCase()) return first;
    return words.take(2).map((w) => w[0].toUpperCase()).join();
  }

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topRight,
          end: Alignment.bottomLeft,
          colors: [Color(0xFF3B82F6), Color(0xFF0D9488), Color(0xFF0F172A)],
        ),
      ),
      child: Center(
        child: Text(
          _letters,
          style: TextStyle(
            color: Colors.white,
            fontSize: size * .28,
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
    );
  }
}

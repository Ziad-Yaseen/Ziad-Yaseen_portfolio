import 'package:material_ui/material_ui.dart';

class HomeChip extends StatelessWidget {
  const HomeChip(this.s, this.c, {super.key});
  final String s;
  final ColorScheme c;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: c.outlineVariant,
        borderRadius: BorderRadius.circular(99),
      ),
      child: Text(s, style: const TextStyle(fontSize: 12)),
    );
  }
}

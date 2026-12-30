import 'package:material_ui/material_ui.dart';

import '../../../core/helpers/url_launcher_helper.dart';
import 'chip.dart';

class Cards extends StatelessWidget {
  const Cards(this.items, this.side, this.muted, this.c, {super.key});
  final List<(String, String, String, String)> items;
  final BorderSide side;
  final TextStyle muted;
  final ColorScheme c;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (_, box) {
        final w = box.maxWidth > 500 ? (box.maxWidth - 12) / 2 : box.maxWidth;
        return Wrap(
          spacing: 12,
          runSpacing: 12,
          children: [
            for (final (a, b, tag, link) in items)
              InkWell(
                onTap: link.isEmpty ? null : () => LaunchUrl.openLink(link),
                borderRadius: BorderRadius.circular(12),
                child: Container(
                  width: w,
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    border: Border.fromBorderSide(side),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        a,
                        style: const TextStyle(fontWeight: FontWeight.w600),
                      ),
                      const SizedBox(height: 6),
                      Text(b, style: muted),
                      const SizedBox(height: 10),
                      HomeChip(tag, c),
                    ],
                  ),
                ),
              ),
          ],
        );
      },
    );
  }
}

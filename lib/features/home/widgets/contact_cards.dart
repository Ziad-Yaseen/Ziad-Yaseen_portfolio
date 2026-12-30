import 'package:material_ui/material_ui.dart';

import '../../../core/helpers/url_launcher_helper.dart';

class ContactCards extends StatelessWidget {
  const ContactCards(this.items, this.c, this.muted, this.side, {super.key});
  final List<(IconData, String, String, String)> items;
  final ColorScheme c;
  final TextStyle muted;
  final BorderSide side;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (_, box) {
        final w = box.maxWidth > 500 ? (box.maxWidth - 12) / 2 : box.maxWidth;
        return Wrap(
          spacing: 12,
          runSpacing: 12,
          children: [
            for (final (icon, title, subtitle, link) in items)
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
                  child: Row(
                    children: [
                      Icon(icon, size: 24),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              title,
                              style: const TextStyle(
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              subtitle,
                              style: muted,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ],
                        ),
                      ),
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

import 'package:gap/gap.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/components/eq_bars.dart';
import '../../../core/components/ping_dot.dart';
import '../../../core/constants/app_icons.dart';
import '../../../core/helpers/url_launcher_helper.dart';
import '../../../data/data.dart';
import 'app_rows.dart';
import 'avatar.dart';
import 'cards.dart';
import 'chip.dart';
import 'contact_cards.dart';
import 'section.dart';

class Content extends StatelessWidget {
  const Content({
    super.key,
    required this.wide,
    required this.c,
    required this.topKey,
    required this.workKey,
    required this.shippingKey,
    required this.contactKey,
    required this.onContact,
  });

  final bool wide;
  final ColorScheme c;
  final GlobalKey topKey, workKey, shippingKey, contactKey;
  final VoidCallback onContact;

  @override
  Widget build(BuildContext context) {
    final muted = TextStyle(color: c.onSurfaceVariant, height: 1.6);
    final side = BorderSide(color: c.outlineVariant);
    final avatarSize = wide ? 134.0 : 90.0;
    return Column(
      key: topKey,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Hi, I’m ${AppData.name}',
                    style: TextStyle(
                      fontSize: wide ? 48 : 34,
                      fontWeight: FontWeight.w700,
                      letterSpacing: -1.5,
                    ),
                  ),
                  Text(
                    AppData.bio,
                    style: muted.copyWith(
                      fontSize: wide ? 20 : 16,
                      height: 1.4,
                    ),
                  ),
                ],
              ),
            ),
            const Gap(24),
            Avatar(avatarSize, c),
          ],
        ),
        const Gap(16),
        Align(
          alignment: Alignment.centerLeft,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
            decoration: BoxDecoration(
              border: Border.fromBorderSide(side),
              borderRadius: BorderRadius.circular(99),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                const PingDot(),
                const SizedBox(width: 8),
                Text(
                  'Egypt · open to remote',
                  style: muted.copyWith(fontSize: 12),
                ),
                const Gap(8),
                const EqBars(),
              ],
            ),
          ),
        ),
        const SizedBox(height: 18),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            FilledButton.icon(
              onPressed: () => LaunchUrl.openLink(MyLinks.cv),
              icon: const Icon(AppIcons.download, size: 18),
              label: const Text('Download CV'),
            ),
            OutlinedButton.icon(
              onPressed: () => LaunchUrl.openLink(MyLinks.github),
              icon: const Icon(AppIcons.github, size: 18),
              label: const Text('Go to my Github'),
            ),
            Tooltip(
              message: 'Message me on WhatsApp',
              child: TextButton(
                onPressed: () => LaunchUrl.openLink(MyLinks.whatsapp),
                child: const Text('Hire me →'),
              ),
            ),
          ],
        ),
        Container(
          margin: const EdgeInsets.only(top: 56),
          padding: const EdgeInsets.all(32),
          decoration: BoxDecoration(
            color: c.surface,
            border: Border.fromBorderSide(side),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Column(
            children: [
              HomeChip('Flutter · Cubit · SQLite · No server', c),
              const SizedBox(height: 16),
              const Text(
                'Meet card.',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 30, fontWeight: FontWeight.w700),
              ),
              const SizedBox(height: 10),
              Text(
                'Digital business cards shared by QR or link. Works offline, no backend.',
                textAlign: TextAlign.center,
                style: muted,
              ),
              const SizedBox(height: 16),
              FilledButton.icon(
                onPressed: () => LaunchUrl.openLink(MyLinks.card),
                icon: const Icon(AppIcons.card),
                label: const Text('Meet my card'),
              ),
            ],
          ),
        ),
        Section('About', Text(AppData.about, style: muted)),
        Section('Training', AppRows(AppData.work, muted), key: workKey),
        Section('Education', AppRows(AppData.education, muted)),
        Section(
          'Skills',
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [for (final s in AppData.skills) HomeChip(s, c)],
          ),
        ),
        Section(
          'What I’m shipping',
          Cards(AppData.projects, side, muted, c),
          key: shippingKey,
        ),
        Section('Open Source', Cards(AppData.openSource, side, muted, c)),
        Section('Achievements', AppRows(AppData.achievements, muted)),
        Section(
          'Let’s talk',
          ContactCards(AppData.contacts, c, muted, side),
          key: contactKey,
        ),
      ],
    );
  }
}

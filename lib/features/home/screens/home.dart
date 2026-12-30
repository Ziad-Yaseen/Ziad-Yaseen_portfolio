import 'package:material_ui/material_ui.dart';
import 'package:phosphor_icons/phosphor_icons.dart';

import '../../../core/components/effects.dart';
import '../../../core/components/smooth_scroll_controller.dart';
import '../../../main.dart';
import '../../dock/dock.dart';
import '../widgets/content.dart';

class Home extends StatefulWidget {
  const Home({super.key});
  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  final top = GlobalKey(),
      talk = GlobalKey(),
      work_ = GlobalKey(),
      shipping = GlobalKey(),
      contact = GlobalKey();
  String answer = '';

  final scroll = SmoothScrollController();

  @override
  void dispose() {
    scroll.dispose();
    super.dispose();
  }

  void go(GlobalKey key) => Scrollable.ensureVisible(
    key.currentContext!,
    duration: const Duration(milliseconds: 500),
    curve: Curves.easeInOut,
  );

  @override
  Widget build(BuildContext context) {
    final c = Theme.of(context).colorScheme;
    final wide = MediaQuery.sizeOf(context).width > 600;

    return Scaffold(
      body: SignalCreature(
        child: Stack(
          children: [
            SingleChildScrollView(
              controller: scroll,
              child: Stack(
                children: [
                  const Positioned(
                    top: 0,
                    left: 0,
                    right: 0,
                    child: FlickeringGrid(),
                  ),
                  Center(
                    child: ConstrainedBox(
                      constraints: const BoxConstraints(maxWidth: 672),
                      child: Padding(
                        padding: const EdgeInsets.fromLTRB(24, 96, 24, 120),
                        child: Content(
                          wide: wide,
                          c: c,
                          topKey: top,
                          workKey: work_,
                          shippingKey: shipping,
                          contactKey: contact,
                          onContact: () => go(contact),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Positioned(
              bottom: 16,
              left: 0,
              right: 0,
              child: Center(
                child: Dock(
                  items: [
                    (PhosphorIconsRegular.house, 'Home', () => go(top)),
                    (
                      PhosphorIconsRegular.graduationCap,
                      'Work',
                      () => go(work_),
                    ),
                    (
                      PhosphorIconsRegular.rocketLaunch,
                      'Projects',
                      () => go(shipping),
                    ),
                    (
                      PhosphorIconsRegular.chatCircleDots,
                      'Email',
                      () => go(contact),
                    ),
                    (
                      Icons.light_mode_outlined,
                      'Theme',
                      () => themeMode.value = themeMode.value == ThemeMode.dark
                          ? ThemeMode.light
                          : ThemeMode.dark,
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

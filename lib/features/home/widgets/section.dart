import 'package:flutter/widgets.dart';
import 'package:gap/gap.dart';

class Section extends StatelessWidget {
  const Section(this.title, this.child, {super.key});
  final String title;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 56),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            title,
            style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w700),
          ),
          const Gap(12),
          child,
        ],
      ),
    );
  }
}

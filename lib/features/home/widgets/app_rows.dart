import 'package:material_ui/material_ui.dart';

import '../../../core/components/network_logo.dart';

class AppRows extends StatelessWidget {
  const AppRows(this.items, this.muted, {super.key});
  final List<(String, String, String, String)> items;
  final TextStyle muted;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        for (final (a, b, d, logo) in items)
          ListTile(
            contentPadding: EdgeInsets.zero,
            leading: NetworkLogo(name: a, url: logo),
            title: Text(a, style: const TextStyle(fontWeight: FontWeight.w600)),
            subtitle: Text(b, style: muted),
            trailing: Text(d, style: muted),
          ),
      ],
    );
  }
}

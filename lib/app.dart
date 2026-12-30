import 'package:material_ui/material_ui.dart';

import 'core/styles/app_themes.dart';
import 'data/data.dart';
import 'features/home/screens/home.dart';
import 'main.dart';

class ZiadYaseenPortfolio extends StatelessWidget {
  const ZiadYaseenPortfolio({super.key});
  @override
  Widget build(BuildContext context) => ValueListenableBuilder(
    valueListenable: themeMode,
    builder: (_, mode, _) => MaterialApp(
      debugShowCheckedModeBanner: false,
      title: '${AppData.name}, Mobile Applications Engineer With Flutter',
      theme: AppThemes.light,
      darkTheme: AppThemes.dark,
      themeMode: mode,
      home: const Home(),
    ),
  );
}

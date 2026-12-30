import 'package:material_ui/material_ui.dart';

import '../core/constants/app_icons.dart';

class AppData {
  static const name = 'Ziad Yaseen';
  static const initials = 'ON';
  static const email = 'ziadyaseen.dev@gmail.com';
  static const bio =
      'Mobile Applications Engineer with flutter. I build Flutter mobile apps, and I like asking one question: how far can an app go without a server?';
  static const about =
      'I’m a Flutter developer and a Computer Science & AI student at SVNU. '
      'I like building apps that work on the user’s phone with no monthly fees. '
      'I’m also a C++ competitive programmer, and I’m open to '
      'Flutter internships and freelance work.';

  static const work = [
    ('GDG', 'Flutter training', 'Now', 'assets/logos/gdg.png'),
    ('NTI', 'Flutter graduate', 'Graduated', 'assets/logos/nti.png'),
    (
      'CS Academy',
      'Flutter MVVM Workshop',
      'Graduated',
      'assets/logos/flutter.png',
    ),
  ];

  static const education = [
    (
      'South Valley National University',
      'B.Sc. Computer Science & AI',
      '2025 to 2029',
      'assets/logos/svnu.png',
    ),
  ];
  static const skills = [
    // Languages
    'Dart',
    'C++',
    'C',
    'Java',
    'Python',
    // Mobile
    'Flutter',
    'BLoC / Cubit',
    'Riverpod',
    'Provider',
    'go_router',
    'Dio',
    'XML',
    // Data & Services
    'SQLite',
    'Firebase',
    'REST APIs',
    // Tools
    'Git',
    'GitHub',
    'GitHub Actions',
    'Android Studio',
    'VS Code',
    'Visual Studio',
    'CLion',
    'IntelliJ IDEA',
    // Design
    'Figma',
    // Operating Systems
    'Linux',
    'Windows',
  ];
  static const projects = [
    (
      'card.',
      'Digital business cards shared by QR or link, no server.',
      'Shipped',
      '',
    ),
    (
      'Aranco',
      'Converts between Arabic and Franco-Arabic as you type.',
      'Shipped',
      'https://apkpure.com/aranco/com.ziadyaseen.aranco',
    ),
    (
      'Ramadan Countdown',
      'Live countdown that follows the Hijri calendar.',
      'Open source',
      'https://github.com/Ziad-Yaseen/ramadan_countdown',
    ),
    (
      'Workspace Booking',
      'Books the college workspace in one tap.',
      'Open source',
      'https://github.com/Ziad-Yaseen/workspace_booking_app',
    ),
    ('cf_companion', 'Codeforces companion app.', 'Flutter', ''),
    (
      'Meals App',
      'Meals app with local storage.',
      'Flutter',
      'https://github.com/Ziad-Yaseen/meals_app',
    ),
    (
      'News Cloud',
      'News reader.',
      'Flutter',
      'https://github.com/Ziad-Yaseen/News_App',
    ),
    (
      'Glass Calculator',
      'Glass-style calculator.',
      'Open source',
      'https://github.com/Ziad-Yaseen/glass_calculator',
    ),
  ];
  static const openSource = [
    (
      'Ramadan Countdown',
      'Live countdown that follows the Hijri calendar.',
      'Flutter',
      'https://github.com/Ziad-Yaseen/ramadan_countdown',
    ),
    (
      'Workspace Booking',
      'Books the college workspace in one tap.',
      'Flutter',
      'https://github.com/Ziad-Yaseen/workspace_booking_app',
    ),
    (
      'Glass Calculator',
      'Glass-style calculator.',
      'Flutter',
      'https://github.com/Ziad-Yaseen/glass_calculator',
    ),
    (
      'Meals App',
      'Meals app with local storage.',
      'Flutter',
      'https://github.com/Ziad-Yaseen/meals_app',
    ),
    (
      'News Cloud',
      'News reader.',
      'Flutter',
      'https://github.com/Ziad-Yaseen/News_App',
    ),
  ];
  static const achievements = [
    (
      '97th place, ICPC ECPC Qualifications',
      '8th in my university',
      '2026',
      'assets/logos/ecpc.png',
    ),
    (
      'Flutter MVVM Workshop',
      'CS Academy · Certificate of Appreciation',
      '2025',
      'assets/logos/svnu.png',
    ),
  ];

  static const contacts = <(IconData, String, String, String)>[
    (AppIcons.gmail, 'Email', email, 'mailto:$email'),
    (
      AppIcons.github,
      'GitHub',
      'Ziad-Yaseen',
      'https://github.com/Ziad-Yaseen',
    ),
    (
      AppIcons.linkedin,
      'LinkedIn',
      'ziad-yaseen',
      'https://www.linkedin.com/in/ziad-yaseen/',
    ),
    (
      AppIcons.whatsapp,
      'WhatsApp',
      '+20 102 256 1590',
      'https://wa.me/201022561590',
    ),
    (
      AppIcons.codeForces,
      'Codeforces',
      'Dark_ZID',
      'https://codeforces.com/profile/Dark_ZID',
    ),
    (
      AppIcons.leetCode,
      'LeetCode',
      'Ziad_Yaseen',
      'https://leetcode.com/Ziad_Yaseen/',
    ),
  ];
}

class MyLinks {
  static const String github = 'https://github.com/Ziad-Yaseen';
  static const String whatsapp = 'https://wa.me/201022561590';
  static const cv =
      'https://raw.githubusercontent.com/Ziad-Yaseen/Ziad-Yaseen/HEAD/Ziad_Yaseen_CV.pdf';
  static const String card =
      'https://cardy-z.vercel.app/#H4sIAAAAAAAAA2WPS0vDQBSF_4qc9TSTB7FmVl2ouCqIKKgUmWRukmkmD5NJQyr-d5mgperuPs7HOecDGUTM0EGg100xgCHfQuBFSwUG4-ZnORA1YNhD4NaM1lJ_cU0HMm1HPRgyhz88bR_BQBCvOGqp5oXyFB02RS218bK2BoOSfXXUKjk77hi60mF-4F_5wToK1xGY28IwvgzixHcSAwGjm4qUbhzGdcOdz2r-iVdAoNC2HNPl7yqsTtlzCJTWdoPgfJomL5cZpW1bLdKhlD3x4OYuuteJ3r9zMNg_gNWV_ZZvnO_bybd22Sfp1cTD3xUcN7ejHVP6D-4-vwAwmiBYfgEAAA';
}

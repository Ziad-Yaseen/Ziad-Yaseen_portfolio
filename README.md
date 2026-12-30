<div align="center">

<img src="assets/me.png" alt="Ziad Yaseen" width="140">

# Ziad Yaseen · Portfolio

**A personal portfolio built entirely with Flutter, designed for the web.**

*Mobile Applications Engineer with Flutter · Computer Science & AI student at SVNU · C++ competitive programmer*

![Flutter](https://img.shields.io/badge/Flutter-Web-02569B?logo=flutter&logoColor=white)
![Dart](https://img.shields.io/badge/Dart-%5E3.14.3-0175C2?logo=dart&logoColor=white)
![State](https://img.shields.io/badge/State-Cubit-5A67D8)

</div>

---

## Table of Contents

- [Overview](#overview)
- [Features](#features)
- [Page Sections](#page-sections)
- [Featured Projects](#featured-projects)
- [Tech Stack](#tech-stack)
- [Project Structure](#project-structure)
- [How It Works](#how-it-works)
- [Getting Started](#getting-started)
- [Customization](#customization)
- [Contact](#contact)
- [Credits](#credits)
- [License](#license)

## Overview

This is the source code of my personal portfolio: a single scrolling page that introduces who I am, what I've trained on, what I'm shipping and how to reach me. It is written in Dart with Flutter, with no backend. All the content lives in one Dart file, so updating the portfolio doesn't require touching the UI code.

The design is intentionally quiet: a narrow, readable column, a neutral black-and-white palette, and a few animated details drawn with Flutter's own painting and animation APIs.

I like building apps that work on the user's phone with no monthly fees, and I like asking one question: **how far can an app go without a server?**

## Features

### Interface

- **Dark and light themes.** Dark by default, switchable from the dock.
- **Floating dock** with shortcuts to Home, Training, Projects and Contact, plus the theme toggle. Icons magnify as the mouse approaches them.
- **Responsive layout.** Content is capped at 672 px, headings and avatar resize on narrow screens, and card grids switch between one and two columns.
- **Smooth mouse-wheel scrolling** through a custom `ScrollController`.
- **Animated jumps** to each section from the dock.

### Motion and details

- **Signal creature.** A small animated wave that follows the pointer, wanders on its own after a few idle seconds, and sends out ripples on click.
- **Flickering grid** behind the header.
- **Ping dot and equalizer bars** next to the availability badge.
- **Reduced-motion support.** The creature, grid, ping dot and equalizer bars stop when the system asks for animations to be disabled.

### Actions

- Download my CV.
- Open my GitHub profile.
- Start a WhatsApp chat with "Hire me".
- Open my digital business card, made with **card.**
- Reach me through email, LinkedIn, Codeforces or LeetCode.

## Page Sections

| Section | What it shows |
|---|---|
| **Header** | Name, short bio, photo, availability badge and main buttons |
| **Meet card.** | Highlight of my digital business card app |
| **About** | Who I am and what I'm looking for |
| **Training** | GDG, NTI and CS Academy |
| **Education** | B.Sc. Computer Science & AI, South Valley National University (2025 to 2029) |
| **Skills** | Languages, mobile, data, tools, design and operating systems |
| **What I'm shipping** | My projects with their status and links |
| **Open Source** | Projects whose code you can read |
| **Achievements** | Competitive programming results and certificates |
| **Let's talk** | Contact cards |

## Featured Projects

| Project | Description | Link |
|---|---|---|
| **card.** | Digital business cards shared by QR or link, no server | Featured on the page |
| **Aranco** | Converts between Arabic and Franco-Arabic as you type | [APKPure](https://apkpure.com/aranco/com.ziadyaseen.aranco) |
| **Ramadan Countdown** | Live countdown that follows the Hijri calendar | [Repository](https://github.com/Ziad-Yaseen/ramadan_countdown) |
| **Workspace Booking** | Books the college workspace in one tap | [Repository](https://github.com/Ziad-Yaseen/workspace_booking_app) |
| **cf_companion** | Codeforces companion app | |
| **Meals App** | Meals app with local storage | [Repository](https://github.com/Ziad-Yaseen/meals_app) |
| **News Cloud** | News reader | [Repository](https://github.com/Ziad-Yaseen/News_App) |
| **Glass Calculator** | Glass-style calculator | [Repository](https://github.com/Ziad-Yaseen/glass_calculator) |

## Tech Stack

| Area | Choice |
|---|---|
| Framework | [Flutter](https://flutter.dev) |
| Language | [Dart](https://dart.dev) |
| UI components | [`material_ui`](https://pub.dev/packages/material_ui) |
| State management | [`flutter_bloc`](https://pub.dev/packages/flutter_bloc) (Cubit) for the dock, `ValueNotifier` for the theme |
| Icons | [`phosphor_icons`](https://pub.dev/packages/phosphor_icons) |
| External links | [`url_launcher`](https://pub.dev/packages/url_launcher) |
| Images | [`cached_network_image`](https://pub.dev/packages/cached_network_image) |
| Spacing | [`gap`](https://pub.dev/packages/gap) |

## Project Structure

```text
lib/
├── main.dart                  # Entry point and theme mode notifier
├── app.dart                   # MaterialApp setup
├── data/
│   └── data.dart              # All portfolio content and links
├── core/
│   ├── components/            # Creature, grid, ping dot, equalizer, logos, scrolling
│   ├── constants/             # App icons
│   ├── helpers/               # URL launcher helper
│   └── styles/                # Light and dark themes
└── features/
    ├── dock/
    │   ├── dock.dart          # Floating navigation dock
    │   └── state/             # DockCubit (pointer position)
    └── home/
        ├── screens/           # Home screen
        └── widgets/           # Sections, cards, rows, chips, avatar

assets/
├── me.png                     # Profile photo
└── logos/                     # Organization logos
```

## How It Works

**Content is separated from UI.** `lib/data/data.dart` holds `AppData` (text, skills, projects, achievements, contacts) and `MyLinks` (main buttons). Widgets only read from it.

**Theme.** A global `ValueNotifier<ThemeMode>` drives `MaterialApp`. Both themes come from one builder in `app_themes.dart`. The choice is not saved between visits.

**Dock.** `DockCubit` stores the horizontal mouse position. Each icon scales according to its distance from the pointer, and returns to normal when the mouse leaves.

**Animations.** The creature is a chain of 16 points updated by a `Ticker` and drawn with a `CustomPainter`. The grid is drawn in batches with `drawRawPoints`. Both are wrapped in `RepaintBoundary` to limit repainting.

**Logos.** `NetworkLogo` loads an asset or a network image, and falls back to a monogram of the name if loading fails.

## Getting Started

### Prerequisites

- A [Flutter SDK](https://docs.flutter.dev/get-started/install) that ships with Dart 3.14.3 or newer
- Google Chrome, or another supported browser
- Git

### Run locally

```bash
git clone https://github.com/Ziad-Yaseen/ziad-yaseen_portfolio.git
cd ziad-yaseen_portfolio
flutter pub get
flutter run -d chrome
```

### Build for production

```bash
flutter build web --release
```

The output is in `build/web`, ready for any static hosting service. If you serve it from a sub-path (for example GitHub Pages), set the base href:

```bash
flutter build web --release --base-href /ziad-yaseen_portfolio/
```

## Customization

Want to use this as a starting point for your own portfolio? Go ahead, and please credit me (see [License](#license)).

1. Edit your name, bio, skills, projects and contacts in `lib/data/data.dart`.
2. Replace `assets/me.png` with your photo.
3. Add your logos to `assets/logos/`.
4. Update the location badge and the **card.** highlight in `lib/features/home/widgets/content.dart`.
5. Change the colors in `lib/core/styles/app_themes.dart`.
6. Set your page title and description in `web/index.html` and `web/manifest.json`.

Please remove my personal information, photo and links before publishing your version.

## Contact

- **Email:** [ziadyaseen.dev@gmail.com](mailto:ziadyaseen.dev@gmail.com)
- **GitHub:** [Ziad-Yaseen](https://github.com/Ziad-Yaseen)
- **LinkedIn:** [ziad-yaseen](https://www.linkedin.com/in/ziad-yaseen/)
- **Codeforces:** [Dark_ZID](https://codeforces.com/profile/Dark_ZID)
- **LeetCode:** [Ziad_Yaseen](https://leetcode.com/Ziad_Yaseen/)

I'm open to Flutter internships and freelance work.

## Credits

The visual design is inspired by [dillionverma/portfolio](https://github.com/dillionverma/portfolio). This version is built with Flutter Web.

## License

**Copyright © 2026 Ziad Yaseen.**

You are free to use, modify and share this code, on one condition: **credit me as the source**. If you copy any of it, keep the [LICENSE](LICENSE) file and add a visible credit such as:

> Based on [ziad-yaseen_portfolio](https://github.com/Ziad-Yaseen/ziad-yaseen_portfolio) by Ziad Yaseen.

If you only took an idea or inspiration from this project, I'd also appreciate a mention.

My photo and personal information are not included in this permission. Third-party packages, names and logos belong to their respective owners.

---

<div align="center">

If you like this project, consider giving it a ⭐

</div>
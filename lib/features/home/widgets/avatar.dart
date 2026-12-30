import 'package:material_ui/material_ui.dart';

class Avatar extends StatelessWidget {
  const Avatar(this.avatarSize, this.c, {super.key});
  final double avatarSize;
  final ColorScheme c;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: avatarSize,
      height: avatarSize,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(color: c.outlineVariant, width: 4),
        gradient: const LinearGradient(
          begin: Alignment.topRight,
          end: Alignment.bottomLeft,
          colors: [Color(0xFF525252), Color(0xFF262626), Color(0xFF0A0A0A)],
        ),
      ),
      child: ClipOval(
        child: Image.asset(
          'assets/me.png',
          width: avatarSize,
          height: avatarSize,
          fit: BoxFit.cover,
        ),
      ),
    );
  }
}

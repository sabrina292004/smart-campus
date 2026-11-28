import 'package:material_ui/material_ui.dart';

/// Shows the network image; falls back to the user's initials when the
/// URL is empty, broken, or still failing to load.
class AvatarWidget extends StatelessWidget {
  final String photoUrl;
  final String name;
  final double radius;

  const AvatarWidget({
    super.key,
    required this.photoUrl,
    required this.name,
    this.radius = 48,
  });

  String get _initials {
    final parts = name.trim().split(RegExp(r'\s+')).where((p) => p.isNotEmpty);
    if (parts.isEmpty) return '?';
    final letters = parts.take(2).map((p) => p[0].toUpperCase()).join();
    return letters;
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final fallback = CircleAvatar(
      radius: radius,
      backgroundColor: scheme.primary,
      child: Text(
        _initials,
        style: TextStyle(
          color: scheme.onPrimary,
          fontSize: radius * 0.7,
          fontWeight: FontWeight.bold,
        ),
      ),
    );

    if (photoUrl.trim().isEmpty) return fallback;

    return ClipOval(
      child: SizedBox(
        width: radius * 2,
        height: radius * 2,
        child: Image.network(
          photoUrl.trim(),
          fit: BoxFit.cover,
          errorBuilder: (context, error, stack) => fallback,
          loadingBuilder: (context, child, progress) =>
              progress == null ? child : const Center(child: CircularProgressIndicator()),
        ),
      ),
    );
  }
}

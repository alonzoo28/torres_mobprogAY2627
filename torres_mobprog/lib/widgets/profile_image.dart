import 'package:flutter/material.dart';

/// Shows a local asset or network image, with a fallback for empty or invalid values.
class ProfileImage extends StatelessWidget {
  const ProfileImage({super.key, this.source, this.fit = BoxFit.cover});

  final String? source;
  final BoxFit fit;

  @override
  Widget build(BuildContext context) {
    final value = source?.trim() ?? '';
    if (value.isEmpty) return const _ImageFallback();
    final isNetwork = value.startsWith('https://') || value.startsWith('http://');
    return isNetwork
        ? Image.network(value, fit: fit, errorBuilder: (_, __, ___) => const _ImageFallback())
        : Image.asset(value, fit: fit, errorBuilder: (_, __, ___) => const _ImageFallback());
  }
}

class _ImageFallback extends StatelessWidget {
  const _ImageFallback();

  @override
  Widget build(BuildContext context) => Container(
        color: const Color(0xFFE5EAF2),
        alignment: Alignment.center,
        child: const Icon(Icons.person, color: Color(0xFF52627A), size: 30),
      );
}

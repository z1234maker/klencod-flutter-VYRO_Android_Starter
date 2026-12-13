import 'package:flutter/material.dart';
import '../theme/vyro_theme.dart';

class VyroAvatar extends StatelessWidget {
  final String? imageUrl;
  final double size;
  final bool online;

  const VyroAvatar({
    super.key,
    this.imageUrl,
    this.size = 42,
    this.online = false,
  });

  @override
  Widget build(BuildContext context) => Stack(
        children: [
          Container(
            width: size,
            height: size,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(
                color: VyroColors.silver.withValues(alpha: .65),
                width: 1.2,
              ),
              image: imageUrl == null
                  ? null
                  : DecorationImage(
                      image: NetworkImage(imageUrl!),
                      fit: BoxFit.cover,
                    ),
              gradient: imageUrl == null
                  ? const LinearGradient(
                      colors: [Color(0xFF777780), Color(0xFF202024)],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    )
                  : null,
            ),
            child: imageUrl == null
                ? Icon(
                    Icons.person,
                    size: size * .55,
                    color: Colors.white70,
                  )
                : null,
          ),
          if (online)
            Positioned(
              right: 0,
              bottom: 0,
              child: Container(
                width: 11,
                height: 11,
                decoration: BoxDecoration(
                  color: const Color(0xFF66C58B),
                  shape: BoxShape.circle,
                  border: Border.all(color: VyroColors.black, width: 2),
                ),
              ),
            ),
        ],
      );
}

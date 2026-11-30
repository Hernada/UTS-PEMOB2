import 'package:flutter/material.dart';

import '../../core/theme/app_theme.dart';
import '../../domain/manhwa.dart';

class ManhwaCard extends StatelessWidget {
  final Manhwa manhwa;
  const ManhwaCard({super.key, required this.manhwa});

  @override
  Widget build(BuildContext context) {
    final ongoing = manhwa.status == ManhwaStatus.ongoing;
    final baseColor =
        AppColors.coverColors[manhwa.id % AppColors.coverColors.length];

    return Card(
      margin: EdgeInsets.zero,
      clipBehavior: Clip.antiAlias,
      color: AppColors.darkGrayDua,
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Stack(
        fit: StackFit.expand,
        children: [
          ColoredBox(color: baseColor),
          Opacity(
            opacity: 0.8,
            child: Image.asset(manhwa.cover, fit: BoxFit.cover),
          ),

          // Panel status
          Positioned(
            top: 10,
            left: 10,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
              decoration: BoxDecoration(
                color: ongoing ? AppColors.beige : AppColors.sage,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text(
                manhwa.status.label,
                style: const TextStyle(
                  fontSize: 10,
                  fontWeight: FontWeight.w700,
                  color: AppColors.darkGray,
                ),
              ),
            ),
          ),

          // Panel rating
          Positioned(
            top: 10,
            right: 10,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 3),
              decoration: BoxDecoration(
                color: AppColors.darkGray.withValues(alpha: 0.85),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(
                    Icons.star_rounded,
                    size: 14,
                    color: AppColors.star,
                  ),
                  const SizedBox(width: 2),
                  Text(
                    manhwa.rating.toStringAsFixed(1),
                    style: const TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w700,
                      color: AppColors.white,
                    ),
                  ),
                ],
              ),
            ),
          ),

          // Panel info judul
          Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            child: Container(
              color: AppColors.darkGray.withValues(alpha: 0.9),
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    manhwa.title,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 14,
                      height: 1.2,
                      fontWeight: FontWeight.w800,
                      color: AppColors.white,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          manhwa.genre,
                          style: const TextStyle(
                            fontSize: 11,
                            color: AppColors.sage,
                          ),
                        ),
                      ),
                      Text(
                        '${manhwa.chapters} ch',
                        style: const TextStyle(
                          fontSize: 11,
                          color: AppColors.sage,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

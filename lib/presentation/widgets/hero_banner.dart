import 'package:flutter/material.dart';

import '../../core/theme/app_theme.dart';

class HeroBanner extends StatelessWidget {
  final int total;
  const HeroBanner({super.key, required this.total});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 130,
      width: double.infinity,
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        color: AppColors.beige,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Stack(
        children: [
          Padding(
            padding: const EdgeInsets.all(AppSpacing.md),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Text(
                        'ManhwaVerse',
                        style: TextStyle(
                          fontSize: 26,
                          fontWeight: FontWeight.w900,
                          color: AppColors.darkGray,
                        ),
                      ),
                      const SizedBox(height: AppSpacing.xs),
                      const Text(
                        'Temukan bacaan favoritmu hari ini',
                        style: TextStyle(
                          color: AppColors.mediumGray,
                          fontSize: 13,
                        ),
                      ),
                      const SizedBox(height: AppSpacing.sm),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: AppColors.darkGray,
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Text(
                          '$total judul tersedia',
                          style: const TextStyle(
                            color: AppColors.beige,
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const Icon(
                  Icons.auto_stories_rounded,
                  size: 64,
                  color: AppColors.darkGray,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

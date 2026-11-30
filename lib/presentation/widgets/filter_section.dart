import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/theme/app_theme.dart';
import '../../domain/manhwa.dart';
import '../providers/manhwa_providers.dart';

class FilterSection extends ConsumerWidget {
  const FilterSection({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final genres = ref.watch(genresProvider);
    final filter = ref.watch(filterProvider);
    final notifier = ref.read(filterProvider.notifier);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          height: 40,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            itemCount: genres.length,
            separatorBuilder: (context, index) =>
                const SizedBox(width: AppSpacing.sm),
            itemBuilder: (context, i) {
              final genre = genres[i];
              return _Pill(
                label: genre,
                selected: filter.genre == genre,
                onTap: () => notifier.setGenre(genre),
              );
            },
          ),
        ),
        const SizedBox(height: AppSpacing.sm),

        // Filter status
        Row(
          children: [
            Expanded(
              child: _Pill(
                label: 'Semua Status',
                selected: filter.status == null,
                onTap: () => notifier.setStatus(null),
              ),
            ),
            const SizedBox(width: AppSpacing.sm),
            for (final s in ManhwaStatus.values) ...[
              Expanded(
                child: _Pill(
                  label: s.label,
                  selected: filter.status == s,
                  onTap: () => notifier.setStatus(s),
                ),
              ),
              if (s != ManhwaStatus.values.last)
                const SizedBox(width: AppSpacing.sm),
            ],
          ],
        ),
      ],
    );
  }
}

class _Pill extends StatelessWidget {
  final String label;
  final bool selected;
  final VoidCallback onTap;

  const _Pill({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        alignment: Alignment.center,
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 9),
        decoration: BoxDecoration(
          color: selected ? AppColors.beige : AppColors.darkGrayDua,
          borderRadius: BorderRadius.circular(24),
          border: Border.all(
            color: selected ? AppColors.beige : AppColors.whiteTransparent,
          ),
        ),
        child: Text(
          label,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w600,
            color: selected ? AppColors.darkGray : AppColors.beige,
          ),
        ),
      ),
    );
  }
}

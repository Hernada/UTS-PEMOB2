import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/theme/app_theme.dart';
import '../providers/manhwa_providers.dart';
import '../widgets/filter_section.dart';
import '../widgets/hero_banner.dart';
import '../widgets/manhwa_card.dart';

class HomePage extends ConsumerWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final items = ref.watch(filteredManhwaProvider);
    final total = ref.watch(manhwaListProvider).length;
    final filter = ref.watch(filterProvider);

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(AppSpacing.md, AppSpacing.md, AppSpacing.md, 0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              HeroBanner(total: total),
              const SizedBox(height: AppSpacing.md),
              const FilterSection(),
              const SizedBox(height: AppSpacing.md),
              Row(
                children: [
                  Expanded(
                    child: Text(
                      'Daftar Manhwa (${items.length})',
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                  ),
                  if (filter.isActive)
                    TextButton.icon(
                      onPressed: () => ref.read(filterProvider.notifier).reset(),
                      icon: const Icon(Icons.refresh_rounded, size: 18),
                      label: const Text('Reset'),
                    ),
                ],
              ),
              const SizedBox(height: AppSpacing.sm),
              Expanded(
                child: items.isEmpty
                    ? const _EmptyState()
                    : GridView.builder(
                        padding: const EdgeInsets.only(bottom: AppSpacing.lg),
                        itemCount: items.length,
                        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          mainAxisSpacing: AppSpacing.md,
                          crossAxisSpacing: AppSpacing.md,
                          childAspectRatio: 0.68,
                        ),
                        itemBuilder: (_, i) => ManhwaCard(manhwa: items[i]),
                      ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _EmptyState extends StatelessWidget {
  const _EmptyState();

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.search_off_rounded, size: 56, color: AppColors.textSecondary.withValues(alpha: 0.6)),
          const SizedBox(height: AppSpacing.sm),
          Text('Tidak ada manhwa yang cocok', style: Theme.of(context).textTheme.bodyMedium),
        ],
      ),
    );
  }
}

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/dummy_manhwa.dart';
import '../../domain/manhwa.dart';

const String allGenres = 'Semua';

/// Sumber data (dummy).
final manhwaListProvider = Provider<List<Manhwa>>((ref) => dummyManhwa);

final genresProvider = Provider<List<String>>((ref) {
  final genres =
      ref.watch(manhwaListProvider).map((e) => e.genre).toSet().toList()
        ..sort();
  return [allGenres, ...genres];
});

class FilterState {
  final String genre;
  final ManhwaStatus? status;

  const FilterState({this.genre = allGenres, this.status});

  bool get isActive => genre != allGenres || status != null;
}

class FilterNotifier extends Notifier<FilterState> {
  @override
  FilterState build() => const FilterState();

  void setGenre(String genre) =>
      state = FilterState(genre: genre, status: state.status);

  void setStatus(ManhwaStatus? status) =>
      state = FilterState(genre: state.genre, status: status);

  void reset() => state = const FilterState();
}

final filterProvider = NotifierProvider<FilterNotifier, FilterState>(
  FilterNotifier.new,
);

/// Hasil akhir setelah filter diterapkan.
final filteredManhwaProvider = Provider<List<Manhwa>>((ref) {
  final filter = ref.watch(filterProvider);
  final all = ref.watch(manhwaListProvider);
  return all.where((m) {
    final genreOk = filter.genre == allGenres || m.genre == filter.genre;
    final statusOk = filter.status == null || m.status == filter.status;
    return genreOk && statusOk;
  }).toList();
});

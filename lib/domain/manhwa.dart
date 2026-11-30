enum ManhwaStatus { ongoing, completed }

extension ManhwaStatusX on ManhwaStatus {
  String get label => switch (this) {
    ManhwaStatus.ongoing => 'Ongoing',
    ManhwaStatus.completed => 'Tamat',
  };
}

class Manhwa {
  final int id;
  final String title;
  final String genre;
  final ManhwaStatus status;
  final double rating;
  final int chapters;
  final String cover;

  const Manhwa({
    required this.id,
    required this.title,
    required this.genre,
    required this.status,
    required this.rating,
    required this.chapters,
    required this.cover,
  });
}

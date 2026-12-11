class BookModel {
  final int id;
  final String title;
  final String author;
  final String description;
  final String coverImage;
  final String genre;
  final double rating;
  final int totalPages;
  final bool isFavorite;

  BookModel({
    required this.id,
    required this.title,
    required this.author,
    required this.description,
    required this.coverImage,
    required this.genre,
    required this.rating,
    required this.totalPages,
    required this.isFavorite,
  });

  factory BookModel.fromJson(Map<String, dynamic> json) {
    return BookModel(
      id: (json['id'] ?? 0).toInt(),
      title: json['title'] ?? '',
      author: json['author'] ?? '',
      description: json['description'] ?? '',
      coverImage: json['coverImage'] ?? '',
      genre: json['genre'] ?? '',
      rating: (json['rating'] ?? 0).toDouble(),
      totalPages: (json['totalPages'] ?? 0).toInt(),
      isFavorite: json['isFavorite'] ?? false,
    );
  }
}

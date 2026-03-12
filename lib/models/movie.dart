class Movie {
  final String title;
  final String year;
  final String genre;
  final String director;
  final String cast;
  final String synopsis;
  final String image;
  final double rating;
  final String wikiUrl;

  bool added;

  Movie({
    required this.title,
    required this.year,
    required this.genre,
    required this.director,
    required this.cast,
    required this.synopsis,
    required this.image,
    required this.rating,
    required this.wikiUrl,
    this.added = false,
  });
}

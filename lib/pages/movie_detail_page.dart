import 'package:flutter/material.dart';
import '../models/movie.dart';
import 'package:url_launcher/url_launcher.dart';

class MovieDetailPage extends StatelessWidget {
  final Movie movie;

  const MovieDetailPage({super.key, required this.movie});

  /// OPEN WIKIPEDIA
  Future<void> openWikipedia() async {

  final Uri url = Uri.parse(movie.wikiUrl);

  await launchUrl(
    url,
    mode: LaunchMode.externalApplication,
  );
}

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Movie Details")),

      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,

          children: [
            /// POSTER
            Image.asset(
              movie.image,
              width: double.infinity,
              height: 500,
              fit: BoxFit.cover,
            ),

            Padding(
              padding: const EdgeInsets.all(16),

              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,

                children: [
                  /// TITLE
                  Text(
                    "${movie.title} (${movie.year})",
                    style: const TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 8),

                  /// DIRECTOR
                  Text(
                    "Directed by ${movie.director}",
                    style: const TextStyle(color: Colors.grey),
                  ),

                  const SizedBox(height: 15),

                  /// SYNOPSIS
                  Text(movie.synopsis),

                  const SizedBox(height: 20),

                  /// GENRE
                  Text("Genre: ${movie.genre}"),

                  /// CAST
                  Text("Cast: ${movie.cast}"),

                  const SizedBox(height: 15),

                  /// RATING
                  Row(
                    children: [
                      const Icon(Icons.star, color: Colors.orange),
                      const SizedBox(width: 5),
                      Text("${movie.rating}/10"),
                    ],
                  ),

                  const SizedBox(height: 25),

                  /// BUTTON WIKIPEDIA
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: openWikipedia,
                      child: const Text("Go to Wikipedia"),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

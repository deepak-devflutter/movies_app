import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../domain/models/movie.dart';
import 'movie_card.dart';

class HorizontalMovieList extends StatelessWidget {
  final List<Movie> movies;

  const HorizontalMovieList({super.key, required this.movies});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 320,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: movies.length,
        itemBuilder: (context, index) {
          return Container(
            width: 200,
            margin: EdgeInsets.only(
              left: index == 0 ? 0 : 12,
              right: index == movies.length - 1 ? 0 : 12,
            ),
            child: MovieCard(movie: movies[index])
                .animate()
                .fadeIn(delay: (index * 100).ms, duration: 400.ms)
                .slideX(begin: 0.2, end: 0),
          );
        },
      ),
    );
  }
}
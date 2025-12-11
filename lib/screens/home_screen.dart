import 'package:flutter/material.dart';
import 'package:peliculas20253/provider/movies_provider.dart';
import 'package:peliculas20253/widgets/card_swiper.dart';
import 'package:peliculas20253/widgets/movie_slider.dart';
import 'package:provider/provider.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final movieProvider = Provider.of<MoviesProvider>(context);
    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        actions: [
          IconButton(onPressed: () {}, icon: const Icon(Icons.search_outlined)),
        ],
        title: const Center(child: Text('Peliculas en cine')),
      ),
      body: Column(
        children: [
          CardSwiper(movies: movieProvider.onDisplayMovies),
          MovieSlider(movies: movieProvider.popularMovies, title: 'Populares'),
        ],
      ),
    );
  }
}

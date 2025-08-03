import 'dart:collection';
import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

@immutable
class Film {
  final int id;
  final String name;
  final String description;
  final bool isFavorite;

  const Film({
    required this.id,
    required this.name,
    required this.description,
    required this.isFavorite,
  });

  Film copy(bool isFavorite) {
    return Film(
      id: id,
      name: name,
      description: description,
      isFavorite: isFavorite,
    );
  }
}

final List<Film> allFilms = [
  const Film(
    id: 1,
    name: 'Pirates of Caribbean',
    description: 'A film by Jack Sparrow',
    isFavorite: false,
  ),
  const Film(
    id: 2,
    name: 'Fast Five',
    description: 'A film by Vin Diesel',
    isFavorite: false,
  ),
  const Film(
    id: 3,
    name: 'Jumanji - Welcome to Jungle',
    description: 'A film by Rock',
    isFavorite: false,
  ),
  const Film(
    id: 4,
    name: 'Sultan',
    description: 'A film by Salman Khan',
    isFavorite: false,
  ),
];

class FilmsNotifier extends StateNotifier<List<Film>> {
  FilmsNotifier() : super(allFilms);

  void update(Film film, bool isFavorite) {
    state = state
        .map(
          (Film thisFilm) => thisFilm.id == film.id
              ? thisFilm.copy(
                  isFavorite,
                )
              : thisFilm,
        )
        .toList();
  }
}

final allFilmProvider = StateNotifierProvider<FilmsNotifier, List<Film>>(
  (_) => FilmsNotifier(),
);

final favoriteFilmsProvider = Provider<Iterable<Film>>(
  (ref) => ref.watch(allFilmProvider).where(
        (Film film) => film.isFavorite,
      ),
);

final notFavoriteFilmsProvider = Provider<Iterable<Film>>(
  (ref) => ref.watch(allFilmProvider).where(
        (Film film) => !film.isFavorite,
      ),
);

enum FavoriteStatusEnum { all, favorite, notFavorite }

// This contains the dropdown state, by default it shows all
final favoriteStatusProvider = StateProvider<FavoriteStatusEnum>((ref) {
  return FavoriteStatusEnum.all;
});

class DisplayFilmsScreen extends ConsumerWidget {
  const DisplayFilmsScreen({super.key});

  @override
  Widget build(BuildContext context, ref) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Films"),
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          const FilmStatus(),
          Expanded(
            child: Consumer(
              builder: (context, ref, child) {
                final FavoriteStatusEnum selectedStatus = ref.watch(favoriteStatusProvider);

                switch (selectedStatus) {
                  case FavoriteStatusEnum.all:
                    return FilmListWidget(provider: allFilmProvider);
                  case FavoriteStatusEnum.favorite:
                    return FilmListWidget(provider: favoriteFilmsProvider);
                  case FavoriteStatusEnum.notFavorite:
                    return FilmListWidget(provider: notFavoriteFilmsProvider);
                }
              },
            ),
          ),
        ],
      ),
    );
  }
}

class FilmStatus extends ConsumerWidget {
  const FilmStatus({super.key});

  @override
  Widget build(BuildContext context, ref) {
    final FavoriteStatusEnum selectedFilmStatus = ref.watch(favoriteStatusProvider);
    return DropdownButton<FavoriteStatusEnum>(
      alignment: AlignmentDirectional.center,
      value: selectedFilmStatus,
      items: FavoriteStatusEnum.values.map(
        (FavoriteStatusEnum e) {
          return DropdownMenuItem(
            value: e,
            child: Text(e.name),
          );
        },
      ).toList(),
      onChanged: (FavoriteStatusEnum? value) {
        ref.read(favoriteStatusProvider.notifier).state = value!;
      },
    );
  }
}

class FilmListWidget extends ConsumerWidget {
  final ProviderBase<Iterable<Film>> provider;

  const FilmListWidget({super.key, required this.provider});

  @override
  Widget build(BuildContext context, ref) {
    final Iterable<Film> films = ref.watch(provider);
    return ListView.builder(
      itemCount: films.length,
      itemBuilder: (context, index) {
        final film = films.elementAt(index);

        Icon icon =
            film.isFavorite ? const Icon(Icons.favorite) : const Icon(Icons.favorite_border);

        return ListTile(
          title: Text(film.name),
          subtitle: Text(film.description),
          trailing: icon,
          onTap: () {
            ref.read(allFilmProvider.notifier).update(film, !film.isFavorite);
          },
        );
      },
    );
  }
}

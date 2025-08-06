import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../bloc/favorites_bloc.dart';
import '../bloc/favorites_event.dart';
import '../bloc/favorites_state.dart';
import '../data/data_routes.dart';
import '../data/models/favorite_route.dart';

class AllRoutesPage extends StatelessWidget {
  const AllRoutesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<FavoritesBloc, FavoritesState>(
      builder: (context, state) {
        List<FavoriteRoute> currentFavorites = [];
        if (state is FavoritesLoaded) {
          currentFavorites = state.favorites;
        }
        return ListView.builder(
          itemCount: dataRoutes.length,
          itemBuilder: (context, index) {
            final route = dataRoutes[index];
            final isFavorite = currentFavorites.any(
              (r) => r.name == route.name,
            );
            return Card(
              margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
              child: ListTile(
                title: Text(route.name),
                subtitle: Text('المواعيد: ${route.times.join(", ")}'),
                trailing: IconButton(
                  icon: AnimatedSwitcher(
                    duration: const Duration(milliseconds: 300),
                    transitionBuilder: (child, animation) =>
                        ScaleTransition(scale: animation, child: child),
                    child: Icon(
                      isFavorite ? Icons.favorite : Icons.favorite_border,
                      color: isFavorite ? Colors.red : Colors.grey,
                      key: ValueKey(isFavorite),
                    ),
                  ),
                  onPressed: () {
                    context.read<FavoritesBloc>().add(
                      isFavorite
                          ? RemoveFavoriteEvent(route)
                          : AddFavoriteEvent(route),
                    );
                  },
                ),
              ),
            );
          },
        );
      },
    );
  }
}

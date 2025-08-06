import 'package:flutter_bloc/flutter_bloc.dart';
import '../data/models/favorite_route.dart';
import 'favorites_event.dart';
import 'favorites_state.dart';

class FavoritesBloc extends Bloc<FavoritesEvent, FavoritesState> {
  FavoritesBloc() : super(FavoritesLoading()) {
    on<LoadFavoritesEvent>((event, emit) {
      emit(FavoritesLoaded([]));
    });

    on<AddFavoriteEvent>((event, emit) {
      if (state is FavoritesLoaded) {
        final updated = List<FavoriteRoute>.from(
          (state as FavoritesLoaded).favorites,
        )..add(event.route);
        emit(FavoritesLoaded(updated));
      }
    });

    on<RemoveFavoriteEvent>((event, emit) {
      if (state is FavoritesLoaded) {
        final updated = (state as FavoritesLoaded).favorites
            .where((r) => r.name != event.route.name)
            .toList();
        emit(FavoritesLoaded(updated));
      }
    });

    on<UpdateFavoriteReservationEvent>((event, emit) {
      if (state is FavoritesLoaded) {
        final updated = (state as FavoritesLoaded).favorites.map((r) {
          if (r.name == event.route.name) {
            return event.route;
          }
          return r;
        }).toList();
        emit(FavoritesLoaded(updated));
      }
    });
  }
}

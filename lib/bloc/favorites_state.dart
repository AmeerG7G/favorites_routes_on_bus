import '../data/models/favorite_route.dart';

abstract class FavoritesState {}

class FavoritesLoading extends FavoritesState {}

class FavoritesLoaded extends FavoritesState {
  final List<FavoriteRoute> favorites;
  FavoritesLoaded(this.favorites);
}

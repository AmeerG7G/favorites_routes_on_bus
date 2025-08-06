import '../data/models/favorite_route.dart';

abstract class FavoritesEvent {}

class LoadFavoritesEvent extends FavoritesEvent {}

class AddFavoriteEvent extends FavoritesEvent {
  final FavoriteRoute route;
  AddFavoriteEvent(this.route);
}

class RemoveFavoriteEvent extends FavoritesEvent {
  final FavoriteRoute route;
  RemoveFavoriteEvent(this.route);
}

class UpdateFavoriteReservationEvent extends FavoritesEvent {
  final FavoriteRoute route;
  UpdateFavoriteReservationEvent(this.route);
}

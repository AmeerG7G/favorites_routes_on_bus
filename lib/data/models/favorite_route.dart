import 'package:equatable/equatable.dart';

class FavoriteRoute extends Equatable {
  final String name;
  final List<String> times;
  final String? reservedTime;

  const FavoriteRoute({
    required this.name,
    required this.times,
    this.reservedTime,
  });

  FavoriteRoute copyWith({String? reservedTime}) {
    return FavoriteRoute(
      name: name,
      times: times,
      reservedTime: reservedTime ?? this.reservedTime,
    );
  }

  Map<String, dynamic> toMap() {
    return {'name': name, 'times': times, 'reservedTime': reservedTime};
  }

  factory FavoriteRoute.fromMap(Map<String, dynamic> map) {
    return FavoriteRoute(
      name: map['name'],
      times: List<String>.from(map['times']),
      reservedTime: map['reservedTime'],
    );
  }

  @override
  List<Object?> get props => [name, times, reservedTime];
}

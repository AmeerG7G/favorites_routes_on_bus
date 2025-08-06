import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../bloc/favorites_bloc.dart';
import '../bloc/favorites_event.dart';
import '../bloc/favorites_state.dart';

class FavoriteRoutesPage extends StatefulWidget {
  const FavoriteRoutesPage({super.key});

  @override
  State<FavoriteRoutesPage> createState() => _FavoriteRoutesPageState();
}

class _FavoriteRoutesPageState extends State<FavoriteRoutesPage> {
  final Map<String, String> selectedTimes = {};
  String searchQuery = '';

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<FavoritesBloc, FavoritesState>(
      builder: (context, state) {
        if (state is FavoritesLoaded) {
          final favorites = state.favorites
              .where(
                (route) =>
                    route.name.contains(searchQuery) ||
                    searchQuery.trim().isEmpty,
              )
              .toList();

          return Column(
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 8,
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: TextField(
                        decoration: const InputDecoration(
                          hintText: 'البحث',
                          border: OutlineInputBorder(),
                          isDense: true,
                        ),
                        onChanged: (value) {
                          setState(() {
                            searchQuery = value;
                          });
                        },
                      ),
                    ),
                    const SizedBox(width: 8),
                    ElevatedButton(
                      onPressed: () {
                        for (var route in state.favorites) {
                          context.read<FavoritesBloc>().add(
                            RemoveFavoriteEvent(route),
                          );
                        }
                      },
                      child: const Text('افراغ'),
                    ),
                  ],
                ),
              ),
              Expanded(
                child: favorites.isEmpty
                    ? const Center(child: Text("لا توجد طرق مفضلة بعد"))
                    : ListView.builder(
                        itemCount: favorites.length,
                        itemBuilder: (context, index) {
                          final route = favorites[index];
                          final selectedTime = selectedTimes[route.name];

                          return Card(
                            margin: const EdgeInsets.symmetric(
                              horizontal: 10,
                              vertical: 6,
                            ),
                            child: Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    route.name,
                                    style: const TextStyle(
                                      fontSize: 18,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  const SizedBox(height: 6),
                                  Text(
                                    "المواعيد المتاحة: ${route.times.join(", ")}",
                                  ),
                                  if (route.reservedTime != null)
                                    Text(
                                      "وقت الحجز الحالي: ${route.reservedTime}",
                                      style: const TextStyle(
                                        color: Colors.green,
                                      ),
                                    ),
                                  const SizedBox(height: 8),
                                  DropdownButton<String>(
                                    hint: const Text("اختر وقت الحجز"),
                                    value: selectedTime,
                                    isExpanded: true,
                                    items: route.times.map((time) {
                                      return DropdownMenuItem<String>(
                                        value: time,
                                        child: Text(time),
                                      );
                                    }).toList(),
                                    onChanged: (value) {
                                      setState(() {
                                        selectedTimes[route.name] = value!;
                                      });
                                    },
                                  ),
                                  const SizedBox(height: 8),
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.end,
                                    children: [
                                      IconButton(
                                        icon: const Icon(Icons.delete),
                                        onPressed: () {
                                          context.read<FavoritesBloc>().add(
                                            RemoveFavoriteEvent(route),
                                          );
                                        },
                                      ),
                                      ElevatedButton(
                                        onPressed: selectedTime == null
                                            ? null
                                            : () {
                                                final reservedRoute = route
                                                    .copyWith(
                                                      reservedTime:
                                                          selectedTime,
                                                    );
                                                context.read<FavoritesBloc>().add(
                                                  UpdateFavoriteReservationEvent(
                                                    reservedRoute,
                                                  ),
                                                );
                                                ScaffoldMessenger.of(
                                                  context,
                                                ).showSnackBar(
                                                  SnackBar(
                                                    content: Text(
                                                      'تم الحجز لـ ${route.name} عند $selectedTime',
                                                    ),
                                                  ),
                                                );
                                              },
                                        child: const Text("احجز الان"),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          );
                        },
                      ),
              ),
            ],
          );
        }
        return const Center(child: Text("حدث خطأ أثناء تحميل الطرق المفضلة"));
      },
    );
  }
}

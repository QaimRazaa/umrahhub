import 'package:flutter_riverpod/legacy.dart';

final departureCityProvider = StateProvider<String?>((ref) => null);
final departureDateProvider = StateProvider<String?>((ref) => null);
final cabinClassProvider = StateProvider<String>((ref) => 'Economy');

final adultsProvider = StateProvider<int>((ref) => 2);
final childrenProvider = StateProvider<int>((ref) => 0);
final infantsProvider = StateProvider<int>((ref) => 0);

final nightsProvider = StateProvider<int>((ref) => 2);

final roomTypeProvider = StateProvider<String?>((ref) => 'Double Room');

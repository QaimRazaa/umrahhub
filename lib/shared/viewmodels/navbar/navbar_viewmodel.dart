import 'package:flutter/material.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:umrahhub/features/main/view/home/home_screen.dart';

final navigationProvider = StateNotifierProvider<NavigationNotifier, int>((
  ref,
) {
  return NavigationNotifier();
});

class NavigationNotifier extends StateNotifier<int> {
  NavigationNotifier() : super(2);

  Widget getScreen(int index) {
    switch (index) {
      case 0:
        return const _PlaceholderScreen(label: 'Packages');
      case 1:
        return const _PlaceholderScreen(label: 'Bookings');
      case 2:
        return const HomeScreen();
      case 3:
        return const _PlaceholderScreen(label: 'Guide');
      case 4:
        return const _PlaceholderScreen(label: 'Profile');
      default:
        return const HomeScreen();
    }
  }

  void updateIndex(int index) => state = index;
}

class _PlaceholderScreen extends StatelessWidget {
  final String label;
  const _PlaceholderScreen({required this.label});

  @override
  Widget build(BuildContext context) {
    return Center(child: Text(label));
  }
}

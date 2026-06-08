import 'package:flutter_riverpod/legacy.dart';

final expandableItemProvider = StateProvider.family<bool, String>(
  (ref, id) => false,
);

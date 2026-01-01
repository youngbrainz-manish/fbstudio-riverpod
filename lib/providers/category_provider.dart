import 'package:flutter_riverpod/flutter_riverpod.dart';

class SelectedCategoryNotifier extends Notifier<String> {
  @override
  String build() {
    return 'All'; // Initial state
  }

  void selectCategory(String category) {
    state = category;
  }
}

final selectedCategoryProvider =
    NotifierProvider<SelectedCategoryNotifier, String>(() {
      return SelectedCategoryNotifier();
    });

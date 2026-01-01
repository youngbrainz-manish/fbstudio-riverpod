
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:myapp/models/article.dart';
import 'package:myapp/providers/api_provider.dart';
import 'package:myapp/providers/category_provider.dart';

final articlesProvider = FutureProvider<List<Article>>((ref) async {
  final apiService = ref.watch(apiServiceProvider);
  // Watch the StateNotifierProvider to get the current category
  final selectedCategory = ref.watch(selectedCategoryProvider);
  final response = await apiService.getTopHeadlines(category: selectedCategory);

  if (response.statusCode == 200) {
    final articles = (response.data['articles'] as List)
        .map((article) => Article.fromJson(article))
        .toList();
    return articles;
  } else {
    throw Exception('Failed to load articles');
  }
});

import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:hive/hive.dart';
import '../model/post.dart';

class PostRepository {
  final postsBox = Hive.box<Post>('postsBox');

  Future<List<Post>> getPosts({bool forceRefresh = false}) async {
    // Если в Hive уже есть данные и не нужно принудительно обновлять
    if (!forceRefresh && postsBox.isNotEmpty) {
      return postsBox.values.toList();
    }

    try {
      final response = await http.get(
        Uri.parse("https://jsonplaceholder.typicode.com/posts"),
        headers: {"Accept": "application/json"},
      );

      if (response.statusCode == 200) {
        final List<dynamic> jsonList = jsonDecode(response.body);
        final posts = jsonList.map((json) => Post.fromJson(json)).toList();

        // Сохраняем в Hive
        await postsBox.clear();
        await postsBox.addAll(posts);

        return posts;
      } else {
        throw Exception('Ошибка при загрузке постов: ${response.statusCode}');
      }
    } catch (e) {
      // Если сеть недоступна и есть данные в Hive
      if (postsBox.isNotEmpty) {
        return postsBox.values.toList();
      } else {
        throw Exception('Нет данных ни в сети, ни в кэше: $e');
      }
    }
  }
}
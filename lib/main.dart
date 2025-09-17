import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:hw7/ui/screen/posts_page.dart';
import 'model/post.dart';
import 'repository/post_repository.dart';

void main() async {
  // Инициализация Hive
  await Hive.initFlutter();
  Hive.registerAdapter(PostAdapter());
  await Hive.openBox<Post>('postsBox');

  // Создаём репозиторий
  final postRepository = PostRepository();

  // Запускаем приложение
  runApp(MyApp(postRepository: postRepository));
}

class MyApp extends StatelessWidget {
  final PostRepository postRepository;

  const MyApp({super.key, required this.postRepository});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Popop App',
      home: PostsPage(postRepository: postRepository),
    );
  }
}
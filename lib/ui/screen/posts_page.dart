import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../block/post_bloc.dart';
import '../../block/post_event.dart';
import '../../block/post_state.dart';
import '../../repository/post_repository.dart';
import '../../core/app_colors.dart';
import '../../core/app_text_styles.dart';
import '../../core/app_dimensions.dart';

class PostsPage extends StatelessWidget {
  final PostRepository postRepository;
  const PostsPage({required this.postRepository, super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => PostBloc(postRepository)..add(FetchPosts()),
      child: Scaffold(
        backgroundColor: AppColors.background,
        appBar: AppBar(
          backgroundColor: AppColors.primary,
          title: const Text(
            'Posts',
            style: AppTextStyles.title,
          ),
        ),
        body: BlocBuilder<PostBloc, PostState>(
          builder: (context, state) {
            if (state is PostLoading) {
              return const Center(child: CircularProgressIndicator());
            } else if (state is PostLoaded) {
              return ListView.builder(
                padding: const EdgeInsets.all(AppDimensions.paddingMedium),
                itemCount: state.posts.length,
                itemBuilder: (context, index) {
                  final post = state.posts[index];
                  return Container(
                    margin: const EdgeInsets.only(bottom: AppDimensions.paddingMedium),
                    padding: const EdgeInsets.all(AppDimensions.paddingMedium),
                    decoration: BoxDecoration(
                      color: AppColors.background,
                      borderRadius: BorderRadius.circular(AppDimensions.borderRadius),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.05),
                          blurRadius: 4,
                          spreadRadius: 2,
                        ),
                      ],
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(post.title, style: AppTextStyles.title),
                        const SizedBox(height: AppDimensions.paddingSmall),
                        Text(post.body, style: AppTextStyles.subtitle),
                      ],
                    ),
                  );
                },
              );
            } else if (state is PostError) {
              return Center(
                child: Text(
                  'Ошибка: ${state.message}',
                  style: AppTextStyles.subtitle.copyWith(color: Colors.red),
                ),
              );
            } else {
              return const Center(
                child: Text(
                  'Начните загрузку',
                  style: AppTextStyles.subtitle,
                ),
              );
            }
          },
        ),
      ),
    );
  }
}


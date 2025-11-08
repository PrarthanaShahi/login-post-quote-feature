import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:internshipproject/features/posts/domain/comments_model.dart';
import 'package:internshipproject/features/posts/domain/posts_model.dart';
import 'package:internshipproject/features/posts/presentation/provider/post_dependency_provider.dart';


final postProvider = FutureProvider.autoDispose<PostsModel>((ref) async {
  return await ref.read(postRepoProvider).fetchPost();
});

final commentsProvider = FutureProvider.autoDispose.family<CommentsModel, int>((
  ref,
  id,
) async {
  return await ref.read(postRepoProvider).fetchCommentOfPost(id: id);
});

final singlePostProvider = FutureProvider.autoDispose.family<Post, int>((ref, id) async {
  return await ref.read(postRepoProvider).fetchOnePost(id: id);
});

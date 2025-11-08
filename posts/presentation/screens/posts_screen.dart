import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:internshipproject/features/posts/domain/posts_model.dart';
import 'package:internshipproject/features/posts/presentation/provider/post_providers.dart';
import 'package:internshipproject/features/posts/presentation/screens/post_detail_screen.dart';
import 'package:internshipproject/features/quotes/presentation/screens/quotes_screen.dart';
import 'package:internshipproject/features/quotes/presentation/providers/quote_providers.dart';


final Post myPost = Post(
  id: 1,
  title: "His mother had always taught him, so he listened and learned diligently",
  body:
      "His mother had always taught him not to ever think of himself as better than others. He'd tried to live by this motto. He never looked down on those who were less fortunate or who had less money than him. But the stupidity of the group of people he was talking to made him change his mind.",
  tags: const ["history", "american", "crime"],
  reactions: Reactions(likes: 192, dislikes: 25),
  views: 305,
  userId: 121,
);

class PostsScreen extends ConsumerStatefulWidget {
  const PostsScreen({super.key});

  @override
  ConsumerState<PostsScreen> createState() => _PostsScreenState();
}

class _PostsScreenState extends ConsumerState<PostsScreen> {
  int _selectedIndex = 0;

  final List<Widget> _widgetOptions = <Widget>[
    const _PostListBody(),
    const QuotesScreen(),
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          _selectedIndex == 0 ? "Posts Feed" : "Quotes",
          style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.black),
        ),
        backgroundColor: Colors.black.withOpacity(0.05),
        elevation: 0.5,
      ),
      body: Center(
        child: _widgetOptions.elementAt(_selectedIndex),
      ),
      bottomNavigationBar: BottomNavigationBar(
        items: const <BottomNavigationBarItem>[
          BottomNavigationBarItem(
            icon: Icon(Icons.article),
            label: 'Post',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.format_quote),
            label: 'Quote',
          ),
        ],
        currentIndex: _selectedIndex,
        selectedItemColor: Colors.black,
        unselectedItemColor: Colors.grey,
        onTap: _onItemTapped,
      ),
    );
  }
}

class _PostListBody extends ConsumerWidget {
  const _PostListBody();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final postAsync = ref.watch(postProvider);

    Future<void> onRefresh() async {
      ref.invalidate(postProvider);
      ref.invalidate(randomQuoteProvider);
      await Future.wait([
        ref.read(postProvider.future),
        ref.read(randomQuoteProvider.future),
      ]);
    }

    return RefreshIndicator(
      onRefresh: onRefresh,
      child: postAsync.when(
        data: (data) {
          return ListView.separated(
            padding: EdgeInsets.zero,
            itemCount: data.posts.length + 1,
            separatorBuilder: (context, index) => const SizedBox(height: 10),
            itemBuilder: (context, index) {
              if (index == 0) {
                return const _RandomQuoteCard();
              }
              final post = data.posts[index - 1];
              return PostBox(post: post);
            },
          );
        },
        error: (error, stackTrace) => Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text("$error"),
            ElevatedButton(
              onPressed: () => onRefresh(),
              child: const Text("Retry"),
            ),
          ],
        ),
        loading: () => const Center(child: CircularProgressIndicator()),
      ),
    );
  }
}

class _RandomQuoteCard extends ConsumerWidget {
  const _RandomQuoteCard();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final quoteAsync = ref.watch(randomQuoteProvider);

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
      child: Card(
        elevation: 4,
        color: Colors.grey.shade50, 
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: quoteAsync.when(
            data: (quote) => Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  "Quote of the Moment:",
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: Colors.black, 
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  '"${quote.quote}"',
                  style: const TextStyle(
                    fontSize: 16,
                    fontStyle: FontStyle.italic,
                    color: Colors.black87,
                  ),
                ),
                const SizedBox(height: 4),
                Align(
                  alignment: Alignment.centerRight,
                  child: Text(
                    '— ${quote.author}',
                    style: const TextStyle(
                        fontSize: 14, fontStyle: FontStyle.italic),
                  ),
                ),
              ],
            ),
            loading: () => const Center(child: LinearProgressIndicator()),
            error: (e, s) => const Text("Failed to load quote."),
          ),
        ),
      ),
    );
  }
}

class PostBox extends StatelessWidget {
  final Post post;
  const PostBox({super.key, required this.post});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => PostDetailScreen(post: post)),
        );
      },
      child: buildPostCard(post),
    );
  }

  Widget buildActionButton({
    required IconData icon,
    required int count,
    required Color color,
  }) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 25, color: color),
        const SizedBox(width: 6),
        Text('$count', style: TextStyle(color: color, fontSize: 13)),
      ],
    );
  }

  Widget buildPostCard(Post post) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                const CircleAvatar(
                  radius: 20,
                  backgroundColor: Colors.black,
                  child: Icon(Icons.person, color: Colors.white, size: 24),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        post.title,
                        style: const TextStyle(
                            fontWeight: FontWeight.bold, fontSize: 16),
                      ),
                      Text(
                        'User ID: ${post.userId}',
                        style: const TextStyle(color: Colors.grey, fontSize: 13),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Text(
              post.body,
              style: const TextStyle(fontSize: 16, color: Colors.black87),
            ),
            const SizedBox(height: 12),
            Wrap(
              spacing: 8.0,
              runSpacing: 4.0,
              children: post.tags
                  .map((tag) => Chip(
                        label: Text('#$tag',
                            style: const TextStyle(
                                fontSize: 12, color: Colors.blue)),
                        backgroundColor: Colors.blue.withOpacity(0.1),
                        padding: const EdgeInsets.symmetric(
                            horizontal: 4.0, vertical: 2.0),
                      ))
                  .toList(),
            ),
            const Divider(height: 24, thickness: 0.5),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                buildActionButton(
                    icon: Icons.thumb_up_outlined,
                    count: post.reactions.likes,
                    color: Colors.green),
                buildActionButton(
                    icon: Icons.thumb_down_outlined,
                    count: post.reactions.dislikes,
                    color: Colors.red),
                buildActionButton(
                    icon: Icons.remove_red_eye_outlined,
                    count: post.views,
                    color: Colors.blueGrey),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

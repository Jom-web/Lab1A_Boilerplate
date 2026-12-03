import 'package:material_ui/material_ui.dart';
import '../widgets/newsfeed_card.dart';

// The newsfeed: a dynamic list of 10 posts, each with its own values,
// author name, date, text, likes, avatar, and optional image.

class Post {
  Post({
    required this.authorName,
    required this.date,
    required this.text,
    required this.likes,
    this.imageAsset,
    this.avatarAsset,
  });

  final String authorName;
  final String date;
  final String text;
  int likes;
  final String? imageAsset;
  final String? avatarAsset;
}

class NewsFeedScreen extends StatefulWidget {
  const NewsFeedScreen({super.key});

  @override
  State<NewsFeedScreen> createState() => _NewsFeedScreenState();
}

class _NewsFeedScreenState extends State<NewsFeedScreen> {
  final List<Post> _posts = [
    Post(
      authorName: 'John Ronald S. Despogado',
      date: 'October 14, 2024',
      text: 'Hello Kumusta Kayo! Excited to share our new Facebook social media app updates.',
      likes: 124,
      imageAsset: 'assets/images/download.jpg',
      avatarAsset: 'assets/Ibrahim.jpg',
    ),
    Post(
      authorName: 'Dave Calleja',
      date: 'June 30, 2024',
      text: 'Kicking off the holiday season! Hope everyone is having a wonderful day.',
      likes: 89,
      imageAsset: 'assets/images/post_image.png',
      avatarAsset: 'assets/Micheal.jpg',
    ),
    Post(
      authorName: 'Maria Santos',
      date: 'October 13, 2024',
      text: 'Just finished building my first Flutter project. Loving Jetpack Compose and Flutter UI development!',
      likes: 56,
      imageAsset: null,
      avatarAsset: null,
    ),
    Post(
      authorName: 'Alex Mercer',
      date: 'October 12, 2024',
      text: 'Beautiful sunset view after a long day of coding. 🌅',
      likes: 210,
      imageAsset: 'assets/images/download.jpg',
      avatarAsset: 'assets/Ibrahim.jpg',
    ),
    Post(
      authorName: 'Sophia Ramos',
      date: 'October 10, 2024',
      text: 'Coffee and code on a quiet Sunday morning. ☕💻 What is everyone building today?',
      likes: 45,
      imageAsset: null,
      avatarAsset: null,
    ),
    Post(
      authorName: 'Liam Cruz',
      date: 'October 8, 2024',
      text: 'Great team collaboration session today! Excited for what is coming next.',
      likes: 78,
      imageAsset: null,
      avatarAsset: 'assets/Micheal.jpg',
    ),
    Post(
      authorName: 'Emma Watson',
      date: 'October 5, 2024',
      text: 'Mobile app design is all about user experience, smooth animations, and clean code architecture.',
      likes: 132,
      imageAsset: 'assets/images/post_image.png',
      avatarAsset: null,
    ),
    Post(
      authorName: 'Carlos Mendoza',
      date: 'September 28, 2024',
      text: 'Happy weekend everyone! Make sure to take breaks and recharge.',
      likes: 95,
      imageAsset: null,
      avatarAsset: 'assets/Ibrahim.jpg',
    ),
    Post(
      authorName: 'Grace Hopper',
      date: 'September 20, 2024',
      text: 'The most dangerous phrase in the language is, "We\'ve always done it this way."',
      likes: 340,
      imageAsset: null,
      avatarAsset: null,
    ),
    Post(
      authorName: 'Daniel Padilla',
      date: 'September 15, 2024',
      text: 'Checkout our latest project release notes on GitHub!',
      likes: 188,
      imageAsset: 'assets/images/download.jpg',
      avatarAsset: 'assets/Micheal.jpg',
    ),
  ];

  void _likePost(int index) {
    setState(() {
      _posts[index].likes += 1;
    });
  }

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: _posts.length,
      itemBuilder: (context, index) {
        final post = _posts[index];
        return NewsFeedCard(
          authorName: post.authorName,
          date: post.date,
          text: post.text,
          likes: post.likes,
          imageAsset: post.imageAsset,
          avatarAsset: post.avatarAsset,
          onLike: () => _likePost(index),
        );
      },
    );
  }
}

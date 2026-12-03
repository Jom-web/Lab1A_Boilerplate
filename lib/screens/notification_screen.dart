import 'package:material_ui/material_ui.dart' hide Notification;
import '../widgets/notification.dart';

// Notification screen displaying a dynamic list of 20 notifications built with ListView.builder.

class NotificationScreen extends StatefulWidget {
  const NotificationScreen({super.key});

  @override
  State<NotificationScreen> createState() => _NotificationScreenState();
}

class _NotificationScreenState extends State<NotificationScreen> {
  final List<Map<String, String>> _notifications = [
    {
      'name': 'Dave Calleja',
      'posted': 'Posted: Post',
      'description': 'Kicking off the holiday season!',
      'avatarAsset': 'assets/Micheal.jpg',
      'time': '2m ago',
    },
    {
      'name': 'John Ronald S. Despogado',
      'posted': 'Posted: Post',
      'description': 'Hello Kumusta Kayo! Excited to share our new app updates.',
      'avatarAsset': 'assets/Ibrahim.jpg',
      'time': '15m ago',
    },
    {
      'name': 'Maria Santos',
      'posted': 'Posted: Post',
      'description': 'Just finished building my first Flutter project.',
      'avatarAsset': '',
      'time': '1h ago',
    },
    {
      'name': 'Alex Mercer',
      'posted': 'Posted: Post',
      'description': 'Beautiful sunset view after a long day of coding. 🌅',
      'avatarAsset': 'assets/Ibrahim.jpg',
      'time': '3h ago',
    },
    {
      'name': 'Sophia Ramos',
      'posted': 'Posted: Post',
      'description': 'Coffee and code on a quiet Sunday morning. ☕💻',
      'avatarAsset': '',
      'time': '5h ago',
    },
    {
      'name': 'Liam Cruz',
      'posted': 'Posted: Post',
      'description': 'Great team collaboration session today!',
      'avatarAsset': 'assets/Micheal.jpg',
      'time': '8h ago',
    },
    {
      'name': 'Emma Watson',
      'posted': 'Posted: Post',
      'description': 'Mobile app design is all about user experience.',
      'avatarAsset': '',
      'time': '12h ago',
    },
    {
      'name': 'Carlos Mendoza',
      'posted': 'Posted: Post',
      'description': 'Happy weekend everyone! Make sure to take breaks.',
      'avatarAsset': 'assets/Ibrahim.jpg',
      'time': '1d ago',
    },
    {
      'name': 'Grace Hopper',
      'posted': 'Posted: Post',
      'description': 'The most dangerous phrase in the language is, "We\'ve always done it this way."',
      'avatarAsset': '',
      'time': '2d ago',
    },
    {
      'name': 'Daniel Padilla',
      'posted': 'Posted: Post',
      'description': 'Checkout our latest project release notes on GitHub!',
      'avatarAsset': 'assets/Micheal.jpg',
      'time': '3d ago',
    },
    {
      'name': 'Sarah Jenkins',
      'posted': 'Posted: Post',
      'description': 'Exploring Flutter ScreenUtil for responsive mobile layouts.',
      'avatarAsset': '',
      'time': '4d ago',
    },
    {
      'name': 'Michael Brown',
      'posted': 'Posted: Post',
      'description': 'Shared a new demo video in Mobile Programming class.',
      'avatarAsset': 'assets/Micheal.jpg',
      'time': '5d ago',
    },
    {
      'name': 'Jessica Alba',
      'posted': 'Posted: Post',
      'description': 'Liked your recent comment on the newsfeed.',
      'avatarAsset': '',
      'time': '6d ago',
    },
    {
      'name': 'David Miller',
      'posted': 'Posted: Post',
      'description': 'Mentioned you in a new post.',
      'avatarAsset': 'assets/Ibrahim.jpg',
      'time': '1w ago',
    },
    {
      'name': 'Hannah Montana',
      'posted': 'Posted: Post',
      'description': 'Added a new photo album to their profile.',
      'avatarAsset': '',
      'time': '1w ago',
    },
    {
      'name': 'Kevin Bacon',
      'posted': 'Posted: Post',
      'description': 'Reacted to your story with ❤️.',
      'avatarAsset': 'assets/Micheal.jpg',
      'time': '2w ago',
    },
    {
      'name': 'Rachel Green',
      'posted': 'Posted: Post',
      'description': 'Sent you a new friend request.',
      'avatarAsset': '',
      'time': '2w ago',
    },
    {
      'name': 'Chandler Bing',
      'posted': 'Posted: Post',
      'description': 'Could this notification BE any clearer?',
      'avatarAsset': 'assets/Ibrahim.jpg',
      'time': '3w ago',
    },
    {
      'name': 'Joey Tribbiani',
      'posted': 'Posted: Post',
      'description': 'How you doin? Posted a new post.',
      'avatarAsset': '',
      'time': '3w ago',
    },
    {
      'name': 'Monica Geller',
      'posted': 'Posted: Post',
      'description': 'Organized a new developer meet-up event.',
      'avatarAsset': 'assets/Micheal.jpg',
      'time': '1m ago',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: _notifications.length,
      itemBuilder: (context, index) {
        final item = _notifications[index];
        final avatar = item['avatarAsset'];
        return NotificationCard(
          name: item['name']!,
          posted: item['posted']!,
          description: item['description']!,
          avatarAsset: (avatar != null && avatar.isNotEmpty) ? avatar : null,
          time: item['time'],
        );
      },
    );
  }
}


import 'package:flutter/material.dart';
import 'package:quiatchon_mobprog/widgets/custom_info.dart';
import 'package:quiatchon_mobprog/screens/detail_screen.dart';

class NotificationScreen extends StatelessWidget {
  const NotificationScreen({super.key});

  // OPEN NOTIFICATION DETAIL SCREEN
  void _openNotification(
    BuildContext context,
    String userName,
    String postContent,
    String date,
  ) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => DetailScreen(
          userName: userName,
          postContent: postContent,
          date: date,
          numOfLikes: 0,
          imageUrl: '',
          profileImageUrl: '',
        ),
      ),
    );
  }

  // OPEN VICTOR VON DOOM DETAIL SCREEN
  void _openDoomPost(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const DetailScreen(
          userName: 'Victor Von Doom',
          postContent: '',
          date: 'October 10, 2023',
          numOfLikes: 0,
          imageUrl: 'assets/images/doommm.jpg',
          profileImageUrl: 'assets/images/doommm.jpg',
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return ListView(
      children: [
        // VICTOR VON DOOM TEST NOTIFICATION
        CustomInfo(
          userName: 'Victor Von Doom',
          action: 'Posted:',
          postContent: 'Test Post',
          date: 'Just now',
          profileImage: 'assets/images/doommm.jpg',
          onTap: () => _openDoomPost(context),
        ),

        CustomInfo(
          userName: 'BATUMBAKAL',
          action: 'Posted:',
          postContent: 'NO TO PAX SILICA NGANIIII.',
          date: '1 minute ago',
          onTap: () => _openNotification(context, 'BATUMBAKAL', 'NO TO PAX SILICA NGANIIII.', '1 minute ago'),
        ),

        CustomInfo(
          userName: 'xo_shiri',
          action: 'Commented on your post:',
          postContent: 'no to pax silica hey #ano na government?',
          date: '5 minutes ago',
          onTap: () => _openNotification(context, 'xo_shiri', 'no to pax silica hey #ano na government?', '5 minutes ago'),
        ),

        CustomInfo(
          userName: 'Clark',
          action: 'Posted:',
          postContent: 'Love the scenery here!',
          date: '10 minutes ago',
          onTap: () => _openNotification(context, 'Clark', 'Love the scenery here!', '10 minutes ago'),
        ),

        CustomInfo(
          userName: 'Alex',
          action: 'Posted:',
          postContent: 'Keep moving forward.',
          date: '15 minutes ago',
          onTap: () => _openNotification(context, 'Alex', 'Keep moving forward.', '15 minutes ago'),
        ),

        CustomInfo(
          userName: 'Taylor',
          action: 'Posted:',
          postContent: 'Good vibes and good memories!',
          date: '20 minutes ago',
          onTap: () => _openNotification(context, 'Taylor', 'Good vibes and good memories!', '20 minutes ago'),
        ),

        CustomInfo(
          userName: 'Chris',
          action: 'Commented on your post:',
          postContent: 'Must watch to guys!',
          date: '30 minutes ago',
          onTap: () => _openNotification(context, 'Chris', 'Must watch to guys!', '30 minutes ago'),
        ),

        CustomInfo(
          userName: 'Jamie',
          action: 'Posted:',
          postContent: 'Another day, another opportunity.',
          date: '40 minutes ago',
          onTap: () => _openNotification(context, 'Jamie', 'Another day, another opportunity.', '40 minutes ago'),
        ),

        CustomInfo(
          userName: 'Morgan',
          action: 'Posted:',
          postContent: '#COMPLETEFAMILY!!!!',
          date: '1 hour ago',
          onTap: () => _openNotification(context, 'Morgan', '#COMPLETEFAMILY!!!!', '1 hour ago'),
        ),

        CustomInfo(
          userName: 'Jordan',
          action: 'Shared your post:',
          postContent: 'NO TO PAX SILICA!',
          date: '1 hour ago',
          onTap: () => _openNotification(context, 'Jordan', 'NO TO PAX SILICA!', '1 hour ago'),
        ),

        CustomInfo(
          userName: 'Sam',
          action: 'Commented on your post:',
          postContent: 'Nice picture!',
          date: '2 hours ago',
          onTap: () => _openNotification(context, 'Sam', 'Nice picture!', '2 hours ago'),
        ),

        CustomInfo(
          userName: 'Riley',
          action: 'Posted:',
          postContent: 'A little progress every day.',
          date: '3 hours ago',
          onTap: () => _openNotification(context, 'Riley', 'A little progress every day.', '3 hours ago'),
        ),

        CustomInfo(
          userName: 'Casey',
          action: 'Shared your post:',
          postContent: 'Keep moving forward.',
          date: '4 hours ago',
          onTap: () => _openNotification(context, 'Casey', 'Keep moving forward.', '4 hours ago'),
        ),

        CustomInfo(
          userName: 'Avery',
          action: 'Commented on your post:',
          postContent: 'I totally agree!',
          date: '5 hours ago',
          onTap: () => _openNotification(context, 'Avery', 'I totally agree!', '5 hours ago'),
        ),

        CustomInfo(
          userName: 'Drew',
          action: 'Posted:',
          postContent: 'Enjoying the little things.',
          date: '6 hours ago',
          onTap: () => _openNotification(context, 'Drew', 'Enjoying the little things.', '6 hours ago'),
        ),

        CustomInfo(
          userName: 'Morgan',
          action: 'Commented on your post:',
          postContent: 'Beautiful!',
          date: 'Yesterday',
          onTap: () => _openNotification(context, 'Morgan', 'Beautiful!', 'Yesterday'),
        ),

        CustomInfo(
          userName: 'Taylor',
          action: 'Shared your post:',
          postContent: 'NO TO PAX SILICA NGANIIIIII.',
          date: 'Yesterday',
          onTap: () => _openNotification(context, 'Taylor', 'NO TO PAX SILICA NGANIIIIII.', 'Yesterday'),
        ),

        CustomInfo(
          userName: 'Jamie',
          action: 'Commented on your post:',
          postContent: 'Keep it up!',
          date: 'Yesterday',
          onTap: () => _openNotification(context, 'Jamie', 'Keep it up!', 'Yesterday'),
        ),

        CustomInfo(
          userName: 'Chris',
          action: 'Posted:',
          postContent: 'New day, new opportunities.',
          date: 'Yesterday',
          onTap: () => _openNotification(context, 'Chris', 'New day, new opportunities.', 'Yesterday'),
        ),

        CustomInfo(
          userName: 'Alex',
          action: 'Shared your post:',
          postContent: 'Good vibes and good memories!',
          date: 'Yesterday',
          onTap: () => _openNotification(context, 'Alex', 'Good vibes and good memories!', 'Yesterday'),
        ),

        CustomInfo(
          userName: 'Jordan',
          action: 'Commented on your post:',
          postContent: 'Amazing work!',
          date: 'Yesterday',
          onTap: () => _openNotification(context, 'Jordan', 'Amazing work!', 'Yesterday'),
        ),
      ],
    );
  }
}

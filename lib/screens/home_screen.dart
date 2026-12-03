import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../constants.dart';
import '../widgets/custom_text.dart';
import 'newsfeed_screen.dart';
import 'notification_screen.dart';

// The main screen featuring:
// - Dynamic AppBar title based on the selected tab
// - Expanded BottomNavigationBar with 5 items (Home, Notifications, Friends, Watch, Profile)

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0;

  // Dynamic titles for the AppBar corresponding to each tab index
  static const List<String> _titles = <String>[
    'Facebook',
    'Notifications',
    'Friends',
    'Watch',
    'Profile',
  ];

  static final List<Widget> _pages = <Widget>[
    const NewsFeedScreen(),
    const NotificationScreen(),
    const _FriendsScreen(),
    const _WatchScreen(),
    const _ProfileScreen(),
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
        elevation: 1,
        title: Text(
          _titles[_selectedIndex],
          style: TextStyle(
            color: AppColors.primary,
            fontSize: 24.sp,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: IndexedStack(index: _selectedIndex, children: _pages),
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        items: const <BottomNavigationBarItem>[
          BottomNavigationBarItem(
            icon: Icon(Icons.home_outlined),
            activeIcon: Icon(Icons.home),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.notifications_outlined),
            activeIcon: Icon(Icons.notifications),
            label: 'Notifications',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.people_outline),
            activeIcon: Icon(Icons.people),
            label: 'Friends',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.ondemand_video_outlined),
            activeIcon: Icon(Icons.ondemand_video),
            label: 'Watch',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person_outline),
            activeIcon: Icon(Icons.person),
            label: 'Profile',
          ),
        ],
        currentIndex: _selectedIndex,
        selectedItemColor: AppColors.primary,
        unselectedItemColor: AppColors.grey,
        onTap: _onItemTapped,
      ),
    );
  }
}

class _FriendsScreen extends StatelessWidget {
  const _FriendsScreen();

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.people, size: 64.r, color: AppColors.primary),
          SizedBox(height: 12.h),
          const CustomText(
            text: 'Friends & Connections',
            fontWeight: FontWeight.bold,
            fontSize: 18,
          ),
          SizedBox(height: 6.h),
          const CustomText(
            text: 'Connect with your classmates and friends',
            color: AppColors.grey,
            fontSize: 14,
          ),
        ],
      ),
    );
  }
}

class _WatchScreen extends StatelessWidget {
  const _WatchScreen();

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.ondemand_video, size: 64.r, color: AppColors.primary),
          SizedBox(height: 12.h),
          const CustomText(
            text: 'Watch Videos',
            fontWeight: FontWeight.bold,
            fontSize: 18,
          ),
          SizedBox(height: 6.h),
          const CustomText(
            text: 'Trending video posts and streams',
            color: AppColors.grey,
            fontSize: 14,
          ),
        ],
      ),
    );
  }
}

class _ProfileScreen extends StatelessWidget {
  const _ProfileScreen();

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          CircleAvatar(
            radius: 40.r,
            backgroundImage: const AssetImage('assets/Ibrahim.jpg'),
          ),
          SizedBox(height: 12.h),
          const CustomText(
            text: 'John Ronald S. Despogado',
            fontWeight: FontWeight.bold,
            fontSize: 20,
          ),
          SizedBox(height: 6.h),
          const CustomText(
            text: 'DespogadoConnect Profile',
            color: AppColors.grey,
            fontSize: 14,
          ),
        ],
      ),
    );
  }
}

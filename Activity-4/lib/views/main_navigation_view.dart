import 'package:flutter/material.dart';
import 'home_view.dart';
import 'profile_view.dart';
import 'settings_view.dart';
import 'about_view.dart';
import 'contact_view.dart';
import 'screen_a.dart';
import 'booking_view.dart';
import 'tab_demo_view.dart';

class MainNavigationView extends StatefulWidget {
  @override
  _MainNavigationViewState createState() => _MainNavigationViewState();
}

class _MainNavigationViewState extends State<MainNavigationView>
    with SingleTickerProviderStateMixin {
  int _currentIndex = 0;
  late TabController _tabController;

  // Bottom navigation pages
  final List<Widget> _pages = [
    HomeView(),
    ProfileView(),
    SettingsView(),
  ];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('SnapBook Navigation Demo'),
        backgroundColor: Colors.blueGrey,
        // TabBar inside AppBar (Requirement 9)
        bottom: TabBar(
          controller: _tabController,
          tabs: [
            Tab(icon: Icon(Icons.chat), text: 'Chats'),
            Tab(icon: Icon(Icons.radio_button_checked), text: 'Status'),
            Tab(icon: Icon(Icons.call), text: 'Calls'),
          ],
        ),
      ),
      // Drawer menu (Requirement 2)
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            DrawerHeader(
              decoration: BoxDecoration(
                color: Colors.blueGrey,
              ),
              child: Text(
                'SnapBook Menu',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 24,
                ),
              ),
            ),
            ListTile(
              leading: Icon(Icons.home, color: Colors.blueGrey),
              title: Text('Home'),
              onTap: () {
                Navigator.pop(context);
                setState(() {
                  _currentIndex = 0;
                });
              },
            ),
            ListTile(
              leading: Icon(Icons.info, color: Colors.blueGrey),
              title: Text('About'),
              onTap: () {
                Navigator.pop(context);
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => AboutView()),
                );
              },
            ),
            ListTile(
              leading: Icon(Icons.contact_phone, color: Colors.blueGrey),
              title: Text('Contact'),
              onTap: () {
                Navigator.pop(context);
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => ContactView()),
                );
              },
            ),
            ListTile(
              leading: Icon(Icons.book_online, color: Colors.blueGrey),
              title: Text('Book Photography'),
              onTap: () {
                Navigator.pop(context);
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => BookingView()),
                );
              },
            ),
            ListTile(
              leading: Icon(Icons.navigation, color: Colors.blueGrey),
              title: Text('Navigation Demo'),
              onTap: () {
                Navigator.pop(context);
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => ScreenA()),
                );
              },
            ),
            ListTile(
              leading: Icon(Icons.tab, color: Colors.blueGrey),
              title: Text('TabBar Demo'),
              onTap: () {
                Navigator.pop(context);
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => TabDemoView()),
                );
              },
            ),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          // Chats tab content
          Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.chat, size: 100, color: Colors.blueGrey),
                SizedBox(height: 20),
                Text(
                  'Chats Tab',
                  style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                ),
                SizedBox(height: 20),
                ElevatedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => HomeView()),
                    );
                  },
                  child: Text('Navigate to Home (push)'),
                ),
                SizedBox(height: 10),
                ElevatedButton(
                  onPressed: () {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(builder: (context) => AboutView()),
                    );
                  },
                  child: Text('Navigate to About (pushReplacement)'),
                ),
              ],
            ),
          ),
          // Status tab content
          Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.radio_button_checked, size: 100, color: Colors.green),
                SizedBox(height: 20),
                Text(
                  'Status Tab',
                  style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                ),
                Text('Your status updates will appear here'),
              ],
            ),
          ),
          // Calls tab content
          Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.call, size: 100, color: Colors.orange),
                SizedBox(height: 20),
                Text(
                  'Calls Tab',
                  style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                ),
                Text('Your call history will appear here'),
              ],
            ),
          ),
        ],
      ),
      // Bottom Navigation Bar (Requirement 3 & 5 with icons)
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
        type: BottomNavigationBarType.fixed,
        backgroundColor: Colors.blueGrey,
        selectedItemColor: Colors.white,
        unselectedItemColor: Colors.grey[300],
        items: [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: 'Profile',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.settings),
            label: 'Settings',
          ),
        ],
      ),
    );
  }
}

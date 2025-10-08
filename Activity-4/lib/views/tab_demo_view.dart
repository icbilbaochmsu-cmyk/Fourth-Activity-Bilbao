import 'package:flutter/material.dart';

class TabDemoView extends StatefulWidget {
  @override
  _TabDemoViewState createState() => _TabDemoViewState();
}

class _TabDemoViewState extends State<TabDemoView>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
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
        title: Text('TabBar Demo'),
        backgroundColor: Colors.blueGrey,
        bottom: TabBar(
          controller: _tabController,
          tabs: [
            Tab(icon: Icon(Icons.photo_camera), text: 'Photography'),
            Tab(icon: Icon(Icons.videocam), text: 'Videography'),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          // Photography tab
          Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.photo_camera, size: 100, color: Colors.blueGrey),
                SizedBox(height: 20),
                Text(
                  'Photography Services',
                  style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                ),
                SizedBox(height: 10),
                Text('Professional photography services'),
                Text('Portrait, Group, Event coverage'),
              ],
            ),
          ),
          // Videography tab
          Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.videocam, size: 100, color: Colors.orange),
                SizedBox(height: 20),
                Text(
                  'Videography Services',
                  style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                ),
                SizedBox(height: 10),
                Text('Professional videography services'),
                Text('Event recording, promotional videos'),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

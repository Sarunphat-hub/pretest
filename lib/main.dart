import 'package:flutter/material.dart';

void main() {
  runApp(RMUTRApp());
}

class RMUTRApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'RMUTR Activities',
      theme: ThemeData(
        fontFamily: 'NotoSansThai', // รองรับภาษาไทย
        primarySwatch: Colors.purple,
        scaffoldBackgroundColor: Colors.pink[50], // พื้นหลังสีชมพูอ่อน
      ),
      home: RMUTRActivitiesPage(),
    );
  }
}

class Activity {
  final String title;
  final String description;
  final String date;
  final String location;
  final String type;
  final String imageUrl;

  Activity({
    required this.title,
    required this.description,
    required this.date,
    required this.location,
    required this.type,
    required this.imageUrl,
  });
}

class RMUTRActivitiesPage extends StatefulWidget {
  @override
  _RMUTRActivitiesPageState createState() => _RMUTRActivitiesPageState();
}

class _RMUTRActivitiesPageState extends State<RMUTRActivitiesPage>
    with SingleTickerProviderStateMixin {
  List<Activity> activities = [
    Activity(
      title: 'ปาร์ตี้ต้อนรับน้องใหม่',
      description: 'กิจกรรมต้อนรับน้องใหม่เข้าสู่รั้ว RMUTR',
      date: '10 สิงหาคม 2567, 18:00 น.',
      location: 'โรงอาหารกลาง',
      type: 'สังคม',
      imageUrl:
          'https://cdn.pixabay.com/photo/2017/08/30/01/05/welcome-2691148_1280.jpg',
    ),
    Activity(
      title: 'สัมมนา AI เพื่อการศึกษา',
      description: 'เรียนรู้การประยุกต์ใช้ AI ในการพัฒนาการเรียนการสอน',
      date: '20 กรกฎาคม 2567, 09:00 น.',
      location: 'หอประชุมใหญ่ RMUTR',
      type: 'วิชาการ',
      imageUrl:
          'https://cdn.pixabay.com/photo/2017/10/10/21/46/artificial-intelligence-2839935_1280.jpg',
    ),
    Activity(
      title: 'แข่งขันฟุตบอลเชื่อมความสัมพันธ์',
      description: 'การแข่งขันฟุตบอลระหว่างคณะ เพื่อเสริมสร้างความสามัคคี',
      date: '5 กันยายน 2567, 16:00 น.',
      location: 'สนามฟุตบอล RMUTR',
      type: 'กีฬา',
      imageUrl:
          'https://cdn.pixabay.com/photo/2017/04/25/20/46/football-2262203_1280.jpg',
    ),
  ];

  late TabController _tabController;
  final List<String> tabs = ["ทั้งหมด", "วิชาการ", "กีฬา", "จิตอาสา", "สังคม"];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: tabs.length, vsync: this);
  }

  void _addActivity(Activity activity) {
    setState(() {
      activities.add(activity);
    });
  }

  @override
  Widget build(BuildContext context) {
    String selectedTab = tabs[_tabController.index];
    List<Activity> filteredActivities = selectedTab == "ทั้งหมด"
        ? activities
        : activities.where((a) => a.type == selectedTab).toList();

    return Scaffold(
      appBar: AppBar(
        title: Text('RMUTR Activities'),
        bottom: TabBar(
          controller: _tabController,
          tabs: tabs.map((t) => Tab(text: t)).toList(),
          labelColor: Colors.white,
          unselectedLabelColor: Colors.white70,
          indicatorColor: Colors.white,
          onTap: (_) => setState(() {}),
        ),
      ),
      body: filteredActivities.isEmpty
          ? Center(child: Text("ไม่มีข้อมูลกิจกรรม"))
          : ListView.builder(
              itemCount: filteredActivities.length,
              itemBuilder: (context, index) {
                return ActivityCard(activity: filteredActivities[index]);
              },
            ),
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          final newActivity = await Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => AddActivityPage()),
          );
          if (newActivity != null) _addActivity(newActivity);
        },
        child: Icon(Icons.add),
      ),
    );
  }
}

class AddActivityPage {
}

class ActivityCard extends StatelessWidget {
  final Activity activity;

  ActivityCard({required this.activity});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.all(10),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      elevation: 3,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.vertical(top: Radius.circular(10)),
            child: Image.network(
              activity.imageUrl,
              height: 180,
              width: double.infinity,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) {
                return Container(
                  height: 180,
                  color: Colors.grey[300],
                  child: Center(
                    child: Icon(Icons.broken_image,
                        size: 40, color: Colors.grey),
                  ),
                );
              },
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(10),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(activity.title,
                    style:
                        TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                SizedBox(height: 5),
                Row(
                  children: [
                    Icon(Icons.location_on, size: 16, color: Colors.grey[700]),
                    SizedBox(width: 5),
                    Expanded(
                      child: Text(activity.location,
                          style: TextStyle(color: Colors.grey[700])),
                    ),
                  ],
                ),
                SizedBox(height: 5),
                Row(
                  children: [
                    Icon(Icons.calendar_today,
                        size: 16, color: Colors.grey[700]),
                    SizedBox(width: 5),
                    Text(activity.date,
                        style: TextStyle(color: Colors.grey[700])),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

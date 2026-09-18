import 'package:flutter/material.dart';
import 'package:travel_cubit_app/Feautres/pages/navPages/bar_item.dart';
import 'package:travel_cubit_app/Feautres/pages/home_page.dart';
import 'package:travel_cubit_app/Feautres/pages/navPages/my_page.dart';
import 'package:travel_cubit_app/Feautres/pages/navPages/search_bar.dart';

class MainPage extends StatefulWidget {
  const MainPage({super.key});

  @override
  State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {
  // قائمة الصفحات المعروضة
  List pages = [
     BarItemPage(),
      HomePage(),
      SearchPage(),
      MyPage(),
      ];

  int currentIndex = 0;

  // دالة لتغيير الصفحة عند الضغط على الشريط السفلي
  void onTap(int index) {
    setState(() {
      currentIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: pages[currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType
            .fixed, // لضمان ظهور أكثر من 3 عناصر بشكل صحيح
        backgroundColor: Colors.white,
        onTap: onTap,
        currentIndex: currentIndex,
        selectedItemColor: Colors.black54,
        unselectedItemColor: Colors.grey.withValues(alpha: 0.5),
        showSelectedLabels: false,
        showUnselectedLabels: false, 
        items: const [
          BottomNavigationBarItem(label: "Home", icon: Icon(Icons.apps)),
          BottomNavigationBarItem(label: "Bar", icon: Icon(Icons.bar_chart)),
          BottomNavigationBarItem(label: "Search", icon: Icon(Icons.search)),
          BottomNavigationBarItem(label: "Profile", icon: Icon(Icons.person)),
        ],
      ),
    );
  }
}

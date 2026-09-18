import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:travel_cubit_app/Core/Utilies/app_large.dart';
import 'package:travel_cubit_app/Core/Utilies/app_text.dart';
import 'package:travel_cubit_app/Core/Utilies/colors.dart';
import 'package:travel_cubit_app/Cubit/app_cubit_states.dart';
import 'package:travel_cubit_app/Cubit/app_cubits.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> with TickerProviderStateMixin {
  late TabController _tabController;

  // قائمة الأيقونات الصغيرة بالأسفل (تم ضبط الحروف والامتدادات بدقة لتطابق مجلدك)
  var images = {
    "balloning.png": "Ballooning",
    "kayaking.png": "Kayaking",
    "hiking.png": "Hiking",
    "snorkling.png": "Snorkeling",
  };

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
      body: BlocBuilder<AppCubits, CubitStates>(
        builder: (context, state) {
          if (state is LoadedState) {
            var info = state.places;
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // 1. شريط الأيقونات العلوي
                Container(
                  padding: const EdgeInsets.only(top: 70, left: 20, right: 20),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Icon(Icons.menu, size: 30, color: Colors.black54),
                      Container(
                        width: 50,
                        height: 50,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(10),
                          color: Colors.grey.withValues(alpha: 0.5),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 30),

                // 2. نص العنوان (Discover)
                Container(
                  margin: const EdgeInsets.only(left: 20),
                  child: AppLargeText(text: "Discover"),
                ),
                const SizedBox(height: 20),

                // 3. شريط التبويبات المخصص مع النقطة الزرقاء
                Align(
                  alignment: Alignment.centerLeft,
                  child: TabBar(
                    dividerColor: Colors.transparent,
                    labelPadding: const EdgeInsets.only(left: 20, right: 20),
                    controller: _tabController,
                    labelColor: Colors.black,
                    unselectedLabelColor: Colors.grey,
                    isScrollable: true,
                    indicatorSize: TabBarIndicatorSize.label,
                    indicator: const CircleTabIndicator(
                      color: Colors.blue,
                      radius: 4,
                    ),
                    tabs: const [
                      Tab(text: "Places"),
                      Tab(text: "Inspiration"),
                      Tab(text: "Emotions"),
                    ],
                  ),
                ),

                // 4. عرض الصور الكبيرة في المنتصف (تم إصلاح عدد العناصر ليكون 3 مطابق للكونترولر)
                Container(
                  height: 270,
                  width: double.maxFinite,
                  margin: const EdgeInsets.only(left: 20),
                  child: TabBarView(
                    controller: _tabController,
                    children: [
                      ListView.builder(
                        itemCount: info.length,
                        scrollDirection: Axis.horizontal,
                        itemBuilder: (BuildContext context, int index) {
                          return GestureDetector(
                            onTap: () {
                              BlocProvider.of<AppCubits>(context).detailPage(info[index]);
                            },
                            child: Container(
                              margin: const EdgeInsets.only(right: 15, top: 10),
                              width: 200,
                              height: 300,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(20),
                                color: Colors.white,
                                image: DecorationImage(
                                  image: AssetImage("assets/${info[index].img!}"),
                                  fit: BoxFit.cover,
                                ),
                              ),
                            ),
                          );
                        },
                      ),
                      const Center(child: Text("Inspiration Page")),
                      const Center(child: Text("Emotions Page")),
                    ],
                  ),
                ),
                const SizedBox(height: 30),

                // 5. قسم "Explore more" و "See all"
                Container(
                  margin: const EdgeInsets.only(left: 20, right: 20),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      AppLargeText(text: "Explore more", size: 22),
                      AppText(text: "See all", color: AppColors.textColor1),
                    ],
                  ),
                ),
                const SizedBox(height: 20),

                // 6. المكان الصحيح لقائمة الأيقونات الصغيرة بالأسفل خارج الـ TabBarView
                Container(
                  height: 120,
                  width: double.maxFinite,
                  margin: const EdgeInsets.only(left: 20),
                  child: ListView.builder(
                    itemCount: images.length,
                    scrollDirection: Axis.horizontal,
                    itemBuilder: (context, index) {
                      return Container(
                        margin: const EdgeInsets.only(right: 20),
                        width: 80,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Container(
                              width: 70,
                              height: 70,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(20),
                                color: Colors.white,
                                image: DecorationImage(
                                  fit: BoxFit.cover,
                                  image: AssetImage(
                                    "assets/${images.keys.elementAt(index)}",
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(height: 10),
                            Center(
                              child: AppText(
                                text: images.values.elementAt(index),
                                color: AppColors.textColor1,
                                size: 14,
                              ),
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                ),
              ],
            );
          } else {
            return const Center(child: CircularProgressIndicator());
          }
        },
      ),
    );
  }
}

// كلاس رسم الدائرة الزرقاء
class CircleTabIndicator extends Decoration {
  final Color color;
  final double radius;
  const CircleTabIndicator({required this.color, required this.radius});

  @override
  BoxPainter createBoxPainter([VoidCallback? onChanged]) {
    return _CirclePainter(color: color, radius: radius);
  }
}

class _CirclePainter extends BoxPainter {
  final Color color;
  final double radius;
  _CirclePainter({required this.color, required this.radius});

  @override
  void paint(Canvas canvas, Offset offset, ImageConfiguration configuration) {
    late Offset circleOffset;
    circleOffset = Offset(
      configuration.size!.width / 2 + offset.dx,
      configuration.size!.height - radius,
    );
    final Paint paint = Paint();
    paint.color = color;
    paint.isAntiAlias = true;
    canvas.drawCircle(circleOffset, radius, paint);
  }
}

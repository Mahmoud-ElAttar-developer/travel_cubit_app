import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:travel_cubit_app/Core/Utilies/app_large.dart';
import 'package:travel_cubit_app/Core/Utilies/app_text.dart';
import 'package:travel_cubit_app/Core/Utilies/colors.dart';
import 'package:travel_cubit_app/Core/Wedgits/app_buttons.dart';
import 'package:travel_cubit_app/Core/Wedgits/responsive_buttons.dart';
import 'package:travel_cubit_app/Cubit/app_cubit_states.dart';
import 'package:travel_cubit_app/Cubit/app_cubits.dart';

class DetailPage extends StatefulWidget {
  const DetailPage({super.key});

  @override
  State<DetailPage> createState() => _DetailPageState();
}

class _DetailPageState extends State<DetailPage> {
  int gottenStars = 4;
  int selectedIndex = -1;
  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AppCubits, CubitStates>(
      builder: (context, state) {
        DetailState detailState = state as DetailState;
        return Scaffold(
          body: SizedBox(
            width: MediaQuery.of(context).size.width,
            height: MediaQuery.of(context).size.height,
            child: Stack(
              children: [
                // حاوية صورة الخلفية (توضع أولاً لتظهر في الخلف)
                Positioned(
                  left: 0,
                  top: 0,
                  right: 0,
                  child: Container(
                    width: MediaQuery.of(context).size.width,
                    height: 350,
                    decoration: BoxDecoration(
                      image: DecorationImage(
                        image: AssetImage("assets/${detailState.place.img}"),

                        fit: BoxFit.cover,
                      ), // DecorationImage
                    ), // BoxDecoration
                  ), // Container
                ), // Positioned
                // أزرار التحكم العلوية (تم تصحيحها هنا بوضعها في Positioned واحد يجمع الأيقونتين)
                Positioned(
                  left: 20,
                  top: 50,
                  right: 20,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      IconButton(
                        onPressed: () {
                          BlocProvider.of<AppCubits>(context).goHomePage();
                        },
                        icon: const Icon(Icons.arrow_back),
                        color: Colors.white,
                        iconSize: 30,
                      ), // IconButton
                      IconButton(
                        onPressed: () {},
                        icon: const Icon(Icons.search),
                        color: Colors.white,
                        iconSize: 30,
                      ), // IconButton
                    ],
                  ), // Row
                ), // Positioned
                // الحاوية البيضاء السفلية الخاصة بالتفاصيل
                Positioned(
                  top: 295,
                  left: 0,
                  right: 0,
                  bottom: 80,
                  child: SingleChildScrollView(
                    child: Container(
                      width: MediaQuery.of(context).size.width,
                      padding: const EdgeInsets.only(
                        left: 20,
                        right: 20,
                        top: 30,
                        bottom: 100,
                      ),
                      decoration: const BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.only(
                          topLeft: Radius.circular(30),
                          topRight: Radius.circular(30),
                        ), // BorderRadius.only
                      ), // BoxDecoration
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                detailState.place.name ??
                                    "", // إضافة ?? "" وحرف T كابيتال
                                style: TextStyle(
                                  color: AppColors.bigTextColor,
                                  fontSize: 24,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),

                              const SizedBox(width: 10),
                              Text(
                                "\$${detailState.place.price?.toString() ?? "0"}", // تحويل كابيتال T وحل الـ null safety
                                style: TextStyle(
                                  color: AppColors.mainColor,
                                  fontSize: 24,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ), // Row
                          const SizedBox(height: 20),
                          Row(
                            children: [
                              Icon(
                                Icons.location_on,
                                color: AppColors.mainColor,
                              ),
                              const SizedBox(width: 5),
                              AppText(
                                text:
                                    detailState.place.location ??
                                    "", // إضافة الـ null checker هنا
                                color: AppColors.textColor1,
                                size: 14,
                              ),
                            ],
                          ), // Row
                          const SizedBox(height: 10),
                          Row(
                            children: [
                              Wrap(
                                children: List.generate(5, (index) {
                                  return Icon(
                                    Icons.star,
                                    color:
                                        index < (detailState.place.stars ?? 0)
                                        ? AppColors.starColor
                                        : AppColors.textColor1,
                                  ); // Icon
                                }), // List.generate
                              ), // Wrap
                              const SizedBox(width: 10),
                              AppText(
                                text: "${detailState.place.stars}.0 stars",
                                color: AppColors.textColor1,
                                size: 14,
                              ),
                            ],
                          ), // Row
                          const SizedBox(height: 10),
                          Row(
                            children: [
                              Text(
                                "People",
                                style: TextStyle(
                                  color: AppColors.bigTextColor,
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                ), // TextStyle
                              ), // Text
                            ],
                          ), // Row
                          const SizedBox(height: 5),
                          Row(
                            children: [
                              AppText(
                                text:
                                    "Number of people in your group: ${detailState.place.people}",
                                color: AppColors.textColor1,
                                size: 14,
                              ),
                            ],
                          ), // Row
                          const SizedBox(height: 10),
                          Wrap(
                            // تم تصحيح الحرف الصغير هنا ليكون حاسماً Wrap
                            children: List.generate(5, (index) {
                              return InkWell(
                                onTap: () {
                                  setState(() {
                                    selectedIndex = index;
                                  });
                                },
                                child: Container(
                                  margin: const EdgeInsets.only(right: 10),
                                  child: AppButton(
                                    backgroundColor: selectedIndex == index
                                        ? Colors.black
                                        : AppColors.buttonBackground,
                                    size: 50,
                                    color: selectedIndex == index
                                        ? Colors.white
                                        : Colors.black,
                                    borderColor: selectedIndex == index
                                        ? AppColors.buttonBackground
                                        : Colors.black,
                                    text: (index + 1).toString(),
                                  ),
                                ),
                              ); // AppButton
                            }), // List.generate
                          ),
                          const SizedBox(height: 20),
                          AppLargeText(
                            text: "Description",
                            color: AppColors.bigTextColor,
                            size: 20,
                          ),
                          const SizedBox(height: 10),
                          Text(
                            detailState.place.description ??
                                "", // حرف T كابيتال وإضافة ?? ""
                            style: TextStyle(
                              color: AppColors.textColor1,
                              fontSize: 14,
                              fontWeight: FontWeight.normal,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),

                Positioned(
                  bottom: 20, // ترفعه مسافة مناسبة عن أسفل الشاشة
                  left: 20, // تترك مسافة من اليسار
                  right: 20, // تترك مسافة من اليمين
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      AppButton(
                        size: 60,
                        color: AppColors.textColor2,
                        backgroundColor: Colors.white,
                        borderColor: AppColors.textColor1,
                        isIcon: true,
                        icon: Icons.favorite_border,
                      ),
                      SizedBox(width: 10),
                      ResponsiveButton(
                        width: MediaQuery.of(context).size.width / 2,
                        isResponsive: true,
                      ),
                      SizedBox(width: 10),
                      AppButton(
                        size: 60,
                        color: AppColors.textColor2,
                        backgroundColor: Colors.white,
                        borderColor: AppColors.textColor1,
                        isIcon: true,
                        icon: Icons.share,
                      ),
                    ],
                  ),
                ),
              ], // children
            ), // Stack
          ), // SizedBox
        );
      },
    ); // Scaffold
  }
}

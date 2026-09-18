import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:travel_cubit_app/Core/Utilies/app_large.dart';
import 'package:travel_cubit_app/Core/Utilies/app_text.dart';
import 'package:travel_cubit_app/Core/Utilies/colors.dart';
import 'package:travel_cubit_app/Core/Wedgits/responsive_buttons.dart';
import 'package:travel_cubit_app/Cubit/app_cubits.dart';

class WelcomePage extends StatefulWidget {
  const WelcomePage({super.key});

  @override
  State<WelcomePage> createState() => _WelcomePageState();
}

class _WelcomePageState extends State<WelcomePage> {
  // 💡 HINT بالعربي: هنا كتبنا المسار كامل لكل صورة عشان فلاتر ما يتلخبطش نهائي ويقراهم صح من أول لقطة
  List<String> images = [
    "assets/welcome-one.png",
    "assets/welcome-two.png",
    "assets/welcome-three.png",
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: PageView.builder(
        scrollDirection: Axis.vertical,
        itemCount: images.length,
        itemBuilder: (BuildContext context, int index) {
          return Container(
            width: double.infinity,
            height: double.infinity,
            decoration: BoxDecoration(
              image: DecorationImage(
                image: AssetImage(images[index]),
                fit: BoxFit.cover,
              ),
            ),
            child: Container(
              margin: const EdgeInsets.only(top: 100, left: 20, right: 20),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const AppLargeText(text: "Trips"),
                      const AppLargeText(
                        text: "Mountain",
                        color: Colors.black54,
                      ),
                      const SizedBox(height: 20),
                      Container(
                        width: 250,
                        child: AppText(
                          text:
                              "Mountain hikes give you an incredible sense of freedom along with endurance test",
                          color: AppColors.bigTextColor,
                          size: 14,
                        ),
                      ),
                      const SizedBox(height: 40),
                      GestureDetector(
                        onTap: () {
                          BlocProvider.of<AppCubits>(context).getData();
                        },
                        child: Container(
                          width:
                              200, // العرض الكلي للحاوية عشان تسيب مساحة للزرار يتحرك
                          child: Row(
                            children: [
                              ResponsiveButton(
                                width: 120, // عرض الزرار الأزرق نفسه
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                  Column(
                    children: [
                      ...List.generate(3, (indexDots) {
                        return Container(
                          margin: const EdgeInsets.only(top: 10),
                          width: 8,
                          height: indexDots == index ? 25 : 8,
                          decoration: BoxDecoration(
                            color: indexDots == index
                                ? AppColors.mainColor
                                : AppColors.mainColor.withValues(alpha: 0.5),
                            borderRadius: BorderRadius.circular(10),
                          ),
                        );
                      }),
                    ],
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:travel_cubit_app/Feautres/pages/detail_page.dart';
import 'package:travel_cubit_app/Feautres/pages/home_page.dart';
import 'app_cubit_states.dart';
import 'app_cubits.dart';
import '../feautres/pages/welcome_page.dart'; // تأكد إن مسار الـ WelcomePage صح عندك

class AppCubitLogics extends StatefulWidget {
  const AppCubitLogics({super.key});

  @override
  State<AppCubitLogics> createState() => _AppCubitLogicsState();
}

class _AppCubitLogicsState extends State<AppCubitLogics> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocBuilder<AppCubits, CubitStates>(
        builder: (context, state) {
          if(state is DetailState) {
            return DetailPage();
          }
          if (state is WelcomeState) {
            return const WelcomePage();
          }
          if (state is LoadingState) {
            // 👈 الجزء الجديد اللي ضافه المحاضر هنا
            return const Center(child: CircularProgressIndicator());
          }
          if (state is LoadedState) {
            return const HomePage(); // 👈 هيفتح صفحة الـ Home أول ما الـ 5 أماكن يوصلوا بسلام
          } else {
            return Container();
          }
        },
      ),
    );
  }
}

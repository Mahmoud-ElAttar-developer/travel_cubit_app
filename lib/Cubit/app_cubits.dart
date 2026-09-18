import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:travel_cubit_app/Feautres/pages/Servieces/data_servieces.dart';
import 'package:travel_cubit_app/Model/data_model.dart';
import 'app_cubit_states.dart';

class AppCubits extends Cubit<CubitStates> {
  final DataServices data; 
  late final places; // 👈 المتغير اللي المحاضر ضافه في السطر 9 عندك
  
  AppCubits({required this.data}) : super(InitialState()) {
    emit(WelcomeState());
  }

  void getData() async { // 👈 ضفنا async هنا زي السطر 12 عند المحاضر
    try {
      emit(LoadingState());
      places = await data.getInfo(); // 👈 السطر 15 عند المحاضر
      emit(LoadedState(places)); // 👈 هنا بنباصي الـ places جوه الـ LoadedState عشان الـ UI يقراها بدون أخطاء
    } catch (e) {
      debugPrint(e.toString());
    }
  }

  void detailPage(DataModel data) {
  emit(DetailState(data));
}

void goHomePage() {
  emit(LoadedState(places));
}
}

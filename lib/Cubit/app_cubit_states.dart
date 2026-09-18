import 'package:equatable/equatable.dart';
import '../Model/data_model.dart'; // استيراد الموديل الجديد عشان الـ LoadedState تشوفه

abstract class CubitStates extends Equatable {
  const CubitStates();

  @override
  List<Object?> get props => [];
}

class InitialState extends CubitStates {
  @override
  List<Object?> get props => [];
}

class WelcomeState extends CubitStates {
  @override
  List<Object?> get props => [];
}

// 👈 حالة التحميل (الجديدة)
class LoadingState extends CubitStates {
  @override
  List<Object?> get props => [];
}

// 👈 حالة إتمام التحميل واستلام البيانات (الجديدة)
class LoadedState extends CubitStates {
  final List<DataModel>
  places; // المصفوفة اللي هتشيل الأماكن الـ 5 اللي جهزناها

  const LoadedState(this.places);

  @override
  List<Object?> get props => [places]; // بنمرر الـ places هنا عشان الـ UI يحس بأي تغيير فيها
}



class DetailState extends CubitStates {
  final DataModel place; // 👈 عنصر واحد مش لستة عشان يعرض تفاصيل مكان محدد

  const DetailState(this.place);

  @override
  List<Object?> get props => [place];
}

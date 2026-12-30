import 'package:flutter_bloc/flutter_bloc.dart';

class DockCubit extends Cubit<double?> {
  DockCubit() : super(null);

  void hover(double x) => emit(x);
  void exit() => emit(null);
}

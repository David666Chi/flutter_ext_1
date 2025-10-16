import 'package:flutter_bloc/flutter_bloc.dart';

class ComparadorState {
  final int a, b, c, mayor;
  const ComparadorState({this.a = 0, this.b = 0, this.c = 0, this.mayor = 0});
}

class ComparadorCubit extends Cubit<ComparadorState> {
  ComparadorCubit() : super(const ComparadorState());

  void actualizar(int? a, int? b, int? c) {
    final mayor = [a ?? 0, b ?? 0, c ?? 0].reduce((x, y) => x > y ? x : y);
    emit(ComparadorState(a: a ?? 0, b: b ?? 0, c: c ?? 0, mayor: mayor));
  }
}

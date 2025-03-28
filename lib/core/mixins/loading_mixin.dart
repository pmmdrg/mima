import 'package:mima_flutter/presentation/cubit/base_cubit.dart';

mixin LoadingMixin<T> on BaseCubit<T> {
  bool isLoading = false;

  void setLoading(bool value) {
    isLoading = value;

    emit(state);
  }
}

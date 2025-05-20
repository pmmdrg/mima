import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mima_flutter/presentation/cubit/base_state.dart';

abstract class BaseCubit<T> extends Cubit<BaseState<T>> {
  BaseCubit(super.initialState);

  void safeEmit(BaseState<T> state) {
    if (state != this.state && !isClosed) {
      emit(state);
    }
  }
}

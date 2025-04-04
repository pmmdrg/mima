import 'package:mima_flutter/presentation/cubit/base_cubit.dart';
import 'package:mima_flutter/presentation/cubit/base_state.dart';

mixin CubitMixin<T> on BaseCubit<BaseState<T>> {
  Future<void> cubitHandler(T emitState) async {
    safeEmit(state.copyWith(isLoading: true));
    try {
      safeEmit(state.copyWith(
        state: emitState,
        isLoading: false,
        isSuccess: true,
      ));
    } catch (error) {
      safeEmit(state.copyWith(
        isLoading: false,
        isError: true,
        message: error.toString(),
      ));
    }
  }
}

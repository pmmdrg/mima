import 'package:mima_flutter/presentation/cubit/base_cubit.dart';
import 'package:mima_flutter/presentation/cubit/base_state.dart';

mixin CubitMixin<T> on BaseCubit<BaseState<T>> {
  Future<void> cubitHandler(Future<T> emitState) async {
    safeEmit(state.copyWith(
      status: StateStatus.loading,
    ));

    try {
      safeEmit(state.copyWith(
        newValue: await emitState,
        status: StateStatus.success,
      ));
    } catch (error) {
      safeEmit(state.copyWith(
        status: StateStatus.error,
        message: error.toString(),
      ));
    }
  }
}

mixin ListCubitMixin<T extends List> on BaseCubit<BaseState<T>> {
  Future<void> cubitHandler(Future<T> emitState) async {
    safeEmit(state.copyWith(
      status: StateStatus.loading,
    ));

    T newState = await emitState;

    state.value.addAll(newState);

    try {
      safeEmit(state.copyWith(
        newValue: state.value,
        status: StateStatus.success,
      ));
    } catch (error) {
      safeEmit(state.copyWith(
        status: StateStatus.error,
        message: error.toString(),
      ));
    }
  }
}

import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mima_flutter/presentation/cubit/base_cubit.dart';
import 'package:mima_flutter/presentation/cubit/base_state.dart';

extension CubitExtension<T> on BaseCubit<T> {
  Widget blocBuilder({required BlocWidgetBuilder<BaseState<T>> builder}) {
    return BlocBuilder(bloc: this, builder: builder);
  }

  Widget blocListener({
    required BlocWidgetListener<BaseState<T>> listener,
    Widget? child,
  }) {
    return BlocListener(
      bloc: this,
      listener: listener,
      child: child,
    );
  }
}

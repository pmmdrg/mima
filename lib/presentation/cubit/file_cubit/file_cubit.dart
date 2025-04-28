import 'package:mima_flutter/presentation/cubit/base_cubit.dart';
import 'package:mima_flutter/presentation/cubit/base_state.dart';

class FileCubit extends BaseCubit<BaseState<List<String>>> {
  FileCubit() : super(BaseState(value: [], status: StateStatus.initial));
}

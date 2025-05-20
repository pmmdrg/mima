import 'dart:io';

import 'package:mima_flutter/core/mixins/cubit_mixin.dart';
import 'package:mima_flutter/core/utils/app_utils.dart';
import 'package:mima_flutter/presentation/cubit/base_cubit.dart';
import 'package:mima_flutter/presentation/cubit/base_state.dart';
import 'package:photo_manager/photo_manager.dart';

class ConvertToFileCubit extends BaseCubit<List<File>> {
  ConvertToFileCubit()
      : super(BaseState(value: [], status: StateStatus.initial));

  final List<File> _convertedFile = [];

  Future<void> convert(List<AssetEntity> files) async {
    safeEmit(state.copyWith(status: StateStatus.loading));

    for (final file in files) {
      final File? converted = await file.file;

      if (converted != null) {
        _convertedFile.add(converted);
      }
    }

    safeEmit(state.copyWith(
      newValue: _convertedFile,
      status: StateStatus.success,
    ));
  }

  void clear() {
    _convertedFile.clear();
    safeEmit(state.copyWith(
      newValue: _convertedFile,
      status: StateStatus.success,
    ));
  }
}

class FileCubit extends BaseCubit<List<AssetEntity>>
    with ListCubitMixin<List<AssetEntity>> {
  FileCubit() : super(BaseState(value: [], status: StateStatus.initial));

  void loadGalleryImage() {
    cubitHandler(AppUtils.loadGalleryImage());
  }

  @override
  void loadMore() {
    cubitHandler(
      AppUtils.loadGalleryImage(page: state.page),
      addToPrevState: true,
    );
  }
}

class ChooseFileCubit extends BaseCubit<List<AssetEntity>> {
  ChooseFileCubit() : super(BaseState(value: [], status: StateStatus.initial));

  void chooseFile(AssetEntity file) {
    safeEmit(state.copyWith(status: StateStatus.loading));

    final int existedFileIndex =
        state.value.indexWhere((element) => element.id == file.id);

    if (existedFileIndex != -1) {
      state.value.removeAt(existedFileIndex);

      final List<AssetEntity> newValue = List.from(state.value);

      safeEmit(state.copyWith(
        newValue: newValue,
        status: StateStatus.success,
      ));
    } else {
      safeEmit(state.copyWith(
        newValue: [...state.value, file],
        status: StateStatus.success,
      ));
    }
  }
}

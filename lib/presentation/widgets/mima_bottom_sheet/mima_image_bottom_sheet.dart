import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mima_flutter/core/extensions/build_context_extension.dart';
import 'package:mima_flutter/presentation/cubit/base_state.dart';
import 'package:mima_flutter/presentation/cubit/file_cubit/file_cubit.dart';
import 'package:mima_flutter/presentation/widgets/mima_text/mima_text.dart';
import 'package:photo_manager/photo_manager.dart';
import 'package:photo_manager_image_provider/photo_manager_image_provider.dart';

class MimaImageBottomSheet extends StatefulWidget {
  const MimaImageBottomSheet({super.key});

  @override
  State<MimaImageBottomSheet> createState() => _MimaImageBottomSheetState();
}

class _MimaImageBottomSheetState extends State<MimaImageBottomSheet> {
  @override
  void initState() {
    super.initState();

    context.read<FileCubit>().loadGalleryImage();
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<FileCubit, BaseState<List<AssetEntity>>>(
        builder: (context, fileState) {
      return GridView.builder(
          physics: const NeverScrollableScrollPhysics(),
          shrinkWrap: true,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 3,
            crossAxisSpacing: 1.5,
            mainAxisSpacing: 1.5,
          ),
          itemCount: fileState.value.length,
          itemBuilder: (context, index) {
            return GestureDetector(
              onTap: () {
                final AssetEntity file = fileState.value[index];

                if (context.mounted) {
                  context.read<ChooseFileCubit>().chooseFile(file);
                }
              },
              child: BlocBuilder<ChooseFileCubit, BaseState<List<AssetEntity>>>(
                  builder: (context, chooseFileState) {
                final int indexInChooseFileState = chooseFileState.value
                    .indexWhere(
                        (element) => element.id == fileState.value[index].id);

                return Stack(
                  children: [
                    Positioned.fill(
                      child: AssetEntityImage(
                        fileState.value[index],
                        fit: BoxFit.cover,
                        isOriginal: false,
                      ),
                    ),
                    if (indexInChooseFileState != -1)
                      Positioned(
                        top: 0.0,
                        right: 0.0,
                        height: 25.0,
                        width: 25.0,
                        child: Container(
                          decoration: BoxDecoration(
                            color: context.secondary,
                            borderRadius: BorderRadius.only(
                              bottomLeft: Radius.circular(5.r),
                            ),
                          ),
                          child: MimaText(
                            text: (indexInChooseFileState + 1).toString(),
                            style: context.appTextTheme.bodyMedium
                                ?.copyWith(color: context.primary),
                          ),
                        ),
                      ),
                  ],
                );
              }),
            );
          });
    });
  }
}

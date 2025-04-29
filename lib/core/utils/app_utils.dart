import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:jwt_decoder/jwt_decoder.dart';
import 'package:mima_flutter/core/constants/colors.dart';
import 'package:mima_flutter/core/constants/other_constants.dart';
import 'package:mima_flutter/core/constants/strings.dart';
import 'package:mima_flutter/core/extensions/build_context_extension.dart';
import 'package:mima_flutter/presentation/cubit/file_cubit/file_cubit.dart';
import 'package:mima_flutter/presentation/widgets/mima_buttons/mima_button/mima_button.dart';
import 'package:mima_flutter/presentation/widgets/mima_text/mima_text.dart';
import 'package:mima_flutter/presentation/widgets/mima_toast/mima_toast.dart';
import 'package:photo_manager/photo_manager.dart';

class AppUtils {
  static Map<String, dynamic> extractUserData(String accessToken) {
    return JwtDecoder.decode(accessToken);
  }

  static void showOverlayEntry(BuildContext context, String message) {
    final OverlayState overlay = Overlay.of(context);
    final OverlayEntry overlayEntry = OverlayEntry(
      builder: (context) => MimaToast(message: message),
    );

    overlay.insert(overlayEntry);

    Future.delayed(AppConstants.toastDuration, () {
      overlayEntry.remove();
    });
  }

  static void showChooseImageBottomSheet(
    BuildContext context, {
    required Widget child,
    DraggableScrollableController? dragController,
    String? title,
  }) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: AppColor.transparent,
      builder: (context) => MultiBlocProvider(
        providers: [
          BlocProvider(create: (_) => ChooseFileCubit()),
          BlocProvider(create: (_) => FileCubit()),
        ],
        child: DraggableScrollableSheet(
          controller: dragController,
          initialChildSize: 0.6,
          minChildSize: 0.4,
          maxChildSize: 0.8,
          expand: false,
          builder: (context, scrollController) {
            final List<AssetEntity> chosenFiles =
                context.watch<ChooseFileCubit>().state.value;

            return Container(
              padding: EdgeInsets.symmetric(horizontal: 4.w),
              decoration: BoxDecoration(
                boxShadow: const [
                  BoxShadow(
                      color: AppColor.grey,
                      offset: Offset(1.0, 1.0),
                      blurRadius: 5.0,
                      spreadRadius: 1.0)
                ],
                color: context.primary,
                borderRadius: BorderRadius.vertical(
                  top: Radius.circular(12.r),
                ),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  if (title?.isNotEmpty == true)
                    Padding(
                      padding: EdgeInsets.symmetric(vertical: 8.h),
                      child: Center(
                        child: MimaText(
                          text: title!,
                          style: context.appTextTheme.bodyLarge
                              ?.copyWith(fontWeight: FontWeight.bold),
                        ),
                      ),
                    ),
                  Expanded(
                    child: ListView(
                      controller: scrollController,
                      children: [child],
                    ),
                  ),
                  Padding(
                    padding: EdgeInsets.only(top: 8.h, bottom: 20.h),
                    child: BlocProvider(
                      create: (_) => ConvertToFileCubit(),
                      child: MimaButton(
                        onPressed: () {
                          context.pop();
                          context
                              .read<ConvertToFileCubit>()
                              .convert(chosenFiles);
                        },
                        backgroundColor: context.secondary,
                        height: 50.h,
                        width: 250.w,
                        borderRadius: BorderRadius.circular(12.r),
                        child: MimaText(
                          text: AppStrings.choose(chosenFiles.length),
                          style: context.appTextTheme.bodyLarge?.copyWith(
                            color: context.primary,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }

  static Future<List<AssetEntity>> loadGalleryImage() async {
    final PermissionState permissionState =
        await PhotoManager.requestPermissionExtend();

    if (permissionState.isAuth || permissionState.hasAccess) {
      if (permissionState == PermissionState.limited) {
        await PhotoManager.presentLimited(type: RequestType.image);
      }

      List<AssetPathEntity> albums = await PhotoManager.getAssetPathList(
          type: RequestType.image, onlyAll: true);

      if (albums.isNotEmpty) {
        final List<AssetEntity> media =
            await albums.first.getAssetListPaged(page: 0, size: 1000);

        return media;
      }
    } else {
      await PhotoManager.openSetting();
    }

    return [];
  }
}

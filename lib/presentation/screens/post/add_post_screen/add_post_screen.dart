import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:mima_flutter/core/constants/icons.dart';
import 'package:mima_flutter/core/constants/strings.dart';
import 'package:mima_flutter/core/extensions/build_context_extension.dart';
import 'package:mima_flutter/core/mixins/app_mixin.dart';
import 'package:mima_flutter/presentation/cubit/app_cubits.dart';
import 'package:mima_flutter/presentation/cubit/post_cubit/post_cubit.dart';
import 'package:mima_flutter/presentation/widgets/mima_buttons/mima_button/mima_button.dart';
import 'package:mima_flutter/presentation/widgets/mima_buttons/mima_icon_button/mima_icon_button.dart';
import 'package:mima_flutter/presentation/widgets/mima_icon/mima_icon.dart';
import 'package:mima_flutter/presentation/widgets/mima_text/mima_text.dart';
import 'package:mima_flutter/presentation/widgets/mima_text_field/mima_text_field.dart';

class AddPostScreen extends StatefulWidget {
  static const String path = '/add_post';
  static const String location = '/add_post';

  const AddPostScreen({super.key});

  @override
  State<AddPostScreen> createState() => _AddPostScreenState();
}

class _AddPostScreenState extends State<AddPostScreen> with AppMixin {
  late TextEditingController _contentController;
  late PostCubit _postCubit;

  @override
  void initState() {
    super.initState();

    _contentController = TextEditingController();
    _postCubit = PostCubit();
  }

  @override
  void dispose() {
    _postCubit.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: EdgeInsets.symmetric(vertical: 50.h, horizontal: 16.w),
        child: Column(
          spacing: 8.h,
          children: [
            MimaText(
              text: AppStrings.addNewPost,
              style: context.appTextTheme.titleLarge,
            ),
            10.verticalSpace,
            Align(
              alignment: Alignment.centerLeft,
              child: MimaText(text: AppStrings.content),
            ),
            MimaTextField(
              borderRadius: BorderRadius.circular(5.r),
              style: context.appTextTheme.bodyMedium,
              hintText: AppStrings.writeYourContentHere,
              controller: _contentController,
              maxLines: 15,
              minLines: 10,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                MimaIconButton(
                  onPressed: () {},
                  icon: MimaIcon(
                    svgIcon: AppIcons.getIcon(AppIcons.photoIcon),
                  ),
                ),
              ],
            ),
            MimaButton(
              height: 40.0,
              backgroundColor: context.secondary,
              child: MimaText(
                text: AppStrings.post,
                style: context.appTextTheme.bodyMedium
                    ?.copyWith(color: context.primary),
              ),
              onPressed: () {
                _postCubit.createPost(
                  currentAccountId,
                  _contentController.text,
                  null,
                );

                AppCubits.listPostCubit.getAllPost();

                context.pop();
              },
            )
          ],
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mima_flutter/core/constants/icons.dart';
import 'package:mima_flutter/core/extensions/cubit_extension.dart';
import 'package:mima_flutter/core/mixins/app_mixin.dart';
import 'package:mima_flutter/presentation/cubit/account_cubit/account_cubit.dart';
import 'package:mima_flutter/presentation/widgets/mima_avatar/mima_avatar.dart';
import 'package:mima_flutter/presentation/widgets/mima_buttons/mima_icon_button/mima_icon_button.dart';
import 'package:mima_flutter/presentation/widgets/mima_icon/mima_icon.dart';
import 'package:mima_flutter/presentation/widgets/mima_text_field/mima_text_field.dart';

class EditProfileScreen extends StatefulWidget {
  const EditProfileScreen({super.key});

  static const String path = '/edit_profile';
  static const String location = '/edit_profile';

  @override
  State<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends State<EditProfileScreen> with AppMixin {
  late AccountCubit _accountCubit;

  @override
  void initState() {
    super.initState();

    _accountCubit = AccountCubit();

    _accountCubit.getAccountByAccountId(currentAccountId);
  }

  @override
  void dispose() {
    _accountCubit.close();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: 16.w,
          vertical: 40.h,
        ),
        child: _accountCubit.blocBuilder(
          builder: (context, state) => Column(
            children: [
              SizedBox(
                height: 40.0,
                width: 40.0,
                child: Stack(
                  children: [
                    MimaAvatar(
                      avatarUrl: state.value?.avatarUrl,
                      size: 40.0,
                    ),
                    Positioned(
                      child: MimaIconButton(
                        onPressed: () {},
                        icon: MimaIcon(
                          svgIcon: AppIcons.getIcon(AppIcons.pencilIcon),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              MimaTextField(),
              MimaTextField()
            ],
          ),
        ),
      ),
    );
  }
}

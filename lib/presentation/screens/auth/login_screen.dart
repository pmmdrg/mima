import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mima_flutter/core/constants/colors.dart';
import 'package:mima_flutter/core/constants/images.dart';
import 'package:mima_flutter/core/constants/strings.dart';
import 'package:mima_flutter/core/extensions/build_context_extension.dart';
import 'package:mima_flutter/core/utils/app_utils.dart';
import 'package:mima_flutter/domain/entities/auth.dart';
import 'package:mima_flutter/presentation/cubit/auth_cubit/auth_cubit.dart';
import 'package:mima_flutter/presentation/cubit/base_state.dart';
import 'package:mima_flutter/presentation/widgets/mima_buttons/mima_button/mima_button.dart';
import 'package:mima_flutter/presentation/widgets/mima_loading/mima_loading.dart';
import 'package:mima_flutter/presentation/widgets/mima_text/mima_text.dart';
import 'package:mima_flutter/presentation/widgets/mima_text_field/mima_text_field.dart';

class LoginScreen extends StatefulWidget {
  static const String pathName = '/login';

  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  late TextEditingController _emailController;
  late TextEditingController _passwordController;

  @override
  void initState() {
    super.initState();

    _emailController = TextEditingController();
    _passwordController = TextEditingController();
  }

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 50.h),
          child: BlocConsumer<AuthCubit, BaseState<Auth>>(
            listener: (context, state) {
              if (state.status == StateStatus.error &&
                  state.message?.isNotEmpty == true) {
                AppUtils.showOverlayEntry(context, state.message!);
              }
            },
            builder: (context, state) {
              return Column(
                mainAxisSize: MainAxisSize.min,
                spacing: 10.h,
                children: [
                  Image.asset(
                    AppImages.logo,
                    width: 150.0,
                    height: 150.0,
                  ),
                  MimaText(
                    text: AppStrings.welcomeToMima,
                    style: context.appTextTheme.headlineLarge,
                  ),
                  MimaText(
                    text:
                        '${AppStrings.convenient} - ${AppStrings.flexible} - ${AppStrings.instantaneous}',
                    style: context.appTextTheme.bodyMedium
                        ?.copyWith(color: AppColor.grey),
                  ),
                  SizedBox(
                    height: 20.h,
                  ),
                  MimaTextField(
                    controller: _emailController,
                    borderRadius: BorderRadius.circular(12.r),
                    hintText: AppStrings.email,
                  ),
                  SizedBox(
                    height: 5.h,
                  ),
                  MimaTextField(
                    controller: _passwordController,
                    borderRadius: BorderRadius.circular(12.r),
                    hintText: AppStrings.password,
                  ),
                  SizedBox(
                    height: 20.h,
                  ),
                  MimaButton(
                    height: 40.h,
                    width: 100.w,
                    borderRadius: BorderRadius.circular(12.r),
                    variant: MimaButtonVariant.filled,
                    child: state.status == StateStatus.loading
                        ? const MimaLoading()
                        : MimaText(
                            text: AppStrings.login,
                            style: context.appTextTheme.bodyMedium?.copyWith(
                              color: context.primary,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                    onPressed: () {
                      context.read<AuthCubit>().login(
                          _emailController.text, _passwordController.text);
                    },
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}

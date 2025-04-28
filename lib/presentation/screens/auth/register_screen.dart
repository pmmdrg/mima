import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:mima_flutter/core/constants/colors.dart';
import 'package:mima_flutter/core/constants/icons.dart';
import 'package:mima_flutter/core/constants/images.dart';
import 'package:mima_flutter/core/constants/strings.dart';
import 'package:mima_flutter/core/extensions/build_context_extension.dart';
import 'package:mima_flutter/core/utils/app_utils.dart';
import 'package:mima_flutter/domain/entities/auth/auth.dart';
import 'package:mima_flutter/presentation/cubit/auth_cubit/auth_cubit.dart';
import 'package:mima_flutter/presentation/cubit/base_state.dart';
import 'package:mima_flutter/presentation/screens/auth/add_account_screen.dart';
import 'package:mima_flutter/presentation/screens/auth/login_screen.dart';
import 'package:mima_flutter/presentation/widgets/mima_buttons/mima_button/mima_button.dart';
import 'package:mima_flutter/presentation/widgets/mima_icon/mima_icon.dart';
import 'package:mima_flutter/presentation/widgets/mima_loading/mima_loading.dart';
import 'package:mima_flutter/presentation/widgets/mima_text/mima_text.dart';
import 'package:mima_flutter/presentation/widgets/mima_text_field/mima_text_field.dart';

class RegisterScreen extends StatefulWidget {
  static const String path = '/register';
  static const String location = '/register';

  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  late TextEditingController _emailController;
  late TextEditingController _passwordController;
  late TextEditingController _confirmPasswordController;
  bool _showPassword = false;
  bool _showConfirmPassword = false;

  @override
  void initState() {
    super.initState();

    _emailController = TextEditingController();
    _passwordController = TextEditingController();
    _confirmPasswordController = TextEditingController();
  }

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 50.h),
          child: BlocConsumer<AuthCubit, BaseState<Auth>>(
            listener: (context, state) async {
              if (state.status == StateStatus.error &&
                  state.message?.isNotEmpty == true) {
                AppUtils.showOverlayEntry(context, state.message!);
              } else if (state.status == StateStatus.success &&
                  state.value.isLoggedIn == true) {
                context.push(AddAccountScreen.location);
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
                    obscureText: !_showPassword,
                    controller: _passwordController,
                    borderRadius: BorderRadius.circular(12.r),
                    hintText: AppStrings.password,
                    suffixIcon: GestureDetector(
                      onTap: () {
                        setState(() {
                          _showPassword = !_showPassword;
                        });
                      },
                      child: Container(
                        padding: EdgeInsets.symmetric(
                            vertical: 5.h, horizontal: 15.w),
                        child: MimaIcon(
                          size: 24.0,
                          svgIcon: AppIcons.getIcon(!_showPassword
                              ? AppIcons.showIcon
                              : AppIcons.hideIcon),
                        ),
                      ),
                    ),
                  ),
                  SizedBox(
                    height: 5.h,
                  ),
                  MimaTextField(
                    obscureText: !_showConfirmPassword,
                    controller: _confirmPasswordController,
                    borderRadius: BorderRadius.circular(12.r),
                    hintText: AppStrings.confirmPassword,
                    suffixIcon: GestureDetector(
                      onTap: () {
                        setState(() {
                          _showConfirmPassword = !_showConfirmPassword;
                        });
                      },
                      child: Container(
                        padding: EdgeInsets.symmetric(
                            vertical: 5.h, horizontal: 15.w),
                        child: MimaIcon(
                          size: 24.0,
                          svgIcon: AppIcons.getIcon(!_showConfirmPassword
                              ? AppIcons.showIcon
                              : AppIcons.hideIcon),
                        ),
                      ),
                    ),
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
                            text: AppStrings.register,
                            style: context.appTextTheme.bodyMedium?.copyWith(
                              color: context.primary,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                    onPressed: () {
                      if (_emailController.text.isNotEmpty &&
                          _passwordController.text.isNotEmpty &&
                          _confirmPasswordController.text.isNotEmpty) {
                        if (_passwordController.text !=
                            _confirmPasswordController.text) {
                          AppUtils.showOverlayEntry(
                              context, AppStrings.confirmPasswordDoesNotMatch);
                        } else {
                          context.read<AuthCubit>().register(
                                _emailController.text,
                                _passwordController.text,
                                _confirmPasswordController.text,
                              );
                        }
                      } else {
                        AppUtils.showOverlayEntry(context,
                            '${AppStrings.email}, ${AppStrings.password} and ${AppStrings.confirmPassword} ${AppStrings.canNotBeEmpty}');
                      }
                    },
                  ),
                  SizedBox(
                    height: 40.h,
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    spacing: 5.w,
                    children: [
                      MimaText(text: '${AppStrings.alreadyHaveAccount}?'),
                      GestureDetector(
                        onTap: () => context.push(LoginScreen.location),
                        child: MimaText(
                          text: AppStrings.login,
                          style: context.appTextTheme.bodyMedium
                              ?.copyWith(fontWeight: FontWeight.bold),
                        ),
                      )
                    ],
                  )
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}

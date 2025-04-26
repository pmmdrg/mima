import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:go_router/go_router.dart';
import 'package:mima_flutter/core/constants/strings.dart';
import 'package:mima_flutter/core/extensions/build_context_extension.dart';
import 'package:mima_flutter/core/networks/services/socket_service.dart';
import 'package:mima_flutter/core/utils/app_utils.dart';
import 'package:mima_flutter/domain/entities/account/account.dart';
import 'package:mima_flutter/domain/entities/user/user.dart';
import 'package:mima_flutter/presentation/cubit/account_cubit/account_cubit.dart';
import 'package:mima_flutter/presentation/cubit/base_state.dart';
import 'package:mima_flutter/presentation/cubit/user_cubit/user_cubit.dart';
import 'package:mima_flutter/presentation/screens/auth/register_screen.dart';
import 'package:mima_flutter/presentation/screens/home/home_screen/home_screen.dart';
import 'package:mima_flutter/presentation/widgets/mima_buttons/mima_button/mima_button.dart';
import 'package:mima_flutter/presentation/widgets/mima_loading/mima_loading.dart';
import 'package:mima_flutter/presentation/widgets/mima_text/mima_text.dart';
import 'package:mima_flutter/presentation/widgets/mima_text_field/mima_text_field.dart';

class AddAccountScreen extends StatefulWidget {
  static const String path = 'add_account';
  static const String location = '${RegisterScreen.path}/$path';

  const AddAccountScreen({super.key});

  @override
  State<AddAccountScreen> createState() => _AddAccountScreenState();
}

class _AddAccountScreenState extends State<AddAccountScreen> {
  late TextEditingController _displayNameController;
  late TextEditingController _usernameController;

  Future<void> getUser() async {
    const FlutterSecureStorage secureStorage = FlutterSecureStorage();
    final String accessToken =
        await secureStorage.read(key: 'accessToken') ?? '';
    final Map<String, dynamic> userData = AppUtils.extractUserData(accessToken);

    if (mounted) {
      context.read<UserCubit>().getUserById(userData['userId']);
    }
  }

  @override
  void initState() {
    super.initState();

    _displayNameController = TextEditingController();
    _usernameController = TextEditingController();

    getUser();
  }

  @override
  void dispose() {
    _displayNameController.dispose();
    _usernameController.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      body: BlocBuilder<UserCubit, BaseState<User?>>(
        builder: (context, userState) {
          return BlocConsumer<AccountCubit, BaseState<Account?>>(
              listener: (context, accountState) async {
            String? accountId = accountState.value?.accountId;
            String? userId = userState.value?.userId;

            if (accountId?.isNotEmpty == true && userId?.isNotEmpty == true) {
              context.read<UserCubit>().updateUserAccountId(
                  userId!,
                  userState.value!.copyWith(
                    accountId: accountId,
                  ));

              if (userState.status == StateStatus.success) {
                const FlutterSecureStorage secureStorage =
                    FlutterSecureStorage();
                final String accessToken =
                    await secureStorage.read(key: 'accessToken') ?? '';

                if (accountState.value!.accountId!.isNotEmpty) {
                  SocketService().connectSocket(
                      accessToken, accountState.value!.accountId);

                  if (context.mounted) {
                    context.go(HomeScreen.location);
                  }
                }
              }
            }
          }, builder: (context, accountState) {
            return Center(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 15.w, vertical: 50.h),
                child: Column(
                  spacing: 10.h,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    MimaText(text: AppStrings.whatShouldWeCallYou),
                    MimaTextField(
                      controller: _displayNameController,
                      hintText: AppStrings.nameForDisplayInMima,
                    ),
                    SizedBox(
                      height: 20.h,
                    ),
                    MimaText(text: AppStrings.howPeopleCanFindYou),
                    MimaTextField(
                      controller: _usernameController,
                      hintText: AppStrings.username,
                    ),
                    SizedBox(
                      height: 20.h,
                    ),
                    MimaButton(
                      onPressed: () {
                        if (_displayNameController.text.isNotEmpty &&
                            _usernameController.text.isNotEmpty) {
                          context.read<AccountCubit>().createAccount(Account(
                                displayName: _displayNameController.text,
                                username: _usernameController.text,
                                avatarUrl: '',
                              ));
                        }
                      },
                      height: 40.h,
                      width: 100.w,
                      borderRadius: BorderRadius.circular(12.r),
                      variant: MimaButtonVariant.filled,
                      child: accountState.status == StateStatus.loading
                          ? const MimaLoading()
                          : MimaText(
                              text: AppStrings.finish,
                              style: context.appTextTheme.bodyMedium?.copyWith(
                                color: context.primary,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                    )
                  ],
                ),
              ),
            );
          });
        },
      ),
    );
  }
}

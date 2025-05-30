import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:mima_flutter/core/constants/strings.dart';
import 'package:mima_flutter/core/extensions/build_context_extension.dart';
import 'package:mima_flutter/core/extensions/cubit_extension.dart';
import 'package:mima_flutter/core/mixins/app_mixin.dart';
import 'package:mima_flutter/presentation/cubit/account_cubit/account_cubit.dart';
import 'package:mima_flutter/presentation/cubit/base_state.dart';
import 'package:mima_flutter/presentation/cubit/room_cubit/room_cubit.dart';
import 'package:mima_flutter/presentation/screens/chat/detail_chat_screen/detail_chat_screen.dart';
import 'package:mima_flutter/presentation/widgets/mima_avatar/mima_avatar.dart';
import 'package:mima_flutter/presentation/widgets/mima_text/mima_text.dart';

class ContactScreen extends StatefulWidget {
  static const String path = '/contact';
  static const String location = '/contact';

  const ContactScreen({super.key});

  @override
  State<ContactScreen> createState() => _ContactScreenState();
}

class _ContactScreenState extends State<ContactScreen> with AppMixin {
  late RoomCubit _roomCubit;
  late ListAccountCubit _listAccountCubit;

  @override
  void initState() {
    super.initState();

    _roomCubit = RoomCubit();
    _listAccountCubit = ListAccountCubit();

    _listAccountCubit.getAllAccount();
  }

  @override
  void dispose() {
    _roomCubit.close();
    _listAccountCubit.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.symmetric(vertical: 12.h, horizontal: 8.w),
          child: _listAccountCubit.blocBuilder(
            builder: (context, listAccountState) {
              return Column(
                  spacing: 10.h,
                  children: listAccountState.value
                      .map((account) => _roomCubit.blocListener(
                            listener: (context, roomState) {
                              if (roomState.status == StateStatus.success &&
                                  roomState.value != null) {
                                context.push(
                                  DetailChatScreen.location,
                                  extra: roomState.value,
                                );
                              }
                            },
                            child: GestureDetector(
                              behavior: HitTestBehavior.opaque,
                              onTap: () {
                                if (account.accountId != null) {
                                  _roomCubit.getOrCreateRoom(
                                    currentAccountId,
                                    account.accountId!,
                                  );
                                }
                              },
                              child: Row(
                                spacing: 10.w,
                                children: [
                                  MimaAvatar(
                                    avatarUrl: account.avatarUrl,
                                  ),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        MimaText(
                                          text: account.accountId ==
                                                  currentAccountId
                                              ? '${account.displayName} (${AppStrings.you})'
                                              : account.displayName ??
                                                  AppStrings.unknownUser,
                                          style: context.appTextTheme.bodyMedium
                                              ?.copyWith(
                                                  fontWeight: FontWeight.w600),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ))
                      .toList());
            },
          ),
        ),
      ),
    );
  }
}

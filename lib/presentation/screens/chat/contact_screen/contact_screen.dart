import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mima_flutter/core/extensions/build_context_extension.dart';
import 'package:mima_flutter/core/mixins/chat_mixin.dart';
import 'package:mima_flutter/domain/entities/room.dart';
import 'package:mima_flutter/presentation/cubit/account_cubit/account_cubit.dart';
import 'package:mima_flutter/presentation/cubit/base_state.dart';
import 'package:mima_flutter/presentation/cubit/room_cubit/room_cubit.dart';
import 'package:mima_flutter/presentation/widgets/mima_avatar/mima_avatar.dart';
import 'package:mima_flutter/presentation/widgets/mima_text/mima_text.dart';

class ContactScreen extends StatefulWidget {
  static const String path = '/contact';
  static const String location = '/contact';

  const ContactScreen({super.key});

  @override
  State<ContactScreen> createState() => _ContactScreenState();
}

class _ContactScreenState extends State<ContactScreen> with ChatMixin {
  @override
  void initState() {
    super.initState();

    context.read<ListAccountCubit>().getAllAccount();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.symmetric(vertical: 12.h, horizontal: 8.w),
          child: BlocBuilder<ListRoomCubit, BaseState<List<Room>>>(
            builder: (context, state) {
              return Column(
                  spacing: 10.h,
                  children: state.value
                      .map((room) => GestureDetector(
                            behavior: HitTestBehavior.opaque,
                            onTap: () => handleTapRoom(
                              context,
                              room.roomId,
                            ),
                            child: Row(
                              spacing: 10.w,
                              children: [
                                MimaAvatar(
                                  avatarUrl: room.avatarUrl,
                                ),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      MimaText(
                                        text: room.roomName,
                                        style: context.appTextTheme.bodyMedium
                                            ?.copyWith(
                                                fontWeight: FontWeight.w600),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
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

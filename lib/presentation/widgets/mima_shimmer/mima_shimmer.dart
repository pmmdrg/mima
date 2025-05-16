import 'package:flutter/material.dart';
import 'package:mima_flutter/core/constants/colors.dart';
import 'package:mima_flutter/core/extensions/build_context_extension.dart';
import 'package:shimmer/shimmer.dart';

class MimaShimmer extends StatelessWidget {
  const MimaShimmer({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Shimmer.fromColors(
      baseColor: context.isDarkMode ? AppColor.grey : AppColor.darkGrey,
      highlightColor: context.isDarkMode ? AppColor.lightGrey : AppColor.grey,
      child: child,
    );
  }
}

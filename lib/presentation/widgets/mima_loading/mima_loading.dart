import 'package:flutter/material.dart';
import 'package:mima_flutter/core/constants/icons.dart';
import 'package:mima_flutter/core/constants/other_constants.dart';
import 'package:mima_flutter/core/extensions/build_context_extension.dart';
import 'package:mima_flutter/presentation/widgets/mima_icon/mima_icon.dart';

class MimaLoading extends StatefulWidget {
  const MimaLoading({super.key});

  @override
  State<MimaLoading> createState() => _MimaLoadingState();
}

class _MimaLoadingState extends State<MimaLoading>
    with SingleTickerProviderStateMixin {
  late AnimationController _loadingAnimationController;
  late Animation<double> _loadingAnimation;

  @override
  void initState() {
    super.initState();

    _loadingAnimationController = AnimationController(
      duration: AppConstants.loadingAnimationDuration,
      vsync: this,
    )..addStatusListener((status) {
        if (status == AnimationStatus.dismissed) {
          _loadingAnimationController.forward();
        } else if (status == AnimationStatus.completed) {
          _loadingAnimationController.reverse();
        }
      });

    _loadingAnimation = Tween(
      begin: 28.0,
      end: 36.0,
    ).animate(_loadingAnimationController);

    _loadingAnimationController.forward();
  }

  @override
  void dispose() {
    _loadingAnimationController.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: CurvedAnimation(
        parent: _loadingAnimationController,
        curve: AppConstants.mainAppAnimationCurve,
      ),
      builder: (_, child) => SizedBox(
        height: _loadingAnimation.value,
        width: _loadingAnimation.value,
        child: child,
      ),
      child: MimaIcon(
        svgIcon: AppIcons.getIcon(AppIcons.loadingIcon),
        color: context.primary,
      ),
    );
  }
}

import 'dart:math';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:mima_flutter/constants/icons.dart';
import 'package:mima_flutter/constants/other_constants.dart';
import 'package:mima_flutter/models/post_model.dart';
import 'package:mima_flutter/widgets/mima_icon/mima_icon.dart';
import 'package:mima_flutter/widgets/mima_post/post_card.dart';

class MimaPost extends StatefulWidget {
  const MimaPost({
    super.key,
    required this.listPost,
    required this.currPostIndex,
  });

  final List<PostModel> listPost;
  final int currPostIndex;

  @override
  State<MimaPost> createState() => _MimaPostState();
}

class _MimaPostState extends State<MimaPost> with TickerProviderStateMixin {
  late AnimationController _flipAnimationController;
  late AnimationController _loadingAnimationController;
  late Animation<double> _loadingAnimation;
  late int _currentPostIndex;
  bool _isFlipCompleted = false;
  double _dragHorizontalDelta = 0.0;
  DragDirection _dragDirection = DragDirection.none;
  final double _normalizationFactor = 80;

  @override
  void initState() {
    super.initState();

    _flipAnimationController = AnimationController(
      duration: AppConstants.mainAppAnimationDuration,
      vsync: this,
    )..drive(CurveTween(
        curve: Curves.easeOut,
      ));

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

    _loadingAnimation =
        Tween(begin: 28.0, end: 36.0).animate(_loadingAnimationController);

    _loadingAnimationController.forward();

    _currentPostIndex = widget.currPostIndex;
  }

  @override
  void dispose() {
    _flipAnimationController.dispose();
    _loadingAnimationController.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        // context.push(NotificationScreen.pathName);
      },
      onHorizontalDragDown: (horizontalDragDetails) {
        _dragHorizontalDelta = 0.0;
      },
      onHorizontalDragUpdate: (horizontalDragDetails) {
        _isFlipCompleted = false;

        _dragHorizontalDelta +=
            horizontalDragDetails.primaryDelta! / _normalizationFactor;

        if (_dragHorizontalDelta < 0) {
          _dragDirection = DragDirection.left;
        } else if (_dragHorizontalDelta > 0) {
          _dragDirection = DragDirection.right;
        }

        _flipAnimationController.value =
            _dragHorizontalDelta.abs().clamp(0.0, 1.0);
      },
      onHorizontalDragCancel: () {
        if (_flipAnimationController.value < 0.5) {
          _flipAnimationController.reverse();
        } else {
          _isFlipCompleted = true;
          _flipAnimationController.forward();
        }
      },
      onHorizontalDragEnd: (horizontalDragDetails) {
        if (_dragDirection == DragDirection.left &&
            _flipAnimationController.value >= 0.5 &&
            _currentPostIndex < widget.listPost.length - 1) {
          setState(() {
            _currentPostIndex++;
          });
        } else if (_dragDirection == DragDirection.right &&
            _flipAnimationController.value >= 0.5 &&
            _currentPostIndex > 0) {
          setState(() {
            _currentPostIndex--;
          });
        }

        if (_flipAnimationController.value < 0.5) {
          _flipAnimationController.reverse();
        } else {
          _isFlipCompleted = true;
          _flipAnimationController.forward();
        }

        _dragHorizontalDelta = _flipAnimationController.value;
        _dragDirection = DragDirection.none;
      },
      onVerticalDragDown: (verticalDragDetails) {},
      onVerticalDragUpdate: (verticalDragDetails) {},
      onVerticalDragCancel: () {},
      onVerticalDragEnd: (verticalDragDetails) {},
      child: AnimatedBuilder(
        animation: _flipAnimationController,
        builder: (_, __) {
          double angle = _flipAnimationController.value * pi;
          Matrix4 matrix4 = Matrix4.identity()..setEntry(3, 2, 0.001);

          switch (_dragDirection) {
            case DragDirection.right:
              matrix4.rotateY(-angle);
              break;
            case DragDirection.left:
              matrix4.rotateY(angle);
              break;
            default:
              matrix4;
          }

          if (widget.listPost.isEmpty) {
            return AnimatedBuilder(
              animation: CurvedAnimation(
                parent: _loadingAnimationController,
                curve: AppConstants.mainAppAnimationCurve,
              ),
              builder: (_, child) {
                return SizedBox(
                  height: _loadingAnimation.value,
                  width: _loadingAnimation.value,
                  child: child,
                );
              },
              child: const MimaIcon(
                svgIcon: AppIcons.loadingIcon,
              ),
            );
          }

          return Transform(
            transform: matrix4,
            alignment: Alignment.center,
            child: Stack(
              children: [
                Visibility(
                  visible: angle <= pi / 2,
                  child: PostCard(
                    postInfo: widget.listPost[_currentPostIndex],
                  ),
                ),
                Visibility(
                  visible: angle > pi / 2,
                  child: Transform(
                    transform: _isFlipCompleted
                        ? Matrix4.identity()
                        : Matrix4.rotationY(pi),
                    alignment: Alignment.center,
                    child: PostCard(
                      postInfo: _dragDirection == DragDirection.right &&
                              _currentPostIndex > 0
                          ? widget.listPost[_currentPostIndex - 1]
                          : _dragDirection == DragDirection.left &&
                                  _currentPostIndex < widget.listPost.length
                              ? widget.listPost[_currentPostIndex + 1]
                              : widget.listPost[_currentPostIndex],
                    ),
                  ),
                )
              ],
            ),
          );
        },
      ),
    );
  }
}

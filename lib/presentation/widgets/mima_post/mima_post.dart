import 'dart:math';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:mima_flutter/core/constants/other_constants.dart';
import 'package:mima_flutter/domain/entities/post/post.dart';
import 'package:mima_flutter/presentation/widgets/mima_loading/mima_loading.dart';
import 'package:mima_flutter/presentation/widgets/mima_post/post_card.dart';

class MimaPost extends StatefulWidget {
  const MimaPost({
    super.key,
    required this.listPost,
    required this.currPostIndex,
    required this.onNextPost,
    required this.onPrevPost,
  });

  final List<Post> listPost;
  final int currPostIndex;
  final VoidCallback onNextPost;
  final VoidCallback onPrevPost;

  @override
  State<MimaPost> createState() => _MimaPostState();
}

class _MimaPostState extends State<MimaPost>
    with SingleTickerProviderStateMixin {
  late AnimationController _flipAnimationController;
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
    )..drive(CurveTween(curve: Curves.easeOut));
  }

  @override
  void dispose() {
    _flipAnimationController.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        // context.push(NotificationScreen.pathName);
      },
      onHorizontalDragDown: (_) => _dragHorizontalDelta = 0.0,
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
      onHorizontalDragEnd: (_) {
        if (_dragDirection == DragDirection.left &&
            _flipAnimationController.value >= 0.5 &&
            widget.currPostIndex < widget.listPost.length - 1) {
          widget.onNextPost();
        } else if (_dragDirection == DragDirection.right &&
            _flipAnimationController.value >= 0.5 &&
            widget.currPostIndex > 0) {
          widget.onPrevPost();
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
            return const MimaLoading();
          }

          return Transform(
            transform: matrix4,
            alignment: Alignment.center,
            child: Stack(
              children: [
                Visibility(
                  visible: angle <= pi / 2,
                  child:
                      PostCard(postInfo: widget.listPost[widget.currPostIndex]),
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
                              widget.currPostIndex > 0
                          ? widget.listPost[widget.currPostIndex - 1]
                          : _dragDirection == DragDirection.left &&
                                  widget.currPostIndex <
                                      widget.listPost.length - 1
                              ? widget.listPost[widget.currPostIndex + 1]
                              : widget.listPost[widget.currPostIndex],
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}

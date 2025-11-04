import 'package:extended_image/extended_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_skeleton_ui/flutter_skeleton_ui.dart';

class AppImage extends StatelessWidget {
  const AppImage({
    super.key,
    required this.imgUrl,
    this.width = 100,
    this.height = 100,
    this.fit = BoxFit.cover,
    this.boxShape = BoxShape.rectangle,
    this.border,
    this.borderRadius,
  });

  final String imgUrl;
  final double width;
  final double height;
  final BoxFit fit;
  final BoxShape boxShape;
  final BoxBorder? border;
  final BorderRadius? borderRadius;

  @override
  Widget build(BuildContext context) {
    return ExtendedImage.network(
      imgUrl,
      width: width,
      height: height,
      fit: fit,
      shape: boxShape,
      border: border,
      borderRadius: borderRadius,
      loadStateChanged: (ExtendedImageState state) {
        if (state.extendedImageLoadState == LoadState.loading) {
          return SkeletonAvatar(
            style: SkeletonAvatarStyle(
              shape: boxShape,
              width: width,
              height: height,
            ),
          );
        }
        if (state.extendedImageLoadState == LoadState.failed) {
          return const Center(child: Icon(Icons.error));
        }
        return null;
      },
    );
  }
}

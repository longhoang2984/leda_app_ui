import 'dart:io';

import 'package:camerawesome/camerawesome_plugin.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:insta_assets_picker/insta_assets_picker.dart';
import 'package:leda_app/commons/gradient.dart';
import 'package:leda_app/gen/assets.gen.dart';
import 'package:leda_app/gen/colors.gen.dart';
import 'package:leda_app/gen/fonts.gen.dart';
import 'package:leda_app/gen/locale_keys.g.dart';
import 'package:path_provider/path_provider.dart';

class CameraPage extends StatefulWidget {
  const CameraPage({super.key});

  @override
  State<CameraPage> createState() => _CameraPageState();
}

class _CameraPageState extends State<CameraPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.black,
      appBar: AppBar(
        backgroundColor: AppColors.black,
        elevation: 0,
        centerTitle: true,
        title: Text(
          LocaleKeys.camera.tr(),
          style: TextStyle(
            color: AppColors.white,
            fontFamily: AppFonts.raleway,
            fontSize: 14,
            fontWeight: FontWeight.w700,
          ),
        ),
        leading: IconButton(
          onPressed: () {
            Navigator.of(context).pop();
          },
          icon: AppAssets.images.icArrowLeft.image(
            height: 12,
            width: 12,
            color: AppColors.white,
          ),
        ),
      ),
      body: Center(
        child: CameraAwesomeBuilder.awesome(
          saveConfig: SaveConfig.photo(
            pathBuilder: (sensors) async {
              final Directory extDir = await getTemporaryDirectory();
              final testDir = await Directory(
                '${extDir.path}/leda_app',
              ).create(recursive: true);
              if (sensors.length == 1) {
                final String filePath =
                    '${testDir.path}/${DateTime.now().millisecondsSinceEpoch}.jpg';
                return SingleCaptureRequest(filePath, sensors.first);
              }
              // Separate pictures taken with front and back camera
              return MultipleCaptureRequest({
                for (final sensor in sensors)
                  sensor:
                      '${testDir.path}/${sensor.position == SensorPosition.front ? 'front_' : "back_"}${DateTime.now().millisecondsSinceEpoch}.jpg',
              });
            },
          ),
          enablePhysicalButton: true,
          sensorConfig: SensorConfig.single(
            aspectRatio: CameraAspectRatios.ratio_4_3,
          ),
          previewFit: CameraPreviewFit.cover,
          previewPadding: EdgeInsets.only(bottom: 150),
          topActionsBuilder: (state) => const SizedBox(),
          bottomActionsBuilder: (state) {
            return AwesomeBottomActions(
              state: state,
              right: AwesomeFlashButton(state: state),
              captureButton: GestureDetector(
                onTap: () {
                  state.when(
                    onPhotoMode: (photoState) {
                      photoState.takePhoto();
                    },
                  );
                },
                child: Container(
                  width: 60,
                  height: 60,
                  decoration: BoxDecoration(
                    gradient: gradient,
                    borderRadius: BorderRadius.circular(30),
                  ),
                  child: Icon(Icons.camera, color: AppColors.white),
                ),
              ),
            );
          },
          onMediaCaptureEvent: (mediaCapture) {
            if (mediaCapture.isPicture &&
                mediaCapture.status == MediaCaptureStatus.success) {
              mediaCapture.captureRequest.when(
                single: (captureRequest) async {
                  if (captureRequest.file != null) {
                    try {
                      final PermissionState ps =
                          await PhotoManager.requestPermissionExtend();
                      if (ps.hasAccess) {
                        AssetEntity assetEntity = await PhotoManager.editor
                            .saveImageWithPath(captureRequest.file!.path);
                        if (mounted && context.mounted) {
                          Navigator.of(context).pop(<AssetEntity>[assetEntity]);
                        }
                      }
                    } finally {}
                  }
                },
              );
            }
          },
        ),
      ),
    );
  }
}

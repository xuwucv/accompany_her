import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:image_cropper/image_cropper.dart';
import 'package:image_picker/image_picker.dart';

class AppImagePicker {
  AppImagePicker({ImagePicker? imagePicker, ImageCropper? imageCropper})
    : _imagePicker = imagePicker ?? ImagePicker(),
      _imageCropper = imageCropper ?? ImageCropper();

  final ImagePicker _imagePicker;
  final ImageCropper _imageCropper;

  Future<Uint8List?> pickSquareImageFromGallery({
    required BuildContext cropperContext,
    required String cropTitle,
    required String cropDoneLabel,
    required String cropCancelLabel,
    required ColorScheme colorScheme,
  }) async {
    final image = await _imagePicker.pickImage(
      source: ImageSource.gallery,
      maxWidth: 512,
      imageQuality: 85,
    );

    if (image == null) {
      return null;
    }

    if (!cropperContext.mounted) {
      return null;
    }

    final croppedImage = await _imageCropper.cropImage(
      sourcePath: image.path,
      maxWidth: 512,
      maxHeight: 512,
      compressQuality: 90,
      aspectRatio: const CropAspectRatio(ratioX: 1, ratioY: 1),
      uiSettings: [
        AndroidUiSettings(
          toolbarTitle: cropTitle,
          toolbarColor: colorScheme.primary,
          toolbarWidgetColor: colorScheme.onPrimary,
          backgroundColor: colorScheme.surface,
          activeControlsWidgetColor: colorScheme.primary,
          cropFrameColor: colorScheme.primary,
          cropGridColor: colorScheme.primary.withValues(alpha: 0.45),
          statusBarLight: false,
          navBarLight: true,
          lockAspectRatio: true,
          initAspectRatio: CropAspectRatioPreset.square,
          aspectRatioPresets: const [CropAspectRatioPreset.square],
        ),
        IOSUiSettings(
          title: cropTitle,
          doneButtonTitle: cropDoneLabel,
          cancelButtonTitle: cropCancelLabel,
          aspectRatioLockEnabled: true,
          resetAspectRatioEnabled: false,
          aspectRatioPickerButtonHidden: true,
          aspectRatioPresets: const [CropAspectRatioPreset.square],
        ),
        WebUiSettings(
          context: cropperContext,
          size: const CropperSize(width: 420, height: 420),
        ),
      ],
    );

    return croppedImage?.readAsBytes();
  }
}

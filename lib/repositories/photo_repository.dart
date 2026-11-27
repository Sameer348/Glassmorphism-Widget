import 'dart:io';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:image_picker/image_picker.dart';

import '../core/errors/app_error.dart';
import '../core/logging/app_logger.dart';
import 'native_widget_repository.dart';

/// Picks photos for photo widgets.
///
/// Uses the system photo picker (Android Photo Picker, iOS PHPicker), which
/// needs no photo-library permission: the app only receives the photos the
/// user selects. Each photo is re-encoded natively (downscaled, without
/// EXIF/GPS metadata) into the widget photo directory under a random name.
/// Photos never leave the device, and native code deletes copies no saved
/// design uses any more.
abstract interface class PhotoRepository {
  /// Returns stored file names, or an empty list if the user cancelled.
  Future<List<String>> pickPhotos({required int count});
}

class DevicePhotoRepository implements PhotoRepository {
  DevicePhotoRepository(this._native, {ImagePicker? picker})
    : _picker = picker ?? ImagePicker();

  final NativeWidgetRepository _native;
  final ImagePicker _picker;

  @override
  Future<List<String>> pickPhotos({required int count}) async {
    final directory = await _native.photoDirectory();
    if (directory == null) {
      throw const WidgetError('Photo widgets are not available here');
    }
    // requestFullMetadata: false avoids photo-library permission prompts;
    // resizing and metadata removal happen natively in importPhoto.
    final picked = count <= 1
        ? [
            ?await _picker.pickImage(
              source: ImageSource.gallery,
              requestFullMetadata: false,
            ),
          ]
        : await _picker.pickMultiImage(
            limit: count,
            requestFullMetadata: false,
          );

    final names = <String>[];
    for (final file in picked.take(count)) {
      try {
        final name = await _native.importPhoto(file.path);
        if (name == null) {
          throw const StorageError('Photo import returned no file');
        }
        names.add(name);
      } on WidgetError catch (error) {
        throw StorageError('Could not store a photo', cause: error);
      } finally {
        // The picker's temporary copy is no longer needed.
        try {
          await File(file.path).delete();
        } on FileSystemException {
          AppLogger.debug('Photos', 'Temporary picker file already gone');
        }
      }
    }
    return names;
  }
}

final photoRepositoryProvider = Provider<PhotoRepository>(
  (ref) => DevicePhotoRepository(ref.watch(nativeWidgetRepositoryProvider)),
);

/// Where widget photos live; null where photo widgets aren't supported.
final photoDirectoryProvider = FutureProvider<String?>((ref) async {
  try {
    return await ref.watch(nativeWidgetRepositoryProvider).photoDirectory();
  } on Object {
    return null;
  }
});

/// Current calendar permission. Invalidate after requesting.
final calendarAccessProvider = FutureProvider<CalendarAccess>((ref) async {
  try {
    return await ref.watch(nativeWidgetRepositoryProvider).calendarAccess();
  } on Object {
    return CalendarAccess.unavailable;
  }
});

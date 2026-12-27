import 'dart:io';
import 'dart:typed_data';

import 'package:bookloop_client/bookloop_client.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_image_compress/flutter_image_compress.dart';
import 'package:image_picker/image_picker.dart';
import 'package:path_provider/path_provider.dart';

class UploadedImageResult {
  final String publicUrl;
  final String storagePath;

  const UploadedImageResult({
    required this.publicUrl,
    required this.storagePath,
  });
}

/// Handles picking, compressing, and uploading photographs to Serverpod CloudStorage
/// with progress reporting and clean error handling.
class ImageUploadService {
  final Client client;
  final ImagePicker _picker = ImagePicker();

  ImageUploadService(this.client);

  Future<XFile?> pickImage({required ImageSource source}) {
    return _picker.pickImage(
      source: source,
      maxWidth: 1600,
      maxHeight: 1600,
      imageQuality: 85,
    );
  }

  Future<List<XFile>> pickMultipleImages({int limit = 6}) {
    return _picker.pickMultiImage(
      maxWidth: 1600,
      maxHeight: 1600,
      imageQuality: 85,
      limit: limit,
    );
  }

  /// Compresses an image file to JPEG (~75% quality, <= 1280px) before upload.
  Future<Uint8List> compressImage(XFile file) async {
    final originalBytes = await file.readAsBytes();
    if (kIsWeb || Platform.isWindows || Platform.isLinux) {
      return originalBytes;
    }
    try {
      final tempDir = await getTemporaryDirectory();
      final outPath =
          '${tempDir.path}/bl_${DateTime.now().microsecondsSinceEpoch}.jpg';
      final compressed = await FlutterImageCompress.compressAndGetFile(
        file.path,
        outPath,
        minWidth: 1280,
        minHeight: 1280,
        quality: 75,
        format: CompressFormat.jpeg,
      );
      if (compressed != null) {
        final bytes = await compressed.readAsBytes();
        try {
          await File(outPath).delete();
        } catch (_) {}
        return bytes;
      }
    } catch (_) {}
    return originalBytes;
  }

  /// Compresses and uploads an image to Serverpod's `'public'` storage bucket.
  Future<UploadedImageResult> uploadImage({
    required XFile file,
    required String folder,
    ValueChanged<double>? onProgress,
  }) async {
    onProgress?.call(0.1);
    final bytes = await compressImage(file);
    onProgress?.call(0.35);

    final signature = await client.upload.getUploadDescription(
      folder: folder,
      fileExtension: 'jpg',
    );
    onProgress?.call(0.5);

    final uploader = FileUploader(signature.uploadDescription);
    final uploaded = await uploader.uploadByteData(ByteData.sublistView(bytes));
    if (!uploaded) {
      throw Exception('Image upload failed while transferring bytes.');
    }
    onProgress?.call(0.85);

    final verifiedUrl = await client.upload.verifyUpload(signature.storagePath);
    onProgress?.call(1.0);

    return UploadedImageResult(
      publicUrl: verifiedUrl,
      storagePath: signature.storagePath,
    );
  }
}

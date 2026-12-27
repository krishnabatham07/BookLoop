import 'package:serverpod/serverpod.dart';

import '../business/auth_guard.dart';
import '../generated/protocol.dart';

/// Handles authenticated image upload URLs through Serverpod's configured
/// CloudStorage ('public' bucket — Serverpod Cloud object storage in production,
/// DatabaseCloudStorage fallback in local dev).
class UploadEndpoint extends Endpoint {
  static const Set<String> _allowedFolders = {'listings', 'avatars', 'chat'};
  static const Set<String> _allowedExtensions = {'jpg', 'jpeg', 'png', 'webp'};

  /// Requests a direct upload description for an authenticated user.
  Future<UploadSignature> getUploadDescription(
    Session session, {
    required String folder,
    required String fileExtension,
  }) async {
    final profile = await AuthGuard.requireProfile(session);
    final cleanFolder = folder.trim().toLowerCase();
    final cleanExt = fileExtension.trim().toLowerCase().replaceFirst('.', '');

    if (!_allowedFolders.contains(cleanFolder)) {
      throw BookLoopException(
        message: 'Unsupported upload folder: $folder.',
        code: 'invalid_folder',
      );
    }
    if (!_allowedExtensions.contains(cleanExt)) {
      throw BookLoopException(
        message: 'Only JPG, PNG, and WebP images are allowed.',
        code: 'invalid_file_type',
      );
    }

    final uniqueName = const Uuid().v4();
    final storagePath = 'uploads/$cleanFolder/${profile.id}/$uniqueName.$cleanExt';

    final uploadDescription = await session.storage
        .createDirectFileUploadDescription(
          storageId: 'public',
          path: storagePath,
        );
    if (uploadDescription == null) {
      throw BookLoopException(
        message: 'Failed to prepare file upload. Please try again.',
        code: 'upload_init_failed',
      );
    }

    final publicUri = await session.storage.getPublicUrl(
      storageId: 'public',
      path: storagePath,
    );

    return UploadSignature(
      storagePath: storagePath,
      uploadDescription: uploadDescription,
      publicUrl: publicUri?.toString(),
    );
  }

  /// Verifies that the direct upload completed and returns the public download URL.
  Future<String> verifyUpload(Session session, String storagePath) async {
    final profile = await AuthGuard.requireProfile(session);
    _assertPathOwnership(storagePath, profile);

    final ok = await session.storage.verifyDirectFileUpload(
      storageId: 'public',
      path: storagePath,
    );
    if (!ok) {
      throw BookLoopException(
        message: 'Uploaded file could not be verified.',
        code: 'upload_verify_failed',
      );
    }

    final publicUri = await session.storage.getPublicUrl(
      storageId: 'public',
      path: storagePath,
    );
    if (publicUri == null) {
      throw BookLoopException(
        message: 'Unable to resolve public URL for uploaded image.',
        code: 'upload_url_missing',
      );
    }
    return publicUri.toString();
  }

  /// Deletes an uploaded file owned by the caller (or any file for admins).
  Future<bool> deleteUploadedFile(Session session, String storagePath) async {
    final profile = await AuthGuard.requireProfile(session);
    _assertPathOwnership(storagePath, profile);

    await session.storage.deleteFile(
      storageId: 'public',
      path: storagePath,
    );
    return true;
  }

  void _assertPathOwnership(String storagePath, UserProfile actor) {
    if (actor.role == 'admin') return;
    final segments = storagePath.split('/');
    if (segments.length < 4 ||
        segments[0] != 'uploads' ||
        segments[2] != '${actor.id}') {
      throw BookLoopException(
        message: 'You do not have permission to access this upload path.',
        code: 'forbidden',
      );
    }
  }
}

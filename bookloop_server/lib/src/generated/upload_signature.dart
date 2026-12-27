/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member

// ignore_for_file: no_leading_underscores_for_library_prefixes

import 'package:serverpod/serverpod.dart' as _i1;

abstract class UploadSignature
    implements _i1.SerializableModel, _i1.ProtocolSerialization {
  UploadSignature._({
    required this.storagePath,
    required this.uploadDescription,
    this.publicUrl,
  });

  factory UploadSignature({
    required String storagePath,
    required String uploadDescription,
    String? publicUrl,
  }) = _UploadSignatureImpl;

  factory UploadSignature.fromJson(Map<String, dynamic> jsonSerialization) {
    return UploadSignature(
      storagePath: jsonSerialization['storagePath'] as String,
      uploadDescription: jsonSerialization['uploadDescription'] as String,
      publicUrl: jsonSerialization['publicUrl'] as String?,
    );
  }

  String storagePath;

  String uploadDescription;

  String? publicUrl;

  /// Returns a shallow copy of this [UploadSignature]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  UploadSignature copyWith({
    String? storagePath,
    String? uploadDescription,
    String? publicUrl,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'UploadSignature',
      'storagePath': storagePath,
      'uploadDescription': uploadDescription,
      if (publicUrl != null) 'publicUrl': publicUrl,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'UploadSignature',
      'storagePath': storagePath,
      'uploadDescription': uploadDescription,
      if (publicUrl != null) 'publicUrl': publicUrl,
    };
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _UploadSignatureImpl extends UploadSignature {
  _UploadSignatureImpl({
    required String storagePath,
    required String uploadDescription,
    String? publicUrl,
  }) : super._(
         storagePath: storagePath,
         uploadDescription: uploadDescription,
         publicUrl: publicUrl,
       );

  /// Returns a shallow copy of this [UploadSignature]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  UploadSignature copyWith({
    String? storagePath,
    String? uploadDescription,
    Object? publicUrl = _Undefined,
  }) {
    return UploadSignature(
      storagePath: storagePath ?? this.storagePath,
      uploadDescription: uploadDescription ?? this.uploadDescription,
      publicUrl: publicUrl is String? ? publicUrl : this.publicUrl,
    );
  }
}

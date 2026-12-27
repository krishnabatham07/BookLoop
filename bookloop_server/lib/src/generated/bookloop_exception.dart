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

abstract class BookLoopException
    implements
        _i1.SerializableException,
        _i1.SerializableModel,
        _i1.ProtocolSerialization {
  BookLoopException._({
    required this.message,
    required this.code,
  });

  factory BookLoopException({
    required String message,
    required String code,
  }) = _BookLoopExceptionImpl;

  factory BookLoopException.fromJson(Map<String, dynamic> jsonSerialization) {
    return BookLoopException(
      message: jsonSerialization['message'] as String,
      code: jsonSerialization['code'] as String,
    );
  }

  String message;

  String code;

  /// Returns a shallow copy of this [BookLoopException]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  BookLoopException copyWith({
    String? message,
    String? code,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'BookLoopException',
      'message': message,
      'code': code,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'BookLoopException',
      'message': message,
      'code': code,
    };
  }

  @override
  String toString() {
    return 'BookLoopException(message: $message, code: $code)';
  }
}

class _BookLoopExceptionImpl extends BookLoopException {
  _BookLoopExceptionImpl({
    required String message,
    required String code,
  }) : super._(
         message: message,
         code: code,
       );

  /// Returns a shallow copy of this [BookLoopException]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  BookLoopException copyWith({
    String? message,
    String? code,
  }) {
    return BookLoopException(
      message: message ?? this.message,
      code: code ?? this.code,
    );
  }
}

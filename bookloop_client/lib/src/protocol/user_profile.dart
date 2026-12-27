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

import 'package:serverpod_client/serverpod_client.dart' as _i1;

abstract class UserProfile implements _i1.SerializableModel {
  UserProfile._({
    this.id,
    required this.authUserId,
    required this.name,
    required this.email,
    this.profileImage,
    this.collegeId,
    this.branch,
    this.academicYear,
    String? role,
    String? verificationStatus,
    this.verificationNotes,
    bool? isSuspended,
    this.fcmToken,
    bool? notificationsEnabled,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) : role = role ?? 'student',
       verificationStatus = verificationStatus ?? 'unverified',
       isSuspended = isSuspended ?? false,
       notificationsEnabled = notificationsEnabled ?? true,
       createdAt = createdAt ?? DateTime.now(),
       updatedAt = updatedAt ?? DateTime.now();

  factory UserProfile({
    int? id,
    required String authUserId,
    required String name,
    required String email,
    String? profileImage,
    int? collegeId,
    String? branch,
    String? academicYear,
    String? role,
    String? verificationStatus,
    String? verificationNotes,
    bool? isSuspended,
    String? fcmToken,
    bool? notificationsEnabled,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) = _UserProfileImpl;

  factory UserProfile.fromJson(Map<String, dynamic> jsonSerialization) {
    return UserProfile(
      id: jsonSerialization['id'] as int?,
      authUserId: jsonSerialization['authUserId'] as String,
      name: jsonSerialization['name'] as String,
      email: jsonSerialization['email'] as String,
      profileImage: jsonSerialization['profileImage'] as String?,
      collegeId: jsonSerialization['collegeId'] as int?,
      branch: jsonSerialization['branch'] as String?,
      academicYear: jsonSerialization['academicYear'] as String?,
      role: jsonSerialization['role'] as String?,
      verificationStatus: jsonSerialization['verificationStatus'] as String?,
      verificationNotes: jsonSerialization['verificationNotes'] as String?,
      isSuspended: jsonSerialization['isSuspended'] == null
          ? null
          : _i1.BoolJsonExtension.fromJson(jsonSerialization['isSuspended']),
      fcmToken: jsonSerialization['fcmToken'] as String?,
      notificationsEnabled: jsonSerialization['notificationsEnabled'] == null
          ? null
          : _i1.BoolJsonExtension.fromJson(
              jsonSerialization['notificationsEnabled'],
            ),
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _i1.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
      updatedAt: jsonSerialization['updatedAt'] == null
          ? null
          : _i1.DateTimeJsonExtension.fromJson(jsonSerialization['updatedAt']),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  String authUserId;

  String name;

  String email;

  String? profileImage;

  int? collegeId;

  String? branch;

  String? academicYear;

  String role;

  String verificationStatus;

  String? verificationNotes;

  bool isSuspended;

  String? fcmToken;

  bool notificationsEnabled;

  DateTime createdAt;

  DateTime updatedAt;

  /// Returns a shallow copy of this [UserProfile]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  UserProfile copyWith({
    int? id,
    String? authUserId,
    String? name,
    String? email,
    String? profileImage,
    int? collegeId,
    String? branch,
    String? academicYear,
    String? role,
    String? verificationStatus,
    String? verificationNotes,
    bool? isSuspended,
    String? fcmToken,
    bool? notificationsEnabled,
    DateTime? createdAt,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'UserProfile',
      if (id != null) 'id': id,
      'authUserId': authUserId,
      'name': name,
      'email': email,
      if (profileImage != null) 'profileImage': profileImage,
      if (collegeId != null) 'collegeId': collegeId,
      if (branch != null) 'branch': branch,
      if (academicYear != null) 'academicYear': academicYear,
      'role': role,
      'verificationStatus': verificationStatus,
      if (verificationNotes != null) 'verificationNotes': verificationNotes,
      'isSuspended': isSuspended,
      if (fcmToken != null) 'fcmToken': fcmToken,
      'notificationsEnabled': notificationsEnabled,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _UserProfileImpl extends UserProfile {
  _UserProfileImpl({
    int? id,
    required String authUserId,
    required String name,
    required String email,
    String? profileImage,
    int? collegeId,
    String? branch,
    String? academicYear,
    String? role,
    String? verificationStatus,
    String? verificationNotes,
    bool? isSuspended,
    String? fcmToken,
    bool? notificationsEnabled,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) : super._(
         id: id,
         authUserId: authUserId,
         name: name,
         email: email,
         profileImage: profileImage,
         collegeId: collegeId,
         branch: branch,
         academicYear: academicYear,
         role: role,
         verificationStatus: verificationStatus,
         verificationNotes: verificationNotes,
         isSuspended: isSuspended,
         fcmToken: fcmToken,
         notificationsEnabled: notificationsEnabled,
         createdAt: createdAt,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [UserProfile]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  UserProfile copyWith({
    Object? id = _Undefined,
    String? authUserId,
    String? name,
    String? email,
    Object? profileImage = _Undefined,
    Object? collegeId = _Undefined,
    Object? branch = _Undefined,
    Object? academicYear = _Undefined,
    String? role,
    String? verificationStatus,
    Object? verificationNotes = _Undefined,
    bool? isSuspended,
    Object? fcmToken = _Undefined,
    bool? notificationsEnabled,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return UserProfile(
      id: id is int? ? id : this.id,
      authUserId: authUserId ?? this.authUserId,
      name: name ?? this.name,
      email: email ?? this.email,
      profileImage: profileImage is String? ? profileImage : this.profileImage,
      collegeId: collegeId is int? ? collegeId : this.collegeId,
      branch: branch is String? ? branch : this.branch,
      academicYear: academicYear is String? ? academicYear : this.academicYear,
      role: role ?? this.role,
      verificationStatus: verificationStatus ?? this.verificationStatus,
      verificationNotes: verificationNotes is String?
          ? verificationNotes
          : this.verificationNotes,
      isSuspended: isSuspended ?? this.isSuspended,
      fcmToken: fcmToken is String? ? fcmToken : this.fcmToken,
      notificationsEnabled: notificationsEnabled ?? this.notificationsEnabled,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}

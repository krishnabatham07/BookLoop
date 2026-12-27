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

abstract class Book implements _i1.SerializableModel {
  Book._({
    this.id,
    required this.title,
    required this.author,
    this.isbn,
    this.edition,
    required this.category,
    this.subject,
  });

  factory Book({
    int? id,
    required String title,
    required String author,
    String? isbn,
    String? edition,
    required String category,
    String? subject,
  }) = _BookImpl;

  factory Book.fromJson(Map<String, dynamic> jsonSerialization) {
    return Book(
      id: jsonSerialization['id'] as int?,
      title: jsonSerialization['title'] as String,
      author: jsonSerialization['author'] as String,
      isbn: jsonSerialization['isbn'] as String?,
      edition: jsonSerialization['edition'] as String?,
      category: jsonSerialization['category'] as String,
      subject: jsonSerialization['subject'] as String?,
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  String title;

  String author;

  String? isbn;

  String? edition;

  String category;

  String? subject;

  /// Returns a shallow copy of this [Book]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  Book copyWith({
    int? id,
    String? title,
    String? author,
    String? isbn,
    String? edition,
    String? category,
    String? subject,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Book',
      if (id != null) 'id': id,
      'title': title,
      'author': author,
      if (isbn != null) 'isbn': isbn,
      if (edition != null) 'edition': edition,
      'category': category,
      if (subject != null) 'subject': subject,
    };
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _BookImpl extends Book {
  _BookImpl({
    int? id,
    required String title,
    required String author,
    String? isbn,
    String? edition,
    required String category,
    String? subject,
  }) : super._(
         id: id,
         title: title,
         author: author,
         isbn: isbn,
         edition: edition,
         category: category,
         subject: subject,
       );

  /// Returns a shallow copy of this [Book]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  Book copyWith({
    Object? id = _Undefined,
    String? title,
    String? author,
    Object? isbn = _Undefined,
    Object? edition = _Undefined,
    String? category,
    Object? subject = _Undefined,
  }) {
    return Book(
      id: id is int? ? id : this.id,
      title: title ?? this.title,
      author: author ?? this.author,
      isbn: isbn is String? ? isbn : this.isbn,
      edition: edition is String? ? edition : this.edition,
      category: category ?? this.category,
      subject: subject is String? ? subject : this.subject,
    );
  }
}

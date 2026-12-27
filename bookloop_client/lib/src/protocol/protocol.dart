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
import 'admin_stats.dart' as _i2;
import 'app_notification.dart' as _i3;
import 'book.dart' as _i4;
import 'book_transaction.dart' as _i5;
import 'bookloop_exception.dart' as _i6;
import 'college.dart' as _i7;
import 'conversation.dart' as _i8;
import 'conversation_summary.dart' as _i9;
import 'favourite.dart' as _i10;
import 'greetings/greeting.dart' as _i11;
import 'health_status.dart' as _i12;
import 'listing.dart' as _i13;
import 'listing_detail.dart' as _i14;
import 'listing_image.dart' as _i15;
import 'listing_input.dart' as _i16;
import 'message.dart' as _i17;
import 'offer.dart' as _i18;
import 'offer_detail.dart' as _i19;
import 'paginated_listings.dart' as _i20;
import 'rental_record.dart' as _i21;
import 'report.dart' as _i22;
import 'review.dart' as _i23;
import 'search_filters_meta.dart' as _i24;
import 'seller_profile_summary.dart' as _i25;
import 'transaction_detail.dart' as _i26;
import 'upload_signature.dart' as _i27;
import 'user_profile.dart' as _i28;
import 'package:bookloop_client/src/protocol/user_profile.dart' as _i29;
import 'package:bookloop_client/src/protocol/report.dart' as _i30;
import 'package:bookloop_client/src/protocol/conversation_summary.dart' as _i31;
import 'package:bookloop_client/src/protocol/message.dart' as _i32;
import 'package:bookloop_client/src/protocol/college.dart' as _i33;
import 'package:bookloop_client/src/protocol/listing_detail.dart' as _i34;
import 'package:bookloop_client/src/protocol/app_notification.dart' as _i35;
import 'package:bookloop_client/src/protocol/offer_detail.dart' as _i36;
import 'package:bookloop_client/src/protocol/rental_record.dart' as _i37;
import 'package:bookloop_client/src/protocol/review.dart' as _i38;
import 'package:bookloop_client/src/protocol/transaction_detail.dart' as _i39;
import 'package:serverpod_auth_idp_client/serverpod_auth_idp_client.dart'
    as _i40;
import 'package:serverpod_auth_core_client/serverpod_auth_core_client.dart'
    as _i41;
export 'admin_stats.dart';
export 'app_notification.dart';
export 'book.dart';
export 'book_transaction.dart';
export 'bookloop_exception.dart';
export 'college.dart';
export 'conversation.dart';
export 'conversation_summary.dart';
export 'favourite.dart';
export 'greetings/greeting.dart';
export 'health_status.dart';
export 'listing.dart';
export 'listing_detail.dart';
export 'listing_image.dart';
export 'listing_input.dart';
export 'message.dart';
export 'offer.dart';
export 'offer_detail.dart';
export 'paginated_listings.dart';
export 'rental_record.dart';
export 'report.dart';
export 'review.dart';
export 'search_filters_meta.dart';
export 'seller_profile_summary.dart';
export 'transaction_detail.dart';
export 'upload_signature.dart';
export 'user_profile.dart';
export 'client.dart';

class Protocol extends _i1.SerializationManager {
  Protocol._();

  factory Protocol() => _instance;

  static final Protocol _instance = Protocol._();

  static String? getClassNameFromObjectJson(dynamic data) {
    if (data is! Map) return null;
    final className = data['__className__'] as String?;
    return className;
  }

  @override
  T deserialize<T>(
    dynamic data, [
    Type? t,
  ]) {
    t ??= T;

    final dataClassName = getClassNameFromObjectJson(data);
    if (dataClassName != null && dataClassName != getClassNameForType(t)) {
      try {
        return deserializeByClassName({
          'className': dataClassName,
          'data': data,
        });
      } on FormatException catch (_) {
        // If the className is not recognized (e.g., older client receiving
        // data with a new subtype), fall back to deserializing without the
        // className, using the expected type T.
      }
    }

    if (t == _i2.AdminStats) {
      return _i2.AdminStats.fromJson(data) as T;
    }
    if (t == _i3.AppNotification) {
      return _i3.AppNotification.fromJson(data) as T;
    }
    if (t == _i4.Book) {
      return _i4.Book.fromJson(data) as T;
    }
    if (t == _i5.BookTransaction) {
      return _i5.BookTransaction.fromJson(data) as T;
    }
    if (t == _i6.BookLoopException) {
      return _i6.BookLoopException.fromJson(data) as T;
    }
    if (t == _i7.College) {
      return _i7.College.fromJson(data) as T;
    }
    if (t == _i8.Conversation) {
      return _i8.Conversation.fromJson(data) as T;
    }
    if (t == _i9.ConversationSummary) {
      return _i9.ConversationSummary.fromJson(data) as T;
    }
    if (t == _i10.Favourite) {
      return _i10.Favourite.fromJson(data) as T;
    }
    if (t == _i11.Greeting) {
      return _i11.Greeting.fromJson(data) as T;
    }
    if (t == _i12.HealthStatus) {
      return _i12.HealthStatus.fromJson(data) as T;
    }
    if (t == _i13.Listing) {
      return _i13.Listing.fromJson(data) as T;
    }
    if (t == _i14.ListingDetail) {
      return _i14.ListingDetail.fromJson(data) as T;
    }
    if (t == _i15.ListingImage) {
      return _i15.ListingImage.fromJson(data) as T;
    }
    if (t == _i16.ListingInput) {
      return _i16.ListingInput.fromJson(data) as T;
    }
    if (t == _i17.Message) {
      return _i17.Message.fromJson(data) as T;
    }
    if (t == _i18.Offer) {
      return _i18.Offer.fromJson(data) as T;
    }
    if (t == _i19.OfferDetail) {
      return _i19.OfferDetail.fromJson(data) as T;
    }
    if (t == _i20.PaginatedListings) {
      return _i20.PaginatedListings.fromJson(data) as T;
    }
    if (t == _i21.RentalRecord) {
      return _i21.RentalRecord.fromJson(data) as T;
    }
    if (t == _i22.Report) {
      return _i22.Report.fromJson(data) as T;
    }
    if (t == _i23.Review) {
      return _i23.Review.fromJson(data) as T;
    }
    if (t == _i24.SearchFiltersMeta) {
      return _i24.SearchFiltersMeta.fromJson(data) as T;
    }
    if (t == _i25.SellerProfileSummary) {
      return _i25.SellerProfileSummary.fromJson(data) as T;
    }
    if (t == _i26.TransactionDetail) {
      return _i26.TransactionDetail.fromJson(data) as T;
    }
    if (t == _i27.UploadSignature) {
      return _i27.UploadSignature.fromJson(data) as T;
    }
    if (t == _i28.UserProfile) {
      return _i28.UserProfile.fromJson(data) as T;
    }
    if (t == _i1.getType<_i2.AdminStats?>()) {
      return (data != null ? _i2.AdminStats.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i3.AppNotification?>()) {
      return (data != null ? _i3.AppNotification.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i4.Book?>()) {
      return (data != null ? _i4.Book.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i5.BookTransaction?>()) {
      return (data != null ? _i5.BookTransaction.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i6.BookLoopException?>()) {
      return (data != null ? _i6.BookLoopException.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i7.College?>()) {
      return (data != null ? _i7.College.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i8.Conversation?>()) {
      return (data != null ? _i8.Conversation.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i9.ConversationSummary?>()) {
      return (data != null ? _i9.ConversationSummary.fromJson(data) : null)
          as T;
    }
    if (t == _i1.getType<_i10.Favourite?>()) {
      return (data != null ? _i10.Favourite.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i11.Greeting?>()) {
      return (data != null ? _i11.Greeting.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i12.HealthStatus?>()) {
      return (data != null ? _i12.HealthStatus.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i13.Listing?>()) {
      return (data != null ? _i13.Listing.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i14.ListingDetail?>()) {
      return (data != null ? _i14.ListingDetail.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i15.ListingImage?>()) {
      return (data != null ? _i15.ListingImage.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i16.ListingInput?>()) {
      return (data != null ? _i16.ListingInput.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i17.Message?>()) {
      return (data != null ? _i17.Message.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i18.Offer?>()) {
      return (data != null ? _i18.Offer.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i19.OfferDetail?>()) {
      return (data != null ? _i19.OfferDetail.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i20.PaginatedListings?>()) {
      return (data != null ? _i20.PaginatedListings.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i21.RentalRecord?>()) {
      return (data != null ? _i21.RentalRecord.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i22.Report?>()) {
      return (data != null ? _i22.Report.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i23.Review?>()) {
      return (data != null ? _i23.Review.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i24.SearchFiltersMeta?>()) {
      return (data != null ? _i24.SearchFiltersMeta.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i25.SellerProfileSummary?>()) {
      return (data != null ? _i25.SellerProfileSummary.fromJson(data) : null)
          as T;
    }
    if (t == _i1.getType<_i26.TransactionDetail?>()) {
      return (data != null ? _i26.TransactionDetail.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i27.UploadSignature?>()) {
      return (data != null ? _i27.UploadSignature.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i28.UserProfile?>()) {
      return (data != null ? _i28.UserProfile.fromJson(data) : null) as T;
    }
    if (t == List<_i15.ListingImage>) {
      return (data as List)
              .map((e) => deserialize<_i15.ListingImage>(e))
              .toList()
          as T;
    }
    if (t == List<String>) {
      return (data as List).map((e) => deserialize<String>(e)).toList() as T;
    }
    if (t == List<_i14.ListingDetail>) {
      return (data as List)
              .map((e) => deserialize<_i14.ListingDetail>(e))
              .toList()
          as T;
    }
    if (t == List<int>) {
      return (data as List).map((e) => deserialize<int>(e)).toList() as T;
    }
    if (t == List<_i29.UserProfile>) {
      return (data as List)
              .map((e) => deserialize<_i29.UserProfile>(e))
              .toList()
          as T;
    }
    if (t == List<_i30.Report>) {
      return (data as List).map((e) => deserialize<_i30.Report>(e)).toList()
          as T;
    }
    if (t == List<_i31.ConversationSummary>) {
      return (data as List)
              .map((e) => deserialize<_i31.ConversationSummary>(e))
              .toList()
          as T;
    }
    if (t == List<_i32.Message>) {
      return (data as List).map((e) => deserialize<_i32.Message>(e)).toList()
          as T;
    }
    if (t == List<_i33.College>) {
      return (data as List).map((e) => deserialize<_i33.College>(e)).toList()
          as T;
    }
    if (t == List<_i34.ListingDetail>) {
      return (data as List)
              .map((e) => deserialize<_i34.ListingDetail>(e))
              .toList()
          as T;
    }
    if (t == List<_i35.AppNotification>) {
      return (data as List)
              .map((e) => deserialize<_i35.AppNotification>(e))
              .toList()
          as T;
    }
    if (t == List<_i36.OfferDetail>) {
      return (data as List)
              .map((e) => deserialize<_i36.OfferDetail>(e))
              .toList()
          as T;
    }
    if (t == List<_i37.RentalRecord>) {
      return (data as List)
              .map((e) => deserialize<_i37.RentalRecord>(e))
              .toList()
          as T;
    }
    if (t == List<_i38.Review>) {
      return (data as List).map((e) => deserialize<_i38.Review>(e)).toList()
          as T;
    }
    if (t == List<String>) {
      return (data as List).map((e) => deserialize<String>(e)).toList() as T;
    }
    if (t == List<_i39.TransactionDetail>) {
      return (data as List)
              .map((e) => deserialize<_i39.TransactionDetail>(e))
              .toList()
          as T;
    }
    try {
      return _i40.Protocol().deserialize<T>(data, t);
    } on _i1.DeserializationTypeNotFoundException catch (_) {}
    try {
      return _i41.Protocol().deserialize<T>(data, t);
    } on _i1.DeserializationTypeNotFoundException catch (_) {}
    return super.deserialize<T>(data, t);
  }

  static String? getClassNameForType(Type type) {
    return switch (type) {
      _i2.AdminStats => 'AdminStats',
      _i3.AppNotification => 'AppNotification',
      _i4.Book => 'Book',
      _i5.BookTransaction => 'BookTransaction',
      _i6.BookLoopException => 'BookLoopException',
      _i7.College => 'College',
      _i8.Conversation => 'Conversation',
      _i9.ConversationSummary => 'ConversationSummary',
      _i10.Favourite => 'Favourite',
      _i11.Greeting => 'Greeting',
      _i12.HealthStatus => 'HealthStatus',
      _i13.Listing => 'Listing',
      _i14.ListingDetail => 'ListingDetail',
      _i15.ListingImage => 'ListingImage',
      _i16.ListingInput => 'ListingInput',
      _i17.Message => 'Message',
      _i18.Offer => 'Offer',
      _i19.OfferDetail => 'OfferDetail',
      _i20.PaginatedListings => 'PaginatedListings',
      _i21.RentalRecord => 'RentalRecord',
      _i22.Report => 'Report',
      _i23.Review => 'Review',
      _i24.SearchFiltersMeta => 'SearchFiltersMeta',
      _i25.SellerProfileSummary => 'SellerProfileSummary',
      _i26.TransactionDetail => 'TransactionDetail',
      _i27.UploadSignature => 'UploadSignature',
      _i28.UserProfile => 'UserProfile',
      _ => null,
    };
  }

  @override
  String? getClassNameForObject(Object? data) {
    String? className = super.getClassNameForObject(data);
    if (className != null) return className;

    if (data is Map<String, dynamic> && data['__className__'] is String) {
      return (data['__className__'] as String).replaceFirst('bookloop.', '');
    }

    switch (data) {
      case _i2.AdminStats():
        return 'AdminStats';
      case _i3.AppNotification():
        return 'AppNotification';
      case _i4.Book():
        return 'Book';
      case _i5.BookTransaction():
        return 'BookTransaction';
      case _i6.BookLoopException():
        return 'BookLoopException';
      case _i7.College():
        return 'College';
      case _i8.Conversation():
        return 'Conversation';
      case _i9.ConversationSummary():
        return 'ConversationSummary';
      case _i10.Favourite():
        return 'Favourite';
      case _i11.Greeting():
        return 'Greeting';
      case _i12.HealthStatus():
        return 'HealthStatus';
      case _i13.Listing():
        return 'Listing';
      case _i14.ListingDetail():
        return 'ListingDetail';
      case _i15.ListingImage():
        return 'ListingImage';
      case _i16.ListingInput():
        return 'ListingInput';
      case _i17.Message():
        return 'Message';
      case _i18.Offer():
        return 'Offer';
      case _i19.OfferDetail():
        return 'OfferDetail';
      case _i20.PaginatedListings():
        return 'PaginatedListings';
      case _i21.RentalRecord():
        return 'RentalRecord';
      case _i22.Report():
        return 'Report';
      case _i23.Review():
        return 'Review';
      case _i24.SearchFiltersMeta():
        return 'SearchFiltersMeta';
      case _i25.SellerProfileSummary():
        return 'SellerProfileSummary';
      case _i26.TransactionDetail():
        return 'TransactionDetail';
      case _i27.UploadSignature():
        return 'UploadSignature';
      case _i28.UserProfile():
        return 'UserProfile';
    }
    className = _i40.Protocol().getClassNameForObject(data);
    if (className != null) {
      return 'serverpod_auth_idp.$className';
    }
    className = _i41.Protocol().getClassNameForObject(data);
    if (className != null) {
      return 'serverpod_auth_core.$className';
    }
    return null;
  }

  @override
  dynamic deserializeByClassName(Map<String, dynamic> data) {
    var dataClassName = data['className'];
    if (dataClassName is! String) {
      return super.deserializeByClassName(data);
    }
    if (dataClassName == 'AdminStats') {
      return deserialize<_i2.AdminStats>(data['data']);
    }
    if (dataClassName == 'AppNotification') {
      return deserialize<_i3.AppNotification>(data['data']);
    }
    if (dataClassName == 'Book') {
      return deserialize<_i4.Book>(data['data']);
    }
    if (dataClassName == 'BookTransaction') {
      return deserialize<_i5.BookTransaction>(data['data']);
    }
    if (dataClassName == 'BookLoopException') {
      return deserialize<_i6.BookLoopException>(data['data']);
    }
    if (dataClassName == 'College') {
      return deserialize<_i7.College>(data['data']);
    }
    if (dataClassName == 'Conversation') {
      return deserialize<_i8.Conversation>(data['data']);
    }
    if (dataClassName == 'ConversationSummary') {
      return deserialize<_i9.ConversationSummary>(data['data']);
    }
    if (dataClassName == 'Favourite') {
      return deserialize<_i10.Favourite>(data['data']);
    }
    if (dataClassName == 'Greeting') {
      return deserialize<_i11.Greeting>(data['data']);
    }
    if (dataClassName == 'HealthStatus') {
      return deserialize<_i12.HealthStatus>(data['data']);
    }
    if (dataClassName == 'Listing') {
      return deserialize<_i13.Listing>(data['data']);
    }
    if (dataClassName == 'ListingDetail') {
      return deserialize<_i14.ListingDetail>(data['data']);
    }
    if (dataClassName == 'ListingImage') {
      return deserialize<_i15.ListingImage>(data['data']);
    }
    if (dataClassName == 'ListingInput') {
      return deserialize<_i16.ListingInput>(data['data']);
    }
    if (dataClassName == 'Message') {
      return deserialize<_i17.Message>(data['data']);
    }
    if (dataClassName == 'Offer') {
      return deserialize<_i18.Offer>(data['data']);
    }
    if (dataClassName == 'OfferDetail') {
      return deserialize<_i19.OfferDetail>(data['data']);
    }
    if (dataClassName == 'PaginatedListings') {
      return deserialize<_i20.PaginatedListings>(data['data']);
    }
    if (dataClassName == 'RentalRecord') {
      return deserialize<_i21.RentalRecord>(data['data']);
    }
    if (dataClassName == 'Report') {
      return deserialize<_i22.Report>(data['data']);
    }
    if (dataClassName == 'Review') {
      return deserialize<_i23.Review>(data['data']);
    }
    if (dataClassName == 'SearchFiltersMeta') {
      return deserialize<_i24.SearchFiltersMeta>(data['data']);
    }
    if (dataClassName == 'SellerProfileSummary') {
      return deserialize<_i25.SellerProfileSummary>(data['data']);
    }
    if (dataClassName == 'TransactionDetail') {
      return deserialize<_i26.TransactionDetail>(data['data']);
    }
    if (dataClassName == 'UploadSignature') {
      return deserialize<_i27.UploadSignature>(data['data']);
    }
    if (dataClassName == 'UserProfile') {
      return deserialize<_i28.UserProfile>(data['data']);
    }
    if (dataClassName.startsWith('serverpod_auth_idp.')) {
      data['className'] = dataClassName.substring(19);
      return _i40.Protocol().deserializeByClassName(data);
    }
    if (dataClassName.startsWith('serverpod_auth_core.')) {
      data['className'] = dataClassName.substring(20);
      return _i41.Protocol().deserializeByClassName(data);
    }
    return super.deserializeByClassName(data);
  }

  /// Maps any `Record`s known to this [Protocol] to their JSON representation
  ///
  /// Throws in case the record type is not known.
  ///
  /// This method will return `null` (only) for `null` inputs.
  Map<String, dynamic>? mapRecordToJson(Record? record) {
    if (record == null) {
      return null;
    }
    try {
      return _i40.Protocol().mapRecordToJson(record);
    } catch (_) {}
    try {
      return _i41.Protocol().mapRecordToJson(record);
    } catch (_) {}
    throw Exception('Unsupported record type ${record.runtimeType}');
  }
}

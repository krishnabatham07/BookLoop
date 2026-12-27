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

import 'package:serverpod_auth_idp_client/serverpod_auth_idp_client.dart'
    as _i1;
import 'package:serverpod_client/serverpod_client.dart' as _i2;
import 'dart:async' as _i3;
import 'package:serverpod_auth_core_client/serverpod_auth_core_client.dart'
    as _i4;
import 'package:bookloop_client/src/protocol/admin_stats.dart' as _i5;
import 'package:bookloop_client/src/protocol/user_profile.dart' as _i6;
import 'package:bookloop_client/src/protocol/report.dart' as _i7;
import 'package:bookloop_client/src/protocol/college.dart' as _i8;
import 'package:bookloop_client/src/protocol/conversation.dart' as _i9;
import 'package:bookloop_client/src/protocol/conversation_summary.dart' as _i10;
import 'package:bookloop_client/src/protocol/message.dart' as _i11;
import 'package:bookloop_client/src/protocol/paginated_listings.dart' as _i12;
import 'package:bookloop_client/src/protocol/health_status.dart' as _i13;
import 'package:bookloop_client/src/protocol/listing_detail.dart' as _i14;
import 'package:bookloop_client/src/protocol/listing_input.dart' as _i15;
import 'package:bookloop_client/src/protocol/app_notification.dart' as _i16;
import 'package:bookloop_client/src/protocol/offer.dart' as _i17;
import 'package:bookloop_client/src/protocol/offer_detail.dart' as _i18;
import 'package:bookloop_client/src/protocol/seller_profile_summary.dart'
    as _i19;
import 'package:bookloop_client/src/protocol/transaction_detail.dart' as _i20;
import 'package:bookloop_client/src/protocol/rental_record.dart' as _i21;
import 'package:bookloop_client/src/protocol/review.dart' as _i22;
import 'package:bookloop_client/src/protocol/search_filters_meta.dart' as _i23;
import 'package:bookloop_client/src/protocol/upload_signature.dart' as _i24;
import 'package:bookloop_client/src/protocol/greetings/greeting.dart' as _i25;
import 'protocol.dart' as _i26;

/// By extending [EmailIdpBaseEndpoint], the email identity provider endpoints
/// are made available on the server and enable the corresponding sign-in widget
/// on the client.
/// {@category Endpoint}
class EndpointEmailIdp extends _i1.EndpointEmailIdpBase {
  EndpointEmailIdp(_i2.EndpointCaller caller) : super(caller);

  @override
  String get name => 'emailIdp';

  /// Logs in the user and returns a new session.
  ///
  /// Throws an [EmailAccountLoginException] in case of errors, with reason:
  /// - [EmailAccountLoginExceptionReason.invalidCredentials] if the email or
  ///   password is incorrect.
  /// - [EmailAccountLoginExceptionReason.tooManyAttempts] if there have been
  ///   too many failed login attempts.
  ///
  /// Throws an [AuthUserBlockedException] if the auth user is blocked.
  @override
  _i3.Future<_i4.AuthSuccess> login({
    required String email,
    required String password,
  }) => caller.callServerEndpoint<_i4.AuthSuccess>(
    'emailIdp',
    'login',
    {
      'email': email,
      'password': password,
    },
  );

  /// Starts the registration for a new user account with an email-based login
  /// associated to it.
  ///
  /// Upon successful completion of this method, an email will have been
  /// sent to [email] with a verification link, which the user must open to
  /// complete the registration.
  ///
  /// Always returns a account request ID, which can be used to complete the
  /// registration. If the email is already registered, the returned ID will not
  /// be valid.
  @override
  _i3.Future<_i2.UuidValue> startRegistration({required String email}) =>
      caller.callServerEndpoint<_i2.UuidValue>(
        'emailIdp',
        'startRegistration',
        {'email': email},
      );

  /// Verifies an account request code and returns a token
  /// that can be used to complete the account creation.
  ///
  /// Throws an [EmailAccountRequestException] in case of errors, with reason:
  /// - [EmailAccountRequestExceptionReason.expired] if the account request has
  ///   already expired.
  /// - [EmailAccountRequestExceptionReason.policyViolation] if the password
  ///   does not comply with the password policy.
  /// - [EmailAccountRequestExceptionReason.invalid] if no request exists
  ///   for the given [accountRequestId] or [verificationCode] is invalid.
  @override
  _i3.Future<String> verifyRegistrationCode({
    required _i2.UuidValue accountRequestId,
    required String verificationCode,
  }) => caller.callServerEndpoint<String>(
    'emailIdp',
    'verifyRegistrationCode',
    {
      'accountRequestId': accountRequestId,
      'verificationCode': verificationCode,
    },
  );

  /// Completes a new account registration, creating a new auth user with a
  /// profile and attaching the given email account to it.
  ///
  /// Throws an [EmailAccountRequestException] in case of errors, with reason:
  /// - [EmailAccountRequestExceptionReason.expired] if the account request has
  ///   already expired.
  /// - [EmailAccountRequestExceptionReason.policyViolation] if the password
  ///   does not comply with the password policy.
  /// - [EmailAccountRequestExceptionReason.invalid] if the [registrationToken]
  ///   is invalid.
  ///
  /// Throws an [AuthUserBlockedException] if the auth user is blocked.
  ///
  /// Returns a session for the newly created user.
  @override
  _i3.Future<_i4.AuthSuccess> finishRegistration({
    required String registrationToken,
    required String password,
  }) => caller.callServerEndpoint<_i4.AuthSuccess>(
    'emailIdp',
    'finishRegistration',
    {
      'registrationToken': registrationToken,
      'password': password,
    },
  );

  /// Requests a password reset for [email].
  ///
  /// If the email address is registered, an email with reset instructions will
  /// be send out. If the email is unknown, this method will have no effect.
  ///
  /// Always returns a password reset request ID, which can be used to complete
  /// the reset. If the email is not registered, the returned ID will not be
  /// valid.
  ///
  /// Throws an [EmailAccountPasswordResetException] in case of errors, with reason:
  /// - [EmailAccountPasswordResetExceptionReason.tooManyAttempts] if the user has
  ///   made too many attempts trying to request a password reset.
  ///
  @override
  _i3.Future<_i2.UuidValue> startPasswordReset({required String email}) =>
      caller.callServerEndpoint<_i2.UuidValue>(
        'emailIdp',
        'startPasswordReset',
        {'email': email},
      );

  /// Verifies a password reset code and returns a finishPasswordResetToken
  /// that can be used to finish the password reset.
  ///
  /// Throws an [EmailAccountPasswordResetException] in case of errors, with reason:
  /// - [EmailAccountPasswordResetExceptionReason.expired] if the password reset
  ///   request has already expired.
  /// - [EmailAccountPasswordResetExceptionReason.tooManyAttempts] if the user has
  ///   made too many attempts trying to verify the password reset.
  /// - [EmailAccountPasswordResetExceptionReason.invalid] if no request exists
  ///   for the given [passwordResetRequestId] or [verificationCode] is invalid.
  ///
  /// If multiple steps are required to complete the password reset, this endpoint
  /// should be overridden to return credentials for the next step instead
  /// of the credentials for setting the password.
  @override
  _i3.Future<String> verifyPasswordResetCode({
    required _i2.UuidValue passwordResetRequestId,
    required String verificationCode,
  }) => caller.callServerEndpoint<String>(
    'emailIdp',
    'verifyPasswordResetCode',
    {
      'passwordResetRequestId': passwordResetRequestId,
      'verificationCode': verificationCode,
    },
  );

  /// Completes a password reset request by setting a new password.
  ///
  /// The [verificationCode] returned from [verifyPasswordResetCode] is used to
  /// validate the password reset request.
  ///
  /// Throws an [EmailAccountPasswordResetException] in case of errors, with reason:
  /// - [EmailAccountPasswordResetExceptionReason.expired] if the password reset
  ///   request has already expired.
  /// - [EmailAccountPasswordResetExceptionReason.policyViolation] if the new
  ///   password does not comply with the password policy.
  /// - [EmailAccountPasswordResetExceptionReason.invalid] if no request exists
  ///   for the given [passwordResetRequestId] or [verificationCode] is invalid.
  ///
  /// Throws an [AuthUserBlockedException] if the auth user is blocked.
  @override
  _i3.Future<void> finishPasswordReset({
    required String finishPasswordResetToken,
    required String newPassword,
  }) => caller.callServerEndpoint<void>(
    'emailIdp',
    'finishPasswordReset',
    {
      'finishPasswordResetToken': finishPasswordResetToken,
      'newPassword': newPassword,
    },
  );

  @override
  _i3.Future<bool> hasAccount() => caller.callServerEndpoint<bool>(
    'emailIdp',
    'hasAccount',
    {},
  );
}

/// By extending [RefreshJwtTokensEndpoint], the JWT token refresh endpoint
/// is made available on the server and enables automatic token refresh on the client.
/// {@category Endpoint}
class EndpointJwtRefresh extends _i4.EndpointRefreshJwtTokens {
  EndpointJwtRefresh(_i2.EndpointCaller caller) : super(caller);

  @override
  String get name => 'jwtRefresh';

  /// Creates a new token pair for the given [refreshToken].
  ///
  /// Can throw the following exceptions:
  /// -[RefreshTokenMalformedException]: refresh token is malformed and could
  ///   not be parsed. Not expected to happen for tokens issued by the server.
  /// -[RefreshTokenNotFoundException]: refresh token is unknown to the server.
  ///   Either the token was deleted or generated by a different server.
  /// -[RefreshTokenExpiredException]: refresh token has expired. Will happen
  ///   only if it has not been used within configured `refreshTokenLifetime`.
  /// -[RefreshTokenInvalidSecretException]: refresh token is incorrect, meaning
  ///   it does not refer to the current secret refresh token. This indicates
  ///   either a malfunctioning client or a malicious attempt by someone who has
  ///   obtained the refresh token. In this case the underlying refresh token
  ///   will be deleted, and access to it will expire fully when the last access
  ///   token is elapsed.
  ///
  /// This endpoint is unauthenticated, meaning the client won't include any
  /// authentication information with the call.
  @override
  _i3.Future<_i4.AuthSuccess> refreshAccessToken({
    required String refreshToken,
  }) => caller.callServerEndpoint<_i4.AuthSuccess>(
    'jwtRefresh',
    'refreshAccessToken',
    {'refreshToken': refreshToken},
    authenticated: false,
  );
}

/// Backend-enforced administrative moderation & campus management operations.
/// Every method verifies `role == 'admin'` from the database via [AuthGuard.requireAdmin].
/// {@category Endpoint}
class EndpointAdmin extends _i2.EndpointRef {
  EndpointAdmin(_i2.EndpointCaller caller) : super(caller);

  @override
  String get name => 'admin';

  _i3.Future<_i5.AdminStats> getPlatformStats() =>
      caller.callServerEndpoint<_i5.AdminStats>(
        'admin',
        'getPlatformStats',
        {},
      );

  _i3.Future<List<_i6.UserProfile>> getPendingVerifications() =>
      caller.callServerEndpoint<List<_i6.UserProfile>>(
        'admin',
        'getPendingVerifications',
        {},
      );

  _i3.Future<_i6.UserProfile> setStudentVerification({
    required int userId,
    required bool approve,
    String? notes,
  }) => caller.callServerEndpoint<_i6.UserProfile>(
    'admin',
    'setStudentVerification',
    {
      'userId': userId,
      'approve': approve,
      'notes': notes,
    },
  );

  _i3.Future<List<_i7.Report>> getReports({String? status}) =>
      caller.callServerEndpoint<List<_i7.Report>>(
        'admin',
        'getReports',
        {'status': status},
      );

  _i3.Future<_i7.Report> resolveReport({
    required int reportId,
    required String status,
    String? adminNotes,
    required bool removeListing,
  }) => caller.callServerEndpoint<_i7.Report>(
    'admin',
    'resolveReport',
    {
      'reportId': reportId,
      'status': status,
      'adminNotes': adminNotes,
      'removeListing': removeListing,
    },
  );

  _i3.Future<bool> removeListingAsAdmin({
    required int listingId,
    String? reason,
  }) => caller.callServerEndpoint<bool>(
    'admin',
    'removeListingAsAdmin',
    {
      'listingId': listingId,
      'reason': reason,
    },
  );

  _i3.Future<_i6.UserProfile> setUserSuspension({
    required int userId,
    required bool suspended,
  }) => caller.callServerEndpoint<_i6.UserProfile>(
    'admin',
    'setUserSuspension',
    {
      'userId': userId,
      'suspended': suspended,
    },
  );

  _i3.Future<_i8.College> upsertCollege({
    int? collegeId,
    required String name,
    required String city,
    String? emailDomain,
    required bool isActive,
  }) => caller.callServerEndpoint<_i8.College>(
    'admin',
    'upsertCollege',
    {
      'collegeId': collegeId,
      'name': name,
      'city': city,
      'emailDomain': emailDomain,
      'isActive': isActive,
    },
  );
}

/// Handles BookLoop session-bound account operations alongside Serverpod's
/// [EmailIdpEndpoint] and [JwtRefreshEndpoint].
/// {@category Endpoint}
class EndpointAuth extends _i2.EndpointRef {
  EndpointAuth(_i2.EndpointCaller caller) : super(caller);

  @override
  String get name => 'auth';

  /// Returns the currently authenticated student's [UserProfile], or null if
  /// not signed in or onboarding is not yet completed.
  _i3.Future<_i6.UserProfile?> getCurrentUser() =>
      caller.callServerEndpoint<_i6.UserProfile?>(
        'auth',
        'getCurrentUser',
        {},
      );

  /// Creates or completes the authenticated student's onboarding profile.
  /// Automatically verifies students whose email matches their college domain;
  /// otherwise queues them for admin-assisted verification.
  _i3.Future<_i6.UserProfile> completeOnboarding({
    required String name,
    required String email,
    required int collegeId,
    required String branch,
    required String academicYear,
    String? profileImage,
  }) => caller.callServerEndpoint<_i6.UserProfile>(
    'auth',
    'completeOnboarding',
    {
      'name': name,
      'email': email,
      'collegeId': collegeId,
      'branch': branch,
      'academicYear': academicYear,
      'profileImage': profileImage,
    },
  );

  /// Registers or clears the authenticated user's FCM device token for push notifications.
  _i3.Future<bool> registerFcmToken(String? fcmToken) =>
      caller.callServerEndpoint<bool>(
        'auth',
        'registerFcmToken',
        {'fcmToken': fcmToken},
      );

  /// Signs out the current session on the server and clears its push token.
  _i3.Future<bool> logout() => caller.callServerEndpoint<bool>(
    'auth',
    'logout',
    {},
  );
}

/// {@category Endpoint}
class EndpointChat extends _i2.EndpointRef {
  EndpointChat(_i2.EndpointCaller caller) : super(caller);

  @override
  String get name => 'chat';

  /// Creates or retrieves an existing conversation between the authenticated buyer
  /// and the listing's seller.
  _i3.Future<_i9.Conversation> createConversation(int listingId) =>
      caller.callServerEndpoint<_i9.Conversation>(
        'chat',
        'createConversation',
        {'listingId': listingId},
      );

  /// Returns all conversations for the authenticated user with listing info,
  /// counterparty profile, and unread counts.
  _i3.Future<List<_i10.ConversationSummary>> getConversations() =>
      caller.callServerEndpoint<List<_i10.ConversationSummary>>(
        'chat',
        'getConversations',
        {},
      );

  /// Paginated message history for a conversation the caller belongs to.
  _i3.Future<List<_i11.Message>> getMessages(
    int conversationId, {
    int? page,
    int? pageSize,
  }) => caller.callServerEndpoint<List<_i11.Message>>(
    'chat',
    'getMessages',
    {
      'conversationId': conversationId,
      'page': page,
      'pageSize': pageSize,
    },
  );

  /// Persists a message in PostgreSQL, broadcasts it over Serverpod's real-time
  /// stream channel, and sends a push/in-app notification to the recipient.
  _i3.Future<_i11.Message> sendMessage({
    required int conversationId,
    required String messageText,
    String? imageUrl,
  }) => caller.callServerEndpoint<_i11.Message>(
    'chat',
    'sendMessage',
    {
      'conversationId': conversationId,
      'messageText': messageText,
      'imageUrl': imageUrl,
    },
  );

  /// Marks all incoming unread messages in a conversation as read.
  _i3.Future<int> markMessagesRead(int conversationId) =>
      caller.callServerEndpoint<int>(
        'chat',
        'markMessagesRead',
        {'conversationId': conversationId},
      );

  /// Real-time Serverpod streaming endpoint for live messages in a conversation.
  /// Strictly enforces buyer/seller membership before subscribing.
  _i3.Stream<_i11.Message> watchConversation(int conversationId) => caller
      .callStreamingServerEndpoint<_i3.Stream<_i11.Message>, _i11.Message>(
        'chat',
        'watchConversation',
        {'conversationId': conversationId},
        {},
      );
}

/// {@category Endpoint}
class EndpointCollege extends _i2.EndpointRef {
  EndpointCollege(_i2.EndpointCaller caller) : super(caller);

  @override
  String get name => 'college';

  /// Lists all active colleges sorted alphabetically.
  _i3.Future<List<_i8.College>> getColleges() =>
      caller.callServerEndpoint<List<_i8.College>>(
        'college',
        'getColleges',
        {},
      );

  /// Searches active colleges by name or city.
  _i3.Future<List<_i8.College>> searchColleges(String query) =>
      caller.callServerEndpoint<List<_i8.College>>(
        'college',
        'searchColleges',
        {'query': query},
      );

  /// Returns details for a specific college.
  _i3.Future<_i8.College> getCollegeDetails(int collegeId) =>
      caller.callServerEndpoint<_i8.College>(
        'college',
        'getCollegeDetails',
        {'collegeId': collegeId},
      );
}

/// {@category Endpoint}
class EndpointFavourite extends _i2.EndpointRef {
  EndpointFavourite(_i2.EndpointCaller caller) : super(caller);

  @override
  String get name => 'favourite';

  /// Adds a listing to the authenticated user's favourites (idempotent).
  _i3.Future<bool> addFavourite(int listingId) =>
      caller.callServerEndpoint<bool>(
        'favourite',
        'addFavourite',
        {'listingId': listingId},
      );

  /// Removes a listing from the authenticated user's favourites.
  _i3.Future<bool> removeFavourite(int listingId) =>
      caller.callServerEndpoint<bool>(
        'favourite',
        'removeFavourite',
        {'listingId': listingId},
      );

  /// Checks whether the authenticated user has favourited a listing.
  _i3.Future<bool> isFavourite(int listingId) =>
      caller.callServerEndpoint<bool>(
        'favourite',
        'isFavourite',
        {'listingId': listingId},
      );

  /// Paginated list of the authenticated user's favourited listings.
  _i3.Future<_i12.PaginatedListings> getMyFavourites({
    int? page,
    int? pageSize,
  }) => caller.callServerEndpoint<_i12.PaginatedListings>(
    'favourite',
    'getMyFavourites',
    {
      'page': page,
      'pageSize': pageSize,
    },
  );
}

/// {@category Endpoint}
class EndpointHealth extends _i2.EndpointRef {
  EndpointHealth(_i2.EndpointCaller caller) : super(caller);

  @override
  String get name => 'health';

  /// Public health check verifying Serverpod API and PostgreSQL connectivity.
  _i3.Future<_i13.HealthStatus> check() =>
      caller.callServerEndpoint<_i13.HealthStatus>(
        'health',
        'check',
        {},
      );
}

/// {@category Endpoint}
class EndpointListing extends _i2.EndpointRef {
  EndpointListing(_i2.EndpointCaller caller) : super(caller);

  @override
  String get name => 'listing';

  /// Creates a new academic book listing with its [Book] metadata and ordered images.
  _i3.Future<_i14.ListingDetail> createListing(_i15.ListingInput input) =>
      caller.callServerEndpoint<_i14.ListingDetail>(
        'listing',
        'createListing',
        {'input': input},
      );

  /// Updates an existing listing owned by the authenticated user.
  _i3.Future<_i14.ListingDetail> updateListing(
    int listingId,
    _i15.ListingInput input,
  ) => caller.callServerEndpoint<_i14.ListingDetail>(
    'listing',
    'updateListing',
    {
      'listingId': listingId,
      'input': input,
    },
  );

  /// Deletes (or soft-removes when linked to transaction history) a listing owned by the caller.
  _i3.Future<bool> deleteListing(int listingId) =>
      caller.callServerEndpoint<bool>(
        'listing',
        'deleteListing',
        {'listingId': listingId},
      );

  /// Returns full details for a single listing and increments its view counter.
  _i3.Future<_i14.ListingDetail> getListingById(int listingId) =>
      caller.callServerEndpoint<_i14.ListingDetail>(
        'listing',
        'getListingById',
        {'listingId': listingId},
      );

  /// Paginated feed of available listings filtered on the server.
  _i3.Future<_i12.PaginatedListings> getListings({
    int? collegeId,
    String? transactionType,
    String? condition,
    String? sortBy,
    int? page,
    int? pageSize,
  }) => caller.callServerEndpoint<_i12.PaginatedListings>(
    'listing',
    'getListings',
    {
      'collegeId': collegeId,
      'transactionType': transactionType,
      'condition': condition,
      'sortBy': sortBy,
      'page': page,
      'pageSize': pageSize,
    },
  );

  /// Featured listings (or top viewed recent listings when none explicitly featured).
  _i3.Future<List<_i14.ListingDetail>> getFeaturedListings({
    int? collegeId,
    required int limit,
  }) => caller.callServerEndpoint<List<_i14.ListingDetail>>(
    'listing',
    'getFeaturedListings',
    {
      'collegeId': collegeId,
      'limit': limit,
    },
  );

  /// Recommended listings tailored to the authenticated student's college and branch.
  _i3.Future<List<_i14.ListingDetail>> getRecommendedListings({
    int? collegeId,
    required int limit,
  }) => caller.callServerEndpoint<List<_i14.ListingDetail>>(
    'listing',
    'getRecommendedListings',
    {
      'collegeId': collegeId,
      'limit': limit,
    },
  );

  /// Returns all listings posted by the currently authenticated student.
  _i3.Future<List<_i14.ListingDetail>> getMyListings({String? status}) =>
      caller.callServerEndpoint<List<_i14.ListingDetail>>(
        'listing',
        'getMyListings',
        {'status': status},
      );

  /// Updates listing availability status (strictly owner or admin).
  _i3.Future<_i14.ListingDetail> updateListingStatus(
    int listingId,
    String status,
  ) => caller.callServerEndpoint<_i14.ListingDetail>(
    'listing',
    'updateListingStatus',
    {
      'listingId': listingId,
      'status': status,
    },
  );
}

/// {@category Endpoint}
class EndpointNotification extends _i2.EndpointRef {
  EndpointNotification(_i2.EndpointCaller caller) : super(caller);

  @override
  String get name => 'notification';

  /// Returns paginated notifications for the authenticated student.
  _i3.Future<List<_i16.AppNotification>> getNotifications({
    int? page,
    int? pageSize,
  }) => caller.callServerEndpoint<List<_i16.AppNotification>>(
    'notification',
    'getNotifications',
    {
      'page': page,
      'pageSize': pageSize,
    },
  );

  /// Marks a single notification owned by the caller as read.
  _i3.Future<bool> markNotificationRead(int notificationId) =>
      caller.callServerEndpoint<bool>(
        'notification',
        'markNotificationRead',
        {'notificationId': notificationId},
      );

  /// Marks all unread notifications for the authenticated user as read.
  _i3.Future<int> markAllRead() => caller.callServerEndpoint<int>(
    'notification',
    'markAllRead',
    {},
  );

  /// Returns count of unread notifications for badge indicators.
  _i3.Future<int> getUnreadCount() => caller.callServerEndpoint<int>(
    'notification',
    'getUnreadCount',
    {},
  );
}

/// {@category Endpoint}
class EndpointOffer extends _i2.EndpointRef {
  EndpointOffer(_i2.EndpointCaller caller) : super(caller);

  @override
  String get name => 'offer';

  /// Creates a buy/rent/exchange offer on an available listing.
  _i3.Future<_i17.Offer> createOffer({
    required int listingId,
    required String offerType,
    double? proposedPrice,
    String? proposedExchangeBook,
    int? rentalDays,
    String? message,
  }) => caller.callServerEndpoint<_i17.Offer>(
    'offer',
    'createOffer',
    {
      'listingId': listingId,
      'offerType': offerType,
      'proposedPrice': proposedPrice,
      'proposedExchangeBook': proposedExchangeBook,
      'rentalDays': rentalDays,
      'message': message,
    },
  );

  /// Seller accepts or rejects an offer, or buyer withdraws a pending offer.
  /// Accepting atomically locks the listing row in PostgreSQL and creates the
  /// corresponding [BookTransaction] (and [RentalRecord] for rentals) so no two
  /// buyers can simultaneously reserve the same book.
  _i3.Future<_i17.Offer> respondToOffer({
    required int offerId,
    required String action,
    String? meetupLocation,
  }) => caller.callServerEndpoint<_i17.Offer>(
    'offer',
    'respondToOffer',
    {
      'offerId': offerId,
      'action': action,
      'meetupLocation': meetupLocation,
    },
  );

  /// Returns all offers where the authenticated user is either buyer or seller.
  _i3.Future<List<_i18.OfferDetail>> getOffers({String? roleFilter}) =>
      caller.callServerEndpoint<List<_i18.OfferDetail>>(
        'offer',
        'getOffers',
        {'roleFilter': roleFilter},
      );

  /// Returns all offers for a specific listing (only accessible to the listing owner).
  _i3.Future<List<_i18.OfferDetail>> getOffersForListing(int listingId) =>
      caller.callServerEndpoint<List<_i18.OfferDetail>>(
        'offer',
        'getOffersForListing',
        {'listingId': listingId},
      );
}

/// {@category Endpoint}
class EndpointProfile extends _i2.EndpointRef {
  EndpointProfile(_i2.EndpointCaller caller) : super(caller);

  @override
  String get name => 'profile';

  /// Returns the authenticated user's full profile.
  _i3.Future<_i6.UserProfile> getProfile() =>
      caller.callServerEndpoint<_i6.UserProfile>(
        'profile',
        'getProfile',
        {},
      );

  /// Returns a public seller profile summary including active listings and ratings.
  _i3.Future<_i19.SellerProfileSummary> getSellerProfile(int userId) =>
      caller.callServerEndpoint<_i19.SellerProfileSummary>(
        'profile',
        'getSellerProfile',
        {'userId': userId},
      );

  /// Updates the authenticated student's editable profile details.
  _i3.Future<_i6.UserProfile> updateProfile({
    required String name,
    int? collegeId,
    String? branch,
    String? academicYear,
    bool? notificationsEnabled,
  }) => caller.callServerEndpoint<_i6.UserProfile>(
    'profile',
    'updateProfile',
    {
      'name': name,
      'collegeId': collegeId,
      'branch': branch,
      'academicYear': academicYear,
      'notificationsEnabled': notificationsEnabled,
    },
  );

  /// Updates the authenticated user's profile image URL after upload.
  _i3.Future<_i6.UserProfile> updateProfileImage(String imageUrl) =>
      caller.callServerEndpoint<_i6.UserProfile>(
        'profile',
        'updateProfileImage',
        {'imageUrl': imageUrl},
      );

  /// Triggers email-domain verification or submits a manual verification request
  /// for colleges without institutional student email domains.
  _i3.Future<_i6.UserProfile> verifyStudent({String? studentIdNotes}) =>
      caller.callServerEndpoint<_i6.UserProfile>(
        'profile',
        'verifyStudent',
        {'studentIdNotes': studentIdNotes},
      );
}

/// {@category Endpoint}
class EndpointRental extends _i2.EndpointRef {
  EndpointRental(_i2.EndpointCaller caller) : super(caller);

  @override
  String get name => 'rental';

  /// Requests a rental reservation on an available rent listing atomically.
  _i3.Future<_i20.TransactionDetail> requestRental({
    required int listingId,
    int? rentalDays,
    String? meetupLocation,
  }) => caller.callServerEndpoint<_i20.TransactionDetail>(
    'rental',
    'requestRental',
    {
      'listingId': listingId,
      'rentalDays': rentalDays,
      'meetupLocation': meetupLocation,
    },
  );

  /// Confirms rental handover (Available -> Reserved -> Rented).
  _i3.Future<_i20.TransactionDetail> confirmRental({
    required int transactionId,
    String? meetupLocation,
  }) => caller.callServerEndpoint<_i20.TransactionDetail>(
    'rental',
    'confirmRental',
    {
      'transactionId': transactionId,
      'meetupLocation': meetupLocation,
    },
  );

  /// Mutual return confirmation for an active rental (Rented -> Returned).
  /// Once both borrower and lender confirm return, the rental closes,
  /// deposit settlement is marked complete, and the listing becomes available again.
  _i3.Future<_i21.RentalRecord> confirmReturn(int transactionId) =>
      caller.callServerEndpoint<_i21.RentalRecord>(
        'rental',
        'confirmReturn',
        {'transactionId': transactionId},
      );

  /// Returns all rental records associated with the authenticated user.
  _i3.Future<List<_i21.RentalRecord>> getRentalRecords() =>
      caller.callServerEndpoint<List<_i21.RentalRecord>>(
        'rental',
        'getRentalRecords',
        {},
      );
}

/// {@category Endpoint}
class EndpointReport extends _i2.EndpointRef {
  EndpointReport(_i2.EndpointCaller caller) : super(caller);

  @override
  String get name => 'report';

  /// Submits a moderation report for a listing.
  _i3.Future<_i7.Report> reportListing({
    required int listingId,
    required String reason,
    String? description,
  }) => caller.callServerEndpoint<_i7.Report>(
    'report',
    'reportListing',
    {
      'listingId': listingId,
      'reason': reason,
      'description': description,
    },
  );

  /// Returns reports submitted by the currently authenticated student.
  _i3.Future<List<_i7.Report>> getMyReports() =>
      caller.callServerEndpoint<List<_i7.Report>>(
        'report',
        'getMyReports',
        {},
      );
}

/// {@category Endpoint}
class EndpointReview extends _i2.EndpointRef {
  EndpointReview(_i2.EndpointCaller caller) : super(caller);

  @override
  String get name => 'review';

  /// Creates a rating & review for a completed transaction.
  /// Strictly enforces that the caller participated in the transaction,
  /// the transaction is completed, and they have not already reviewed it.
  _i3.Future<_i22.Review> createReview({
    required int transactionId,
    required int rating,
    String? comment,
  }) => caller.callServerEndpoint<_i22.Review>(
    'review',
    'createReview',
    {
      'transactionId': transactionId,
      'rating': rating,
      'comment': comment,
    },
  );

  /// Returns reviews received by a student.
  _i3.Future<List<_i22.Review>> getReviews(
    int userId, {
    int? page,
    int? pageSize,
  }) => caller.callServerEndpoint<List<_i22.Review>>(
    'review',
    'getReviews',
    {
      'userId': userId,
      'page': page,
      'pageSize': pageSize,
    },
  );
}

/// {@category Endpoint}
class EndpointSearch extends _i2.EndpointRef {
  EndpointSearch(_i2.EndpointCaller caller) : super(caller);

  @override
  String get name => 'search';

  /// Server-side search across title, author, ISBN, subject, and full filter suite
  /// with server-side sorting and pagination.
  _i3.Future<_i12.PaginatedListings> searchBooks({
    String? query,
    int? collegeId,
    String? category,
    String? branch,
    int? semester,
    String? condition,
    String? transactionType,
    double? minPrice,
    double? maxPrice,
    String? sortBy,
    int? page,
    int? pageSize,
  }) => caller.callServerEndpoint<_i12.PaginatedListings>(
    'search',
    'searchBooks',
    {
      'query': query,
      'collegeId': collegeId,
      'category': category,
      'branch': branch,
      'semester': semester,
      'condition': condition,
      'transactionType': transactionType,
      'minPrice': minPrice,
      'maxPrice': maxPrice,
      'sortBy': sortBy,
      'page': page,
      'pageSize': pageSize,
    },
  );

  /// Fast autocomplete suggestions matching book titles, authors, and ISBNs.
  _i3.Future<List<String>> getSuggestions(
    String prefix, {
    int? collegeId,
  }) => caller.callServerEndpoint<List<String>>(
    'search',
    'getSuggestions',
    {
      'prefix': prefix,
      'collegeId': collegeId,
    },
  );

  /// Returns available filter facets and price bounds for the selected college.
  _i3.Future<_i23.SearchFiltersMeta> getFilters({int? collegeId}) =>
      caller.callServerEndpoint<_i23.SearchFiltersMeta>(
        'search',
        'getFilters',
        {'collegeId': collegeId},
      );

  /// Paginated listings for a specific academic category.
  _i3.Future<_i12.PaginatedListings> getListingsByCategory(
    String category, {
    int? collegeId,
    String? sortBy,
    int? page,
    int? pageSize,
  }) => caller.callServerEndpoint<_i12.PaginatedListings>(
    'search',
    'getListingsByCategory',
    {
      'category': category,
      'collegeId': collegeId,
      'sortBy': sortBy,
      'page': page,
      'pageSize': pageSize,
    },
  );
}

/// {@category Endpoint}
class EndpointTransaction extends _i2.EndpointRef {
  EndpointTransaction(_i2.EndpointCaller caller) : super(caller);

  @override
  String get name => 'transaction';

  /// Atomically reserves an available listing for buy, rent, or exchange.
  /// Uses PostgreSQL `SELECT ... FOR UPDATE` row locking so two buyers can never
  /// reserve the same book concurrently.
  _i3.Future<_i20.TransactionDetail> createTransaction({
    required int listingId,
    required String transactionType,
    double? agreedPrice,
    String? exchangeNotes,
    String? meetupLocation,
    int? rentalDays,
  }) => caller.callServerEndpoint<_i20.TransactionDetail>(
    'transaction',
    'createTransaction',
    {
      'listingId': listingId,
      'transactionType': transactionType,
      'agreedPrice': agreedPrice,
      'exchangeNotes': exchangeNotes,
      'meetupLocation': meetupLocation,
      'rentalDays': rentalDays,
    },
  );

  /// Updates transaction status along valid state-machine transitions
  /// (e.g. exchange_requested -> negotiating -> accepted, or cancelling).
  _i3.Future<_i20.TransactionDetail> updateTransactionStatus({
    required int transactionId,
    required String newStatus,
    String? meetupLocation,
  }) => caller.callServerEndpoint<_i20.TransactionDetail>(
    'transaction',
    'updateTransactionStatus',
    {
      'transactionId': transactionId,
      'newStatus': newStatus,
      'meetupLocation': meetupLocation,
    },
  );

  /// Mutual handover confirmation. Both buyer and seller confirm campus handover:
  /// - Buy: transitions to `sold` & listing `sold`.
  /// - Rent: transitions to `rented`, starts rental clock & listing `rented`.
  /// - Exchange: transitions to `completed` & listing `exchanged`.
  _i3.Future<_i20.TransactionDetail> confirmHandover({
    required int transactionId,
    String? meetupLocation,
  }) => caller.callServerEndpoint<_i20.TransactionDetail>(
    'transaction',
    'confirmHandover',
    {
      'transactionId': transactionId,
      'meetupLocation': meetupLocation,
    },
  );

  /// Returns all transactions where the authenticated user is buyer or seller.
  _i3.Future<List<_i20.TransactionDetail>> getMyTransactions({
    String? filter,
  }) => caller.callServerEndpoint<List<_i20.TransactionDetail>>(
    'transaction',
    'getMyTransactions',
    {'filter': filter},
  );

  /// Returns a single transaction detail for one of its participants.
  _i3.Future<_i20.TransactionDetail> getTransactionById(int transactionId) =>
      caller.callServerEndpoint<_i20.TransactionDetail>(
        'transaction',
        'getTransactionById',
        {'transactionId': transactionId},
      );
}

/// Handles authenticated image upload URLs through Serverpod's configured
/// CloudStorage ('public' bucket — Serverpod Cloud object storage in production,
/// DatabaseCloudStorage fallback in local dev).
/// {@category Endpoint}
class EndpointUpload extends _i2.EndpointRef {
  EndpointUpload(_i2.EndpointCaller caller) : super(caller);

  @override
  String get name => 'upload';

  /// Requests a direct upload description for an authenticated user.
  _i3.Future<_i24.UploadSignature> getUploadDescription({
    required String folder,
    required String fileExtension,
  }) => caller.callServerEndpoint<_i24.UploadSignature>(
    'upload',
    'getUploadDescription',
    {
      'folder': folder,
      'fileExtension': fileExtension,
    },
  );

  /// Verifies that the direct upload completed and returns the public download URL.
  _i3.Future<String> verifyUpload(String storagePath) =>
      caller.callServerEndpoint<String>(
        'upload',
        'verifyUpload',
        {'storagePath': storagePath},
      );

  /// Deletes an uploaded file owned by the caller (or any file for admins).
  _i3.Future<bool> deleteUploadedFile(String storagePath) =>
      caller.callServerEndpoint<bool>(
        'upload',
        'deleteUploadedFile',
        {'storagePath': storagePath},
      );
}

/// This is an example endpoint that returns a greeting message through
/// its [hello] method.
/// {@category Endpoint}
class EndpointGreeting extends _i2.EndpointRef {
  EndpointGreeting(_i2.EndpointCaller caller) : super(caller);

  @override
  String get name => 'greeting';

  /// Returns a personalized greeting message: "Hello {name}".
  _i3.Future<_i25.Greeting> hello(String name) =>
      caller.callServerEndpoint<_i25.Greeting>(
        'greeting',
        'hello',
        {'name': name},
      );
}

class Modules {
  Modules(Client client) {
    serverpod_auth_idp = _i1.Caller(client);
    serverpod_auth_core = _i4.Caller(client);
  }

  late final _i1.Caller serverpod_auth_idp;

  late final _i4.Caller serverpod_auth_core;
}

class Client extends _i2.ServerpodClientShared {
  Client(
    String host, {
    dynamic securityContext,
    @Deprecated(
      'Use authKeyProvider instead. This will be removed in future releases.',
    )
    super.authenticationKeyManager,
    Duration? streamingConnectionTimeout,
    Duration? connectionTimeout,
    Function(
      _i2.MethodCallContext,
      Object,
      StackTrace,
    )?
    onFailedCall,
    Function(_i2.MethodCallContext)? onSucceededCall,
    bool? disconnectStreamsOnLostInternetConnection,
  }) : super(
         host,
         _i26.Protocol(),
         securityContext: securityContext,
         streamingConnectionTimeout: streamingConnectionTimeout,
         connectionTimeout: connectionTimeout,
         onFailedCall: onFailedCall,
         onSucceededCall: onSucceededCall,
         disconnectStreamsOnLostInternetConnection:
             disconnectStreamsOnLostInternetConnection,
       ) {
    emailIdp = EndpointEmailIdp(this);
    jwtRefresh = EndpointJwtRefresh(this);
    admin = EndpointAdmin(this);
    auth = EndpointAuth(this);
    chat = EndpointChat(this);
    college = EndpointCollege(this);
    favourite = EndpointFavourite(this);
    health = EndpointHealth(this);
    listing = EndpointListing(this);
    notification = EndpointNotification(this);
    offer = EndpointOffer(this);
    profile = EndpointProfile(this);
    rental = EndpointRental(this);
    report = EndpointReport(this);
    review = EndpointReview(this);
    search = EndpointSearch(this);
    transaction = EndpointTransaction(this);
    upload = EndpointUpload(this);
    greeting = EndpointGreeting(this);
    modules = Modules(this);
  }

  late final EndpointEmailIdp emailIdp;

  late final EndpointJwtRefresh jwtRefresh;

  late final EndpointAdmin admin;

  late final EndpointAuth auth;

  late final EndpointChat chat;

  late final EndpointCollege college;

  late final EndpointFavourite favourite;

  late final EndpointHealth health;

  late final EndpointListing listing;

  late final EndpointNotification notification;

  late final EndpointOffer offer;

  late final EndpointProfile profile;

  late final EndpointRental rental;

  late final EndpointReport report;

  late final EndpointReview review;

  late final EndpointSearch search;

  late final EndpointTransaction transaction;

  late final EndpointUpload upload;

  late final EndpointGreeting greeting;

  late final Modules modules;

  @override
  Map<String, _i2.EndpointRef> get endpointRefLookup => {
    'emailIdp': emailIdp,
    'jwtRefresh': jwtRefresh,
    'admin': admin,
    'auth': auth,
    'chat': chat,
    'college': college,
    'favourite': favourite,
    'health': health,
    'listing': listing,
    'notification': notification,
    'offer': offer,
    'profile': profile,
    'rental': rental,
    'report': report,
    'review': review,
    'search': search,
    'transaction': transaction,
    'upload': upload,
    'greeting': greeting,
  };

  @override
  Map<String, _i2.ModuleEndpointCaller> get moduleLookup => {
    'serverpod_auth_idp': modules.serverpod_auth_idp,
    'serverpod_auth_core': modules.serverpod_auth_core,
  };
}

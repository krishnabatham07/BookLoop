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
import '../auth/email_idp_endpoint.dart' as _i2;
import '../auth/jwt_refresh_endpoint.dart' as _i3;
import '../endpoints/admin_endpoint.dart' as _i4;
import '../endpoints/auth_endpoint.dart' as _i5;
import '../endpoints/chat_endpoint.dart' as _i6;
import '../endpoints/college_endpoint.dart' as _i7;
import '../endpoints/favourite_endpoint.dart' as _i8;
import '../endpoints/health_endpoint.dart' as _i9;
import '../endpoints/listing_endpoint.dart' as _i10;
import '../endpoints/notification_endpoint.dart' as _i11;
import '../endpoints/offer_endpoint.dart' as _i12;
import '../endpoints/profile_endpoint.dart' as _i13;
import '../endpoints/rental_endpoint.dart' as _i14;
import '../endpoints/report_endpoint.dart' as _i15;
import '../endpoints/review_endpoint.dart' as _i16;
import '../endpoints/search_endpoint.dart' as _i17;
import '../endpoints/transaction_endpoint.dart' as _i18;
import '../endpoints/upload_endpoint.dart' as _i19;
import '../greetings/greeting_endpoint.dart' as _i20;
import 'package:bookloop_server/src/generated/listing_input.dart' as _i21;
import 'package:serverpod_auth_idp_server/serverpod_auth_idp_server.dart'
    as _i22;
import 'package:serverpod_auth_core_server/serverpod_auth_core_server.dart'
    as _i23;

class Endpoints extends _i1.EndpointDispatch {
  @override
  void initializeEndpoints(_i1.Server server) {
    var endpoints = <String, _i1.Endpoint>{
      'emailIdp': _i2.EmailIdpEndpoint()
        ..initialize(
          server,
          'emailIdp',
          null,
        ),
      'jwtRefresh': _i3.JwtRefreshEndpoint()
        ..initialize(
          server,
          'jwtRefresh',
          null,
        ),
      'admin': _i4.AdminEndpoint()
        ..initialize(
          server,
          'admin',
          null,
        ),
      'auth': _i5.AuthEndpoint()
        ..initialize(
          server,
          'auth',
          null,
        ),
      'chat': _i6.ChatEndpoint()
        ..initialize(
          server,
          'chat',
          null,
        ),
      'college': _i7.CollegeEndpoint()
        ..initialize(
          server,
          'college',
          null,
        ),
      'favourite': _i8.FavouriteEndpoint()
        ..initialize(
          server,
          'favourite',
          null,
        ),
      'health': _i9.HealthEndpoint()
        ..initialize(
          server,
          'health',
          null,
        ),
      'listing': _i10.ListingEndpoint()
        ..initialize(
          server,
          'listing',
          null,
        ),
      'notification': _i11.NotificationEndpoint()
        ..initialize(
          server,
          'notification',
          null,
        ),
      'offer': _i12.OfferEndpoint()
        ..initialize(
          server,
          'offer',
          null,
        ),
      'profile': _i13.ProfileEndpoint()
        ..initialize(
          server,
          'profile',
          null,
        ),
      'rental': _i14.RentalEndpoint()
        ..initialize(
          server,
          'rental',
          null,
        ),
      'report': _i15.ReportEndpoint()
        ..initialize(
          server,
          'report',
          null,
        ),
      'review': _i16.ReviewEndpoint()
        ..initialize(
          server,
          'review',
          null,
        ),
      'search': _i17.SearchEndpoint()
        ..initialize(
          server,
          'search',
          null,
        ),
      'transaction': _i18.TransactionEndpoint()
        ..initialize(
          server,
          'transaction',
          null,
        ),
      'upload': _i19.UploadEndpoint()
        ..initialize(
          server,
          'upload',
          null,
        ),
      'greeting': _i20.GreetingEndpoint()
        ..initialize(
          server,
          'greeting',
          null,
        ),
    };
    connectors['emailIdp'] = _i1.EndpointConnector(
      name: 'emailIdp',
      endpoint: endpoints['emailIdp']!,
      methodConnectors: {
        'login': _i1.MethodConnector(
          name: 'login',
          params: {
            'email': _i1.ParameterDescription(
              name: 'email',
              type: _i1.getType<String>(),
              nullable: false,
            ),
            'password': _i1.ParameterDescription(
              name: 'password',
              type: _i1.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _i2.EmailIdpEndpoint).login(
                session,
                email: params['email'],
                password: params['password'],
              ),
        ),
        'startRegistration': _i1.MethodConnector(
          name: 'startRegistration',
          params: {
            'email': _i1.ParameterDescription(
              name: 'email',
              type: _i1.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _i2.EmailIdpEndpoint)
                  .startRegistration(
                    session,
                    email: params['email'],
                  ),
        ),
        'verifyRegistrationCode': _i1.MethodConnector(
          name: 'verifyRegistrationCode',
          params: {
            'accountRequestId': _i1.ParameterDescription(
              name: 'accountRequestId',
              type: _i1.getType<_i1.UuidValue>(),
              nullable: false,
            ),
            'verificationCode': _i1.ParameterDescription(
              name: 'verificationCode',
              type: _i1.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _i2.EmailIdpEndpoint)
                  .verifyRegistrationCode(
                    session,
                    accountRequestId: params['accountRequestId'],
                    verificationCode: params['verificationCode'],
                  ),
        ),
        'finishRegistration': _i1.MethodConnector(
          name: 'finishRegistration',
          params: {
            'registrationToken': _i1.ParameterDescription(
              name: 'registrationToken',
              type: _i1.getType<String>(),
              nullable: false,
            ),
            'password': _i1.ParameterDescription(
              name: 'password',
              type: _i1.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _i2.EmailIdpEndpoint)
                  .finishRegistration(
                    session,
                    registrationToken: params['registrationToken'],
                    password: params['password'],
                  ),
        ),
        'startPasswordReset': _i1.MethodConnector(
          name: 'startPasswordReset',
          params: {
            'email': _i1.ParameterDescription(
              name: 'email',
              type: _i1.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _i2.EmailIdpEndpoint)
                  .startPasswordReset(
                    session,
                    email: params['email'],
                  ),
        ),
        'verifyPasswordResetCode': _i1.MethodConnector(
          name: 'verifyPasswordResetCode',
          params: {
            'passwordResetRequestId': _i1.ParameterDescription(
              name: 'passwordResetRequestId',
              type: _i1.getType<_i1.UuidValue>(),
              nullable: false,
            ),
            'verificationCode': _i1.ParameterDescription(
              name: 'verificationCode',
              type: _i1.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _i2.EmailIdpEndpoint)
                  .verifyPasswordResetCode(
                    session,
                    passwordResetRequestId: params['passwordResetRequestId'],
                    verificationCode: params['verificationCode'],
                  ),
        ),
        'finishPasswordReset': _i1.MethodConnector(
          name: 'finishPasswordReset',
          params: {
            'finishPasswordResetToken': _i1.ParameterDescription(
              name: 'finishPasswordResetToken',
              type: _i1.getType<String>(),
              nullable: false,
            ),
            'newPassword': _i1.ParameterDescription(
              name: 'newPassword',
              type: _i1.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _i2.EmailIdpEndpoint)
                  .finishPasswordReset(
                    session,
                    finishPasswordResetToken:
                        params['finishPasswordResetToken'],
                    newPassword: params['newPassword'],
                  ),
        ),
        'hasAccount': _i1.MethodConnector(
          name: 'hasAccount',
          params: {},
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _i2.EmailIdpEndpoint)
                  .hasAccount(session),
        ),
      },
    );
    connectors['jwtRefresh'] = _i1.EndpointConnector(
      name: 'jwtRefresh',
      endpoint: endpoints['jwtRefresh']!,
      methodConnectors: {
        'refreshAccessToken': _i1.MethodConnector(
          name: 'refreshAccessToken',
          params: {
            'refreshToken': _i1.ParameterDescription(
              name: 'refreshToken',
              type: _i1.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['jwtRefresh'] as _i3.JwtRefreshEndpoint)
                  .refreshAccessToken(
                    session,
                    refreshToken: params['refreshToken'],
                  ),
        ),
      },
    );
    connectors['admin'] = _i1.EndpointConnector(
      name: 'admin',
      endpoint: endpoints['admin']!,
      methodConnectors: {
        'getPlatformStats': _i1.MethodConnector(
          name: 'getPlatformStats',
          params: {},
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['admin'] as _i4.AdminEndpoint)
                  .getPlatformStats(session),
        ),
        'getPendingVerifications': _i1.MethodConnector(
          name: 'getPendingVerifications',
          params: {},
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['admin'] as _i4.AdminEndpoint)
                  .getPendingVerifications(session),
        ),
        'setStudentVerification': _i1.MethodConnector(
          name: 'setStudentVerification',
          params: {
            'userId': _i1.ParameterDescription(
              name: 'userId',
              type: _i1.getType<int>(),
              nullable: false,
            ),
            'approve': _i1.ParameterDescription(
              name: 'approve',
              type: _i1.getType<bool>(),
              nullable: false,
            ),
            'notes': _i1.ParameterDescription(
              name: 'notes',
              type: _i1.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['admin'] as _i4.AdminEndpoint)
                  .setStudentVerification(
                    session,
                    userId: params['userId'],
                    approve: params['approve'],
                    notes: params['notes'],
                  ),
        ),
        'getReports': _i1.MethodConnector(
          name: 'getReports',
          params: {
            'status': _i1.ParameterDescription(
              name: 'status',
              type: _i1.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['admin'] as _i4.AdminEndpoint).getReports(
                session,
                status: params['status'],
              ),
        ),
        'resolveReport': _i1.MethodConnector(
          name: 'resolveReport',
          params: {
            'reportId': _i1.ParameterDescription(
              name: 'reportId',
              type: _i1.getType<int>(),
              nullable: false,
            ),
            'status': _i1.ParameterDescription(
              name: 'status',
              type: _i1.getType<String>(),
              nullable: false,
            ),
            'adminNotes': _i1.ParameterDescription(
              name: 'adminNotes',
              type: _i1.getType<String?>(),
              nullable: true,
            ),
            'removeListing': _i1.ParameterDescription(
              name: 'removeListing',
              type: _i1.getType<bool>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['admin'] as _i4.AdminEndpoint).resolveReport(
                    session,
                    reportId: params['reportId'],
                    status: params['status'],
                    adminNotes: params['adminNotes'],
                    removeListing: params['removeListing'],
                  ),
        ),
        'removeListingAsAdmin': _i1.MethodConnector(
          name: 'removeListingAsAdmin',
          params: {
            'listingId': _i1.ParameterDescription(
              name: 'listingId',
              type: _i1.getType<int>(),
              nullable: false,
            ),
            'reason': _i1.ParameterDescription(
              name: 'reason',
              type: _i1.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['admin'] as _i4.AdminEndpoint)
                  .removeListingAsAdmin(
                    session,
                    listingId: params['listingId'],
                    reason: params['reason'],
                  ),
        ),
        'setUserSuspension': _i1.MethodConnector(
          name: 'setUserSuspension',
          params: {
            'userId': _i1.ParameterDescription(
              name: 'userId',
              type: _i1.getType<int>(),
              nullable: false,
            ),
            'suspended': _i1.ParameterDescription(
              name: 'suspended',
              type: _i1.getType<bool>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['admin'] as _i4.AdminEndpoint).setUserSuspension(
                    session,
                    userId: params['userId'],
                    suspended: params['suspended'],
                  ),
        ),
        'upsertCollege': _i1.MethodConnector(
          name: 'upsertCollege',
          params: {
            'collegeId': _i1.ParameterDescription(
              name: 'collegeId',
              type: _i1.getType<int?>(),
              nullable: true,
            ),
            'name': _i1.ParameterDescription(
              name: 'name',
              type: _i1.getType<String>(),
              nullable: false,
            ),
            'city': _i1.ParameterDescription(
              name: 'city',
              type: _i1.getType<String>(),
              nullable: false,
            ),
            'emailDomain': _i1.ParameterDescription(
              name: 'emailDomain',
              type: _i1.getType<String?>(),
              nullable: true,
            ),
            'isActive': _i1.ParameterDescription(
              name: 'isActive',
              type: _i1.getType<bool>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['admin'] as _i4.AdminEndpoint).upsertCollege(
                    session,
                    collegeId: params['collegeId'],
                    name: params['name'],
                    city: params['city'],
                    emailDomain: params['emailDomain'],
                    isActive: params['isActive'],
                  ),
        ),
      },
    );
    connectors['auth'] = _i1.EndpointConnector(
      name: 'auth',
      endpoint: endpoints['auth']!,
      methodConnectors: {
        'getCurrentUser': _i1.MethodConnector(
          name: 'getCurrentUser',
          params: {},
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['auth'] as _i5.AuthEndpoint).getCurrentUser(
                session,
              ),
        ),
        'completeOnboarding': _i1.MethodConnector(
          name: 'completeOnboarding',
          params: {
            'name': _i1.ParameterDescription(
              name: 'name',
              type: _i1.getType<String>(),
              nullable: false,
            ),
            'email': _i1.ParameterDescription(
              name: 'email',
              type: _i1.getType<String>(),
              nullable: false,
            ),
            'collegeId': _i1.ParameterDescription(
              name: 'collegeId',
              type: _i1.getType<int>(),
              nullable: false,
            ),
            'branch': _i1.ParameterDescription(
              name: 'branch',
              type: _i1.getType<String>(),
              nullable: false,
            ),
            'academicYear': _i1.ParameterDescription(
              name: 'academicYear',
              type: _i1.getType<String>(),
              nullable: false,
            ),
            'profileImage': _i1.ParameterDescription(
              name: 'profileImage',
              type: _i1.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['auth'] as _i5.AuthEndpoint).completeOnboarding(
                    session,
                    name: params['name'],
                    email: params['email'],
                    collegeId: params['collegeId'],
                    branch: params['branch'],
                    academicYear: params['academicYear'],
                    profileImage: params['profileImage'],
                  ),
        ),
        'registerFcmToken': _i1.MethodConnector(
          name: 'registerFcmToken',
          params: {
            'fcmToken': _i1.ParameterDescription(
              name: 'fcmToken',
              type: _i1.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['auth'] as _i5.AuthEndpoint).registerFcmToken(
                    session,
                    params['fcmToken'],
                  ),
        ),
        'logout': _i1.MethodConnector(
          name: 'logout',
          params: {},
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['auth'] as _i5.AuthEndpoint).logout(session),
        ),
      },
    );
    connectors['chat'] = _i1.EndpointConnector(
      name: 'chat',
      endpoint: endpoints['chat']!,
      methodConnectors: {
        'createConversation': _i1.MethodConnector(
          name: 'createConversation',
          params: {
            'listingId': _i1.ParameterDescription(
              name: 'listingId',
              type: _i1.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['chat'] as _i6.ChatEndpoint).createConversation(
                    session,
                    params['listingId'],
                  ),
        ),
        'getConversations': _i1.MethodConnector(
          name: 'getConversations',
          params: {},
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['chat'] as _i6.ChatEndpoint)
                  .getConversations(session),
        ),
        'getMessages': _i1.MethodConnector(
          name: 'getMessages',
          params: {
            'conversationId': _i1.ParameterDescription(
              name: 'conversationId',
              type: _i1.getType<int>(),
              nullable: false,
            ),
            'page': _i1.ParameterDescription(
              name: 'page',
              type: _i1.getType<int?>(),
              nullable: true,
            ),
            'pageSize': _i1.ParameterDescription(
              name: 'pageSize',
              type: _i1.getType<int?>(),
              nullable: true,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['chat'] as _i6.ChatEndpoint).getMessages(
                session,
                params['conversationId'],
                page: params['page'],
                pageSize: params['pageSize'],
              ),
        ),
        'sendMessage': _i1.MethodConnector(
          name: 'sendMessage',
          params: {
            'conversationId': _i1.ParameterDescription(
              name: 'conversationId',
              type: _i1.getType<int>(),
              nullable: false,
            ),
            'messageText': _i1.ParameterDescription(
              name: 'messageText',
              type: _i1.getType<String>(),
              nullable: false,
            ),
            'imageUrl': _i1.ParameterDescription(
              name: 'imageUrl',
              type: _i1.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['chat'] as _i6.ChatEndpoint).sendMessage(
                session,
                conversationId: params['conversationId'],
                messageText: params['messageText'],
                imageUrl: params['imageUrl'],
              ),
        ),
        'markMessagesRead': _i1.MethodConnector(
          name: 'markMessagesRead',
          params: {
            'conversationId': _i1.ParameterDescription(
              name: 'conversationId',
              type: _i1.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['chat'] as _i6.ChatEndpoint).markMessagesRead(
                    session,
                    params['conversationId'],
                  ),
        ),
        'watchConversation': _i1.MethodStreamConnector(
          name: 'watchConversation',
          params: {
            'conversationId': _i1.ParameterDescription(
              name: 'conversationId',
              type: _i1.getType<int>(),
              nullable: false,
            ),
          },
          streamParams: {},
          returnType: _i1.MethodStreamReturnType.streamType,
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
                Map<String, Stream> streamParams,
              ) => (endpoints['chat'] as _i6.ChatEndpoint).watchConversation(
                session,
                params['conversationId'],
              ),
        ),
      },
    );
    connectors['college'] = _i1.EndpointConnector(
      name: 'college',
      endpoint: endpoints['college']!,
      methodConnectors: {
        'getColleges': _i1.MethodConnector(
          name: 'getColleges',
          params: {},
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['college'] as _i7.CollegeEndpoint)
                  .getColleges(session),
        ),
        'searchColleges': _i1.MethodConnector(
          name: 'searchColleges',
          params: {
            'query': _i1.ParameterDescription(
              name: 'query',
              type: _i1.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['college'] as _i7.CollegeEndpoint).searchColleges(
                    session,
                    params['query'],
                  ),
        ),
        'getCollegeDetails': _i1.MethodConnector(
          name: 'getCollegeDetails',
          params: {
            'collegeId': _i1.ParameterDescription(
              name: 'collegeId',
              type: _i1.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['college'] as _i7.CollegeEndpoint)
                  .getCollegeDetails(
                    session,
                    params['collegeId'],
                  ),
        ),
      },
    );
    connectors['favourite'] = _i1.EndpointConnector(
      name: 'favourite',
      endpoint: endpoints['favourite']!,
      methodConnectors: {
        'addFavourite': _i1.MethodConnector(
          name: 'addFavourite',
          params: {
            'listingId': _i1.ParameterDescription(
              name: 'listingId',
              type: _i1.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['favourite'] as _i8.FavouriteEndpoint)
                  .addFavourite(
                    session,
                    params['listingId'],
                  ),
        ),
        'removeFavourite': _i1.MethodConnector(
          name: 'removeFavourite',
          params: {
            'listingId': _i1.ParameterDescription(
              name: 'listingId',
              type: _i1.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['favourite'] as _i8.FavouriteEndpoint)
                  .removeFavourite(
                    session,
                    params['listingId'],
                  ),
        ),
        'isFavourite': _i1.MethodConnector(
          name: 'isFavourite',
          params: {
            'listingId': _i1.ParameterDescription(
              name: 'listingId',
              type: _i1.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['favourite'] as _i8.FavouriteEndpoint).isFavourite(
                    session,
                    params['listingId'],
                  ),
        ),
        'getMyFavourites': _i1.MethodConnector(
          name: 'getMyFavourites',
          params: {
            'page': _i1.ParameterDescription(
              name: 'page',
              type: _i1.getType<int?>(),
              nullable: true,
            ),
            'pageSize': _i1.ParameterDescription(
              name: 'pageSize',
              type: _i1.getType<int?>(),
              nullable: true,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['favourite'] as _i8.FavouriteEndpoint)
                  .getMyFavourites(
                    session,
                    page: params['page'],
                    pageSize: params['pageSize'],
                  ),
        ),
      },
    );
    connectors['health'] = _i1.EndpointConnector(
      name: 'health',
      endpoint: endpoints['health']!,
      methodConnectors: {
        'check': _i1.MethodConnector(
          name: 'check',
          params: {},
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['health'] as _i9.HealthEndpoint).check(session),
        ),
      },
    );
    connectors['listing'] = _i1.EndpointConnector(
      name: 'listing',
      endpoint: endpoints['listing']!,
      methodConnectors: {
        'createListing': _i1.MethodConnector(
          name: 'createListing',
          params: {
            'input': _i1.ParameterDescription(
              name: 'input',
              type: _i1.getType<_i21.ListingInput>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['listing'] as _i10.ListingEndpoint).createListing(
                    session,
                    params['input'],
                  ),
        ),
        'updateListing': _i1.MethodConnector(
          name: 'updateListing',
          params: {
            'listingId': _i1.ParameterDescription(
              name: 'listingId',
              type: _i1.getType<int>(),
              nullable: false,
            ),
            'input': _i1.ParameterDescription(
              name: 'input',
              type: _i1.getType<_i21.ListingInput>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['listing'] as _i10.ListingEndpoint).updateListing(
                    session,
                    params['listingId'],
                    params['input'],
                  ),
        ),
        'deleteListing': _i1.MethodConnector(
          name: 'deleteListing',
          params: {
            'listingId': _i1.ParameterDescription(
              name: 'listingId',
              type: _i1.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['listing'] as _i10.ListingEndpoint).deleteListing(
                    session,
                    params['listingId'],
                  ),
        ),
        'getListingById': _i1.MethodConnector(
          name: 'getListingById',
          params: {
            'listingId': _i1.ParameterDescription(
              name: 'listingId',
              type: _i1.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['listing'] as _i10.ListingEndpoint).getListingById(
                    session,
                    params['listingId'],
                  ),
        ),
        'getListings': _i1.MethodConnector(
          name: 'getListings',
          params: {
            'collegeId': _i1.ParameterDescription(
              name: 'collegeId',
              type: _i1.getType<int?>(),
              nullable: true,
            ),
            'transactionType': _i1.ParameterDescription(
              name: 'transactionType',
              type: _i1.getType<String?>(),
              nullable: true,
            ),
            'condition': _i1.ParameterDescription(
              name: 'condition',
              type: _i1.getType<String?>(),
              nullable: true,
            ),
            'sortBy': _i1.ParameterDescription(
              name: 'sortBy',
              type: _i1.getType<String?>(),
              nullable: true,
            ),
            'page': _i1.ParameterDescription(
              name: 'page',
              type: _i1.getType<int?>(),
              nullable: true,
            ),
            'pageSize': _i1.ParameterDescription(
              name: 'pageSize',
              type: _i1.getType<int?>(),
              nullable: true,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['listing'] as _i10.ListingEndpoint).getListings(
                    session,
                    collegeId: params['collegeId'],
                    transactionType: params['transactionType'],
                    condition: params['condition'],
                    sortBy: params['sortBy'],
                    page: params['page'],
                    pageSize: params['pageSize'],
                  ),
        ),
        'getFeaturedListings': _i1.MethodConnector(
          name: 'getFeaturedListings',
          params: {
            'collegeId': _i1.ParameterDescription(
              name: 'collegeId',
              type: _i1.getType<int?>(),
              nullable: true,
            ),
            'limit': _i1.ParameterDescription(
              name: 'limit',
              type: _i1.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['listing'] as _i10.ListingEndpoint)
                  .getFeaturedListings(
                    session,
                    collegeId: params['collegeId'],
                    limit: params['limit'],
                  ),
        ),
        'getRecommendedListings': _i1.MethodConnector(
          name: 'getRecommendedListings',
          params: {
            'collegeId': _i1.ParameterDescription(
              name: 'collegeId',
              type: _i1.getType<int?>(),
              nullable: true,
            ),
            'limit': _i1.ParameterDescription(
              name: 'limit',
              type: _i1.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['listing'] as _i10.ListingEndpoint)
                  .getRecommendedListings(
                    session,
                    collegeId: params['collegeId'],
                    limit: params['limit'],
                  ),
        ),
        'getMyListings': _i1.MethodConnector(
          name: 'getMyListings',
          params: {
            'status': _i1.ParameterDescription(
              name: 'status',
              type: _i1.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['listing'] as _i10.ListingEndpoint).getMyListings(
                    session,
                    status: params['status'],
                  ),
        ),
        'updateListingStatus': _i1.MethodConnector(
          name: 'updateListingStatus',
          params: {
            'listingId': _i1.ParameterDescription(
              name: 'listingId',
              type: _i1.getType<int>(),
              nullable: false,
            ),
            'status': _i1.ParameterDescription(
              name: 'status',
              type: _i1.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['listing'] as _i10.ListingEndpoint)
                  .updateListingStatus(
                    session,
                    params['listingId'],
                    params['status'],
                  ),
        ),
      },
    );
    connectors['notification'] = _i1.EndpointConnector(
      name: 'notification',
      endpoint: endpoints['notification']!,
      methodConnectors: {
        'getNotifications': _i1.MethodConnector(
          name: 'getNotifications',
          params: {
            'page': _i1.ParameterDescription(
              name: 'page',
              type: _i1.getType<int?>(),
              nullable: true,
            ),
            'pageSize': _i1.ParameterDescription(
              name: 'pageSize',
              type: _i1.getType<int?>(),
              nullable: true,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['notification'] as _i11.NotificationEndpoint)
                      .getNotifications(
                        session,
                        page: params['page'],
                        pageSize: params['pageSize'],
                      ),
        ),
        'markNotificationRead': _i1.MethodConnector(
          name: 'markNotificationRead',
          params: {
            'notificationId': _i1.ParameterDescription(
              name: 'notificationId',
              type: _i1.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['notification'] as _i11.NotificationEndpoint)
                      .markNotificationRead(
                        session,
                        params['notificationId'],
                      ),
        ),
        'markAllRead': _i1.MethodConnector(
          name: 'markAllRead',
          params: {},
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['notification'] as _i11.NotificationEndpoint)
                      .markAllRead(session),
        ),
        'getUnreadCount': _i1.MethodConnector(
          name: 'getUnreadCount',
          params: {},
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['notification'] as _i11.NotificationEndpoint)
                      .getUnreadCount(session),
        ),
      },
    );
    connectors['offer'] = _i1.EndpointConnector(
      name: 'offer',
      endpoint: endpoints['offer']!,
      methodConnectors: {
        'createOffer': _i1.MethodConnector(
          name: 'createOffer',
          params: {
            'listingId': _i1.ParameterDescription(
              name: 'listingId',
              type: _i1.getType<int>(),
              nullable: false,
            ),
            'offerType': _i1.ParameterDescription(
              name: 'offerType',
              type: _i1.getType<String>(),
              nullable: false,
            ),
            'proposedPrice': _i1.ParameterDescription(
              name: 'proposedPrice',
              type: _i1.getType<double?>(),
              nullable: true,
            ),
            'proposedExchangeBook': _i1.ParameterDescription(
              name: 'proposedExchangeBook',
              type: _i1.getType<String?>(),
              nullable: true,
            ),
            'rentalDays': _i1.ParameterDescription(
              name: 'rentalDays',
              type: _i1.getType<int?>(),
              nullable: true,
            ),
            'message': _i1.ParameterDescription(
              name: 'message',
              type: _i1.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['offer'] as _i12.OfferEndpoint).createOffer(
                session,
                listingId: params['listingId'],
                offerType: params['offerType'],
                proposedPrice: params['proposedPrice'],
                proposedExchangeBook: params['proposedExchangeBook'],
                rentalDays: params['rentalDays'],
                message: params['message'],
              ),
        ),
        'respondToOffer': _i1.MethodConnector(
          name: 'respondToOffer',
          params: {
            'offerId': _i1.ParameterDescription(
              name: 'offerId',
              type: _i1.getType<int>(),
              nullable: false,
            ),
            'action': _i1.ParameterDescription(
              name: 'action',
              type: _i1.getType<String>(),
              nullable: false,
            ),
            'meetupLocation': _i1.ParameterDescription(
              name: 'meetupLocation',
              type: _i1.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['offer'] as _i12.OfferEndpoint).respondToOffer(
                    session,
                    offerId: params['offerId'],
                    action: params['action'],
                    meetupLocation: params['meetupLocation'],
                  ),
        ),
        'getOffers': _i1.MethodConnector(
          name: 'getOffers',
          params: {
            'roleFilter': _i1.ParameterDescription(
              name: 'roleFilter',
              type: _i1.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['offer'] as _i12.OfferEndpoint).getOffers(
                session,
                roleFilter: params['roleFilter'],
              ),
        ),
        'getOffersForListing': _i1.MethodConnector(
          name: 'getOffersForListing',
          params: {
            'listingId': _i1.ParameterDescription(
              name: 'listingId',
              type: _i1.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['offer'] as _i12.OfferEndpoint)
                  .getOffersForListing(
                    session,
                    params['listingId'],
                  ),
        ),
      },
    );
    connectors['profile'] = _i1.EndpointConnector(
      name: 'profile',
      endpoint: endpoints['profile']!,
      methodConnectors: {
        'getProfile': _i1.MethodConnector(
          name: 'getProfile',
          params: {},
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['profile'] as _i13.ProfileEndpoint)
                  .getProfile(session),
        ),
        'getSellerProfile': _i1.MethodConnector(
          name: 'getSellerProfile',
          params: {
            'userId': _i1.ParameterDescription(
              name: 'userId',
              type: _i1.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['profile'] as _i13.ProfileEndpoint)
                  .getSellerProfile(
                    session,
                    params['userId'],
                  ),
        ),
        'updateProfile': _i1.MethodConnector(
          name: 'updateProfile',
          params: {
            'name': _i1.ParameterDescription(
              name: 'name',
              type: _i1.getType<String>(),
              nullable: false,
            ),
            'collegeId': _i1.ParameterDescription(
              name: 'collegeId',
              type: _i1.getType<int?>(),
              nullable: true,
            ),
            'branch': _i1.ParameterDescription(
              name: 'branch',
              type: _i1.getType<String?>(),
              nullable: true,
            ),
            'academicYear': _i1.ParameterDescription(
              name: 'academicYear',
              type: _i1.getType<String?>(),
              nullable: true,
            ),
            'notificationsEnabled': _i1.ParameterDescription(
              name: 'notificationsEnabled',
              type: _i1.getType<bool?>(),
              nullable: true,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['profile'] as _i13.ProfileEndpoint).updateProfile(
                    session,
                    name: params['name'],
                    collegeId: params['collegeId'],
                    branch: params['branch'],
                    academicYear: params['academicYear'],
                    notificationsEnabled: params['notificationsEnabled'],
                  ),
        ),
        'updateProfileImage': _i1.MethodConnector(
          name: 'updateProfileImage',
          params: {
            'imageUrl': _i1.ParameterDescription(
              name: 'imageUrl',
              type: _i1.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['profile'] as _i13.ProfileEndpoint)
                  .updateProfileImage(
                    session,
                    params['imageUrl'],
                  ),
        ),
        'verifyStudent': _i1.MethodConnector(
          name: 'verifyStudent',
          params: {
            'studentIdNotes': _i1.ParameterDescription(
              name: 'studentIdNotes',
              type: _i1.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['profile'] as _i13.ProfileEndpoint).verifyStudent(
                    session,
                    studentIdNotes: params['studentIdNotes'],
                  ),
        ),
      },
    );
    connectors['rental'] = _i1.EndpointConnector(
      name: 'rental',
      endpoint: endpoints['rental']!,
      methodConnectors: {
        'requestRental': _i1.MethodConnector(
          name: 'requestRental',
          params: {
            'listingId': _i1.ParameterDescription(
              name: 'listingId',
              type: _i1.getType<int>(),
              nullable: false,
            ),
            'rentalDays': _i1.ParameterDescription(
              name: 'rentalDays',
              type: _i1.getType<int?>(),
              nullable: true,
            ),
            'meetupLocation': _i1.ParameterDescription(
              name: 'meetupLocation',
              type: _i1.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['rental'] as _i14.RentalEndpoint).requestRental(
                    session,
                    listingId: params['listingId'],
                    rentalDays: params['rentalDays'],
                    meetupLocation: params['meetupLocation'],
                  ),
        ),
        'confirmRental': _i1.MethodConnector(
          name: 'confirmRental',
          params: {
            'transactionId': _i1.ParameterDescription(
              name: 'transactionId',
              type: _i1.getType<int>(),
              nullable: false,
            ),
            'meetupLocation': _i1.ParameterDescription(
              name: 'meetupLocation',
              type: _i1.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['rental'] as _i14.RentalEndpoint).confirmRental(
                    session,
                    transactionId: params['transactionId'],
                    meetupLocation: params['meetupLocation'],
                  ),
        ),
        'confirmReturn': _i1.MethodConnector(
          name: 'confirmReturn',
          params: {
            'transactionId': _i1.ParameterDescription(
              name: 'transactionId',
              type: _i1.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['rental'] as _i14.RentalEndpoint).confirmReturn(
                    session,
                    params['transactionId'],
                  ),
        ),
        'getRentalRecords': _i1.MethodConnector(
          name: 'getRentalRecords',
          params: {},
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['rental'] as _i14.RentalEndpoint)
                  .getRentalRecords(session),
        ),
      },
    );
    connectors['report'] = _i1.EndpointConnector(
      name: 'report',
      endpoint: endpoints['report']!,
      methodConnectors: {
        'reportListing': _i1.MethodConnector(
          name: 'reportListing',
          params: {
            'listingId': _i1.ParameterDescription(
              name: 'listingId',
              type: _i1.getType<int>(),
              nullable: false,
            ),
            'reason': _i1.ParameterDescription(
              name: 'reason',
              type: _i1.getType<String>(),
              nullable: false,
            ),
            'description': _i1.ParameterDescription(
              name: 'description',
              type: _i1.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['report'] as _i15.ReportEndpoint).reportListing(
                    session,
                    listingId: params['listingId'],
                    reason: params['reason'],
                    description: params['description'],
                  ),
        ),
        'getMyReports': _i1.MethodConnector(
          name: 'getMyReports',
          params: {},
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['report'] as _i15.ReportEndpoint)
                  .getMyReports(session),
        ),
      },
    );
    connectors['review'] = _i1.EndpointConnector(
      name: 'review',
      endpoint: endpoints['review']!,
      methodConnectors: {
        'createReview': _i1.MethodConnector(
          name: 'createReview',
          params: {
            'transactionId': _i1.ParameterDescription(
              name: 'transactionId',
              type: _i1.getType<int>(),
              nullable: false,
            ),
            'rating': _i1.ParameterDescription(
              name: 'rating',
              type: _i1.getType<int>(),
              nullable: false,
            ),
            'comment': _i1.ParameterDescription(
              name: 'comment',
              type: _i1.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['review'] as _i16.ReviewEndpoint).createReview(
                    session,
                    transactionId: params['transactionId'],
                    rating: params['rating'],
                    comment: params['comment'],
                  ),
        ),
        'getReviews': _i1.MethodConnector(
          name: 'getReviews',
          params: {
            'userId': _i1.ParameterDescription(
              name: 'userId',
              type: _i1.getType<int>(),
              nullable: false,
            ),
            'page': _i1.ParameterDescription(
              name: 'page',
              type: _i1.getType<int?>(),
              nullable: true,
            ),
            'pageSize': _i1.ParameterDescription(
              name: 'pageSize',
              type: _i1.getType<int?>(),
              nullable: true,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['review'] as _i16.ReviewEndpoint).getReviews(
                    session,
                    params['userId'],
                    page: params['page'],
                    pageSize: params['pageSize'],
                  ),
        ),
      },
    );
    connectors['search'] = _i1.EndpointConnector(
      name: 'search',
      endpoint: endpoints['search']!,
      methodConnectors: {
        'searchBooks': _i1.MethodConnector(
          name: 'searchBooks',
          params: {
            'query': _i1.ParameterDescription(
              name: 'query',
              type: _i1.getType<String?>(),
              nullable: true,
            ),
            'collegeId': _i1.ParameterDescription(
              name: 'collegeId',
              type: _i1.getType<int?>(),
              nullable: true,
            ),
            'category': _i1.ParameterDescription(
              name: 'category',
              type: _i1.getType<String?>(),
              nullable: true,
            ),
            'branch': _i1.ParameterDescription(
              name: 'branch',
              type: _i1.getType<String?>(),
              nullable: true,
            ),
            'semester': _i1.ParameterDescription(
              name: 'semester',
              type: _i1.getType<int?>(),
              nullable: true,
            ),
            'condition': _i1.ParameterDescription(
              name: 'condition',
              type: _i1.getType<String?>(),
              nullable: true,
            ),
            'transactionType': _i1.ParameterDescription(
              name: 'transactionType',
              type: _i1.getType<String?>(),
              nullable: true,
            ),
            'minPrice': _i1.ParameterDescription(
              name: 'minPrice',
              type: _i1.getType<double?>(),
              nullable: true,
            ),
            'maxPrice': _i1.ParameterDescription(
              name: 'maxPrice',
              type: _i1.getType<double?>(),
              nullable: true,
            ),
            'sortBy': _i1.ParameterDescription(
              name: 'sortBy',
              type: _i1.getType<String?>(),
              nullable: true,
            ),
            'page': _i1.ParameterDescription(
              name: 'page',
              type: _i1.getType<int?>(),
              nullable: true,
            ),
            'pageSize': _i1.ParameterDescription(
              name: 'pageSize',
              type: _i1.getType<int?>(),
              nullable: true,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['search'] as _i17.SearchEndpoint).searchBooks(
                    session,
                    query: params['query'],
                    collegeId: params['collegeId'],
                    category: params['category'],
                    branch: params['branch'],
                    semester: params['semester'],
                    condition: params['condition'],
                    transactionType: params['transactionType'],
                    minPrice: params['minPrice'],
                    maxPrice: params['maxPrice'],
                    sortBy: params['sortBy'],
                    page: params['page'],
                    pageSize: params['pageSize'],
                  ),
        ),
        'getSuggestions': _i1.MethodConnector(
          name: 'getSuggestions',
          params: {
            'prefix': _i1.ParameterDescription(
              name: 'prefix',
              type: _i1.getType<String>(),
              nullable: false,
            ),
            'collegeId': _i1.ParameterDescription(
              name: 'collegeId',
              type: _i1.getType<int?>(),
              nullable: true,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['search'] as _i17.SearchEndpoint).getSuggestions(
                    session,
                    params['prefix'],
                    collegeId: params['collegeId'],
                  ),
        ),
        'getFilters': _i1.MethodConnector(
          name: 'getFilters',
          params: {
            'collegeId': _i1.ParameterDescription(
              name: 'collegeId',
              type: _i1.getType<int?>(),
              nullable: true,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['search'] as _i17.SearchEndpoint).getFilters(
                    session,
                    collegeId: params['collegeId'],
                  ),
        ),
        'getListingsByCategory': _i1.MethodConnector(
          name: 'getListingsByCategory',
          params: {
            'category': _i1.ParameterDescription(
              name: 'category',
              type: _i1.getType<String>(),
              nullable: false,
            ),
            'collegeId': _i1.ParameterDescription(
              name: 'collegeId',
              type: _i1.getType<int?>(),
              nullable: true,
            ),
            'sortBy': _i1.ParameterDescription(
              name: 'sortBy',
              type: _i1.getType<String?>(),
              nullable: true,
            ),
            'page': _i1.ParameterDescription(
              name: 'page',
              type: _i1.getType<int?>(),
              nullable: true,
            ),
            'pageSize': _i1.ParameterDescription(
              name: 'pageSize',
              type: _i1.getType<int?>(),
              nullable: true,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['search'] as _i17.SearchEndpoint)
                  .getListingsByCategory(
                    session,
                    params['category'],
                    collegeId: params['collegeId'],
                    sortBy: params['sortBy'],
                    page: params['page'],
                    pageSize: params['pageSize'],
                  ),
        ),
      },
    );
    connectors['transaction'] = _i1.EndpointConnector(
      name: 'transaction',
      endpoint: endpoints['transaction']!,
      methodConnectors: {
        'createTransaction': _i1.MethodConnector(
          name: 'createTransaction',
          params: {
            'listingId': _i1.ParameterDescription(
              name: 'listingId',
              type: _i1.getType<int>(),
              nullable: false,
            ),
            'transactionType': _i1.ParameterDescription(
              name: 'transactionType',
              type: _i1.getType<String>(),
              nullable: false,
            ),
            'agreedPrice': _i1.ParameterDescription(
              name: 'agreedPrice',
              type: _i1.getType<double?>(),
              nullable: true,
            ),
            'exchangeNotes': _i1.ParameterDescription(
              name: 'exchangeNotes',
              type: _i1.getType<String?>(),
              nullable: true,
            ),
            'meetupLocation': _i1.ParameterDescription(
              name: 'meetupLocation',
              type: _i1.getType<String?>(),
              nullable: true,
            ),
            'rentalDays': _i1.ParameterDescription(
              name: 'rentalDays',
              type: _i1.getType<int?>(),
              nullable: true,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['transaction'] as _i18.TransactionEndpoint)
                  .createTransaction(
                    session,
                    listingId: params['listingId'],
                    transactionType: params['transactionType'],
                    agreedPrice: params['agreedPrice'],
                    exchangeNotes: params['exchangeNotes'],
                    meetupLocation: params['meetupLocation'],
                    rentalDays: params['rentalDays'],
                  ),
        ),
        'updateTransactionStatus': _i1.MethodConnector(
          name: 'updateTransactionStatus',
          params: {
            'transactionId': _i1.ParameterDescription(
              name: 'transactionId',
              type: _i1.getType<int>(),
              nullable: false,
            ),
            'newStatus': _i1.ParameterDescription(
              name: 'newStatus',
              type: _i1.getType<String>(),
              nullable: false,
            ),
            'meetupLocation': _i1.ParameterDescription(
              name: 'meetupLocation',
              type: _i1.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['transaction'] as _i18.TransactionEndpoint)
                  .updateTransactionStatus(
                    session,
                    transactionId: params['transactionId'],
                    newStatus: params['newStatus'],
                    meetupLocation: params['meetupLocation'],
                  ),
        ),
        'confirmHandover': _i1.MethodConnector(
          name: 'confirmHandover',
          params: {
            'transactionId': _i1.ParameterDescription(
              name: 'transactionId',
              type: _i1.getType<int>(),
              nullable: false,
            ),
            'meetupLocation': _i1.ParameterDescription(
              name: 'meetupLocation',
              type: _i1.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['transaction'] as _i18.TransactionEndpoint)
                  .confirmHandover(
                    session,
                    transactionId: params['transactionId'],
                    meetupLocation: params['meetupLocation'],
                  ),
        ),
        'getMyTransactions': _i1.MethodConnector(
          name: 'getMyTransactions',
          params: {
            'filter': _i1.ParameterDescription(
              name: 'filter',
              type: _i1.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['transaction'] as _i18.TransactionEndpoint)
                  .getMyTransactions(
                    session,
                    filter: params['filter'],
                  ),
        ),
        'getTransactionById': _i1.MethodConnector(
          name: 'getTransactionById',
          params: {
            'transactionId': _i1.ParameterDescription(
              name: 'transactionId',
              type: _i1.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['transaction'] as _i18.TransactionEndpoint)
                  .getTransactionById(
                    session,
                    params['transactionId'],
                  ),
        ),
      },
    );
    connectors['upload'] = _i1.EndpointConnector(
      name: 'upload',
      endpoint: endpoints['upload']!,
      methodConnectors: {
        'getUploadDescription': _i1.MethodConnector(
          name: 'getUploadDescription',
          params: {
            'folder': _i1.ParameterDescription(
              name: 'folder',
              type: _i1.getType<String>(),
              nullable: false,
            ),
            'fileExtension': _i1.ParameterDescription(
              name: 'fileExtension',
              type: _i1.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['upload'] as _i19.UploadEndpoint)
                  .getUploadDescription(
                    session,
                    folder: params['folder'],
                    fileExtension: params['fileExtension'],
                  ),
        ),
        'verifyUpload': _i1.MethodConnector(
          name: 'verifyUpload',
          params: {
            'storagePath': _i1.ParameterDescription(
              name: 'storagePath',
              type: _i1.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['upload'] as _i19.UploadEndpoint).verifyUpload(
                    session,
                    params['storagePath'],
                  ),
        ),
        'deleteUploadedFile': _i1.MethodConnector(
          name: 'deleteUploadedFile',
          params: {
            'storagePath': _i1.ParameterDescription(
              name: 'storagePath',
              type: _i1.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['upload'] as _i19.UploadEndpoint)
                  .deleteUploadedFile(
                    session,
                    params['storagePath'],
                  ),
        ),
      },
    );
    connectors['greeting'] = _i1.EndpointConnector(
      name: 'greeting',
      endpoint: endpoints['greeting']!,
      methodConnectors: {
        'hello': _i1.MethodConnector(
          name: 'hello',
          params: {
            'name': _i1.ParameterDescription(
              name: 'name',
              type: _i1.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['greeting'] as _i20.GreetingEndpoint).hello(
                session,
                params['name'],
              ),
        ),
      },
    );
    modules['serverpod_auth_idp'] = _i22.Endpoints()
      ..initializeEndpoints(server);
    modules['serverpod_auth_core'] = _i23.Endpoints()
      ..initializeEndpoints(server);
  }
}

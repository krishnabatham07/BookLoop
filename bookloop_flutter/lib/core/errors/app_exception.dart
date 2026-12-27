import 'package:bookloop_client/bookloop_client.dart';

/// Centralized human-readable error parser for Serverpod and network exceptions.
String formatErrorMessage(Object error) {
  if (error is BookLoopException) {
    return error.message;
  }
  if (error is ServerpodClientException) {
    if (error.statusCode == 401) {
      return 'Please sign in to continue.';
    }
    if (error.statusCode == 403) {
      return 'You do not have permission to perform this action.';
    }
    if (error.statusCode == 404) {
      return 'The requested item could not be found.';
    }
    if (error.message.isNotEmpty) {
      return error.message;
    }
    return 'Server error (${error.statusCode}). Please try again.';
  }

  final text = error.toString();
  if (text.contains('SocketException') ||
      text.contains('ClientException') ||
      text.contains('Connection refused') ||
      text.contains('Failed host lookup')) {
    return 'Unable to connect to BookLoop server. Check your internet connection.';
  }

  if (text.startsWith('Exception: ')) {
    return text.substring('Exception: '.length);
  }
  return text;
}

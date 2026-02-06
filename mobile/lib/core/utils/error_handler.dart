import 'package:dio/dio.dart';

class ErrorHandler {
  static String getErrorMessage(Object error) {
    if (error is DioException) {
      if (error.response != null) {
        final statusCode = error.response?.statusCode;
        final data = error.response?.data;

        // Try to get message from backend response { "error": "..." }
        String? serverMsg;
        if (data is Map && data.containsKey('error')) {
          serverMsg = data['error'];
        }

        switch (statusCode) {
          case 400:
            return serverMsg ?? 'Invalid Request. Please check your data.';
          case 401:
            return 'Incorrect Email or Password.'; // Friendly message for Login
          case 403:
            return 'Access Denied.';
          case 404:
            return 'Resource not found.';
          case 500:
            return 'Server Error. Please try again later.';
        }
      }
      return 'Network Error. Check your connection.';
    }
    return error.toString();
  }
}

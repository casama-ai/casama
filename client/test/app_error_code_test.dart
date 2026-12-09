// Every app_error_shown carries a stable code, never message text (ERROR-CLEANUP-PLAN 6.3).
import 'dart:async';

import 'package:casama/core/widgets.dart';
import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:supabase_flutter/supabase_flutter.dart' as sb;

DioException _dio({
  int? status,
  Object? data,
  DioExceptionType type = DioExceptionType.badResponse,
}) {
  final options = RequestOptions(path: '/v1/bots/b1/chat');
  return DioException(
    requestOptions: options,
    type: type,
    response: status == null
        ? null
        : Response(requestOptions: options, statusCode: status, data: data),
  );
}

void main() {
  test('a gateway page with no problem body gets its status class', () {
    final f = errorShownFields(
      _dio(status: 502, data: '<html>Bad gateway</html>'),
    );
    expect(f.code, 'http_5xx');
    expect(f.status, 502);
    expect(f.kind, 'server');
  });

  test('no answer at all names how the request failed', () {
    final f = errorShownFields(_dio(type: DioExceptionType.connectionError));
    expect(f.code, 'connection_error');
    expect(f.kind, 'network');
  });

  test(
    'an auth error without a code falls back to its status, then its type',
    () {
      expect(
        errorShownFields(
          const sb.AuthException('Secret text', statusCode: '400'),
        ).code,
        'auth_http_400',
      );
      expect(
        errorShownFields(const sb.AuthException('Secret text')).code,
        'auth_exception',
      );
    },
  );

  test('other errors use their type, never the message', () {
    expect(errorShownFields(TimeoutException('x')).code, 'timeout');
    expect(errorShownFields(StateError('Ana Cruz')).code, 'state_error');
    expect(errorShownFields('Ana Cruz').code, 'message_error');
  });
}

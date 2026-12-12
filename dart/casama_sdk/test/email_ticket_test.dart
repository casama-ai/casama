import 'dart:convert';
import 'dart:io';

import 'package:casama_sdk/casama_sdk.dart';
import 'package:dio/dio.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:test/test.dart';

/// Email tickets (D-692): the SDK asks the API for one, solving the puzzle the server sets, and
/// sends it to Supabase Auth as the captcha token.
void main() {
  late HttpServer server;
  late CasamaApi api;
  final seen = <Map<String, dynamic>>[];
  var ticketStatus = 200;
  var ticketBody = <String, dynamic>{
    'ticket': 'v1.1.p.abc',
    'expires_at': '2026-12-12T00:00:00Z',
  };

  setUp(() async {
    seen.clear();
    ticketStatus = 200;
    ticketBody = {'ticket': 'v1.1.p.abc', 'expires_at': '2026-12-12T00:00:00Z'};
    server = await HttpServer.bind(InternetAddress.loopbackIPv4, 0);
    server.listen((req) async {
      final body = await utf8.decodeStream(req);
      req.response.headers.contentType = ContentType.json;
      if (req.uri.path == '/v1/signup/challenge') {
        req.response.write(
          jsonEncode({
            'challenge': 'v1.4.1.x.y',
            'difficulty': 4,
            'expires_at': '2026-12-12T00:00:00Z',
          }),
        );
      } else if (req.uri.path == '/v1/auth/email-ticket') {
        seen.add(jsonDecode(body) as Map<String, dynamic>);
        req.response.statusCode = ticketStatus;
        req.response.write(jsonEncode(ticketBody));
      } else {
        req.response.statusCode = 404;
      }
      await req.response.close();
    });
    api = CasamaApi(
      dio: Dio(BaseOptions(baseUrl: 'http://127.0.0.1:${server.port}')),
      interceptors: const [],
    );
  });
  tearDown(() => server.close(force: true));

  PublicConfig config({bool? tickets}) => PublicConfig.fromJson({
    'product_name': 'Casama',
    'api_version': '1',
    'supabase_url': 'https://auth.example',
    'supabase_anon_key': 'anon',
    'billing_enabled': false,
    'default_models': <String, String>{},
    'default_reasoning_effort': 'medium',
    'signup_proofs': ['pow'],
    'email_tickets': ?tickets,
  });

  test('none from a server that does not hand them out', () async {
    expect(
      await emailTicket(
        api,
        config(),
        email: 'a@b.co',
        kind: EmailTicketRequestKindEnum.signIn,
      ),
      isNull,
    );
    expect(seen, isEmpty);
  });

  test(
    'solves the puzzle and asks for a ticket for the trimmed address',
    () async {
      final t = await emailTicket(
        api,
        config(tickets: true),
        email: ' a@b.co ',
        kind: EmailTicketRequestKindEnum.reset,
        source: EmailTicketRequestSource_Enum.cli,
      );
      expect(t, 'v1.1.p.abc');
      expect(seen.single['email'], 'a@b.co');
      expect(seen.single['kind'], 'reset');
      expect(seen.single['source'], 'cli');
      final proof = seen.single['proof'] as Map<String, dynamic>;
      expect(proof['kind'], 'pow');
      expect(proof['challenge'], 'v1.4.1.x.y');
      expect(proof['nonce'], isA<String>());
    },
  );

  test('passes a proof the app already has', () async {
    await emailTicket(
      api,
      config(tickets: true),
      email: 'a@b.co',
      kind: EmailTicketRequestKindEnum.signIn,
      proof: {'kind': 'turnstile', 'token': 'tok'},
    );
    expect(seen.single['proof'], {'kind': 'turnstile', 'token': 'tok'});
  });

  test('a refusal says why; an unreachable server gives none', () async {
    ticketStatus = 429;
    ticketBody = {
      'code': 'email_limit',
      'detail': 'Too many sign-in emails.',
      'status': 429,
      'title': 'x',
    };
    await expectLater(
      emailTicket(
        api,
        config(tickets: true),
        email: 'a@b.co',
        kind: EmailTicketRequestKindEnum.signIn,
      ),
      throwsA(
        isA<EmailTicketRefused>().having((e) => e.code, 'code', 'email_limit'),
      ),
    );
    await server.close(force: true);
    expect(
      await emailTicket(
        api,
        config(tickets: true),
        email: 'a@b.co',
        kind: EmailTicketRequestKindEnum.signIn,
      ),
      isNull,
    );
  });

  test('sendMagicLink sends the ticket as the captcha token', () async {
    Map<String, dynamic>? sent;
    final auth = AuthClient(
      supabaseUrl: 'https://auth.example',
      anonKey: 'anon',
      httpClient: MockClient((req) async {
        sent = jsonDecode(req.body) as Map<String, dynamic>;
        return http.Response('{}', 200);
      }),
    );
    await auth.sendMagicLink(email: 'a@b.co', ticket: 'v1.1.p.abc');
    expect(sent!['gotrue_meta_security'], {'captcha_token': 'v1.1.p.abc'});
    await auth.sendMagicLink(email: 'a@b.co');
    expect(sent!.containsKey('gotrue_meta_security'), isFalse);
  });
}

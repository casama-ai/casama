import 'package:casama_api/casama_api.dart';
import 'package:dio/dio.dart';

import 'signup_proof.dart';

/// The server wouldn't sign an email ticket: [code] is `proof_failed` (the check didn't pass) or
/// `email_limit` (too many emails for this address or network lately).
class EmailTicketRefused implements Exception {
  EmailTicketRefused(this.code, [this.message]);

  final String code;
  final String? message;

  @override
  String toString() => message ?? code;
}

/// A ticket for a sign-in code, link or reset email (AUTH-EMAIL-PROOF-PLAN, D-692), to send to
/// Supabase Auth as `gotrue_meta_security.captcha_token`, or null when this server doesn't hand
/// them out or couldn't be reached (an older server; Auth then sends the email as before).
///
/// It checks the same proof sign-up does: pass [proof] when the app already has one (a Turnstile
/// token on the web), otherwise the server's puzzle is solved with [solve] (apps pass an
/// isolate-backed version). The ticket also counts as the sign-up proof of an account the email
/// makes: send `{'kind': 'email_ticket', 'token': ticket}` as `signup_proof`, since the puzzle it
/// used can't be used twice. Throws [EmailTicketRefused] when the server says no.
Future<String?> emailTicket(
  CasamaApi api,
  PublicConfig config, {
  required String email,
  required EmailTicketRequestKindEnum kind,
  EmailTicketRequestSource_Enum? source,
  Map<String, Object?>? proof,
  Future<String> Function(String challenge, int difficulty)? solve,
}) async {
  if (config.emailTickets != true) return null;
  try {
    final p = proof ?? await signupProof(api, config, solve: solve);
    final r = await api.getSystemApi().createEmailTicket(
      emailTicketRequest: EmailTicketRequest(
        email: email.trim(),
        kind: kind,
        source_: source,
        proof: _proof(p),
      ),
    );
    return r.data?.ticket;
  } on DioException catch (e) {
    final status = e.response?.statusCode;
    final data = e.response?.data;
    if ((status == 400 || status == 429) &&
        data is Map &&
        data['code'] is String) {
      throw EmailTicketRefused(
        data['code'] as String,
        data['detail'] as String?,
      );
    }
    return null;
  }
}

EmailTicketProof? _proof(Map<String, Object?>? p) {
  if (p == null) return null;
  final kind = EmailTicketProofKindEnum.values
      .where((k) => k.value == p['kind'])
      .firstOrNull;
  if (kind == null) return null;
  return EmailTicketProof(
    kind: kind,
    token: p['token'] as String?,
    challenge: p['challenge'] as String?,
    nonce: p['nonce'] as String?,
  );
}

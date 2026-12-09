import 'dart:convert';

import 'package:crypto/crypto.dart';
import 'package:flutter/foundation.dart';

/// SHA-256 of the lowercased QA test account emails whose Settings show "Wipe test account &
/// reset app" in release builds too (Oliver, 2026-12-09). Hashes, so the open-source app doesn't
/// publish the addresses. The server is the real gate: `POST /v1/privacy/qa-wipe` only wipes
/// emails in its `QA_SELF_WIPE_EMAILS`, so keep this list matching that one.
const _qaWipeEmailHashes = {
  '5a97e70b7ee411423015bda2b0da1b3c7461ea45bf760098d6bfc2d62fb739e4',
};

/// Whether Settings offers the QA wipe: always in debug builds, and in release builds only to the
/// QA test accounts above.
bool qaWipeOffered(
  String? email, {
  bool debug = kDebugMode,
  Set<String> hashes = _qaWipeEmailHashes,
}) {
  if (debug) return true;
  final e = email?.trim().toLowerCase();
  if (e == null || e.isEmpty) return false;
  return hashes.contains(sha256.convert(utf8.encode(e)).toString());
}

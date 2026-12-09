/// Percent-decoding that never throws (ERROR-CLEANUP-PLAN 4.4).
///
/// `Uri.decodeComponent` and friends throw on a stray `%` ("Illegal percent encoding in URI"),
/// and links, shared text and file names people or bots write often have one ("100%", "%zz").
/// Uncaught, that was a fatal error on the web. These return [text] unchanged instead.
library;

/// [Uri.decodeComponent], or [text] as it is when it isn't valid percent-encoding.
String safeDecodeComponent(String text) {
  if (!text.contains('%')) return text;
  try {
    return Uri.decodeComponent(text);
  } on ArgumentError {
    return text;
  } on FormatException {
    return text;
  }
}

/// [Uri.decodeFull], or [text] as it is when it isn't valid percent-encoding.
String safeDecodeFull(String text) {
  if (!text.contains('%')) return text;
  try {
    return Uri.decodeFull(text);
  } on ArgumentError {
    return text;
  } on FormatException {
    return text;
  }
}

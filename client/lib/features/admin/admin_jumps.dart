import 'package:flutter_riverpod/flutter_riverpod.dart';

/// A one-shot search query handed to a section when the console search's "See all in <section>"
/// opens it, like `adminUsersJumpProvider` for Users. The section reads it once when it opens and
/// clears it.
class AdminSearchJump extends Notifier<String?> {
  @override
  String? build() => null;

  void set(String? query) => state = query;
}

/// Support's ticket search.
final adminTicketsJumpProvider = NotifierProvider<AdminSearchJump, String?>(AdminSearchJump.new);

/// Support's feedback search.
final adminFeedbackJumpProvider = NotifierProvider<AdminSearchJump, String?>(AdminSearchJump.new);

/// Waitlist's people search.
final adminWaitlistJumpProvider = NotifierProvider<AdminSearchJump, String?>(AdminSearchJump.new);

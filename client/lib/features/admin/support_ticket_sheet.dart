import 'package:casama_sdk/casama_sdk.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/providers.dart';
import '../../core/widgets.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_tokens.dart';
import '../../ui/app_card.dart';
import 'ui/admin_day_bars.dart' show adminMinutesLabel;
import 'ui/admin_ui.dart';

final _ticketDetailProvider = FutureProvider.autoDispose.family<SupportTicketDetail, String>(
  (r, reference) => r.watch(backendProvider).adminSupportTicket(reference),
);

/// One support ticket in Admin → Support (ADMIN-VISIBILITY-PLAN §4.6): the message, the owners'
/// replies, who sent it, and a box to reply by email or log a reply sent from the inbox. The list
/// refreshes when it closes.
class SupportTicketSheet extends ConsumerStatefulWidget {
  const SupportTicketSheet({
    super.key,
    required this.reference,
    required this.topicLabel,
    this.onOpenUser,
    this.onOpenWorkspace,
  });

  final String reference;
  final String Function(String topic) topicLabel;
  final void Function(String userId)? onOpenUser;
  final void Function(String orgId)? onOpenWorkspace;

  @override
  ConsumerState<SupportTicketSheet> createState() => _SupportTicketSheetState();
}

class _SupportTicketSheetState extends ConsumerState<SupportTicketSheet> {
  final _reply = TextEditingController();
  var _close = false;
  var _sending = false;

  @override
  void dispose() {
    _reply.dispose();
    super.dispose();
  }

  Future<void> _send({required bool email}) async {
    final body = _reply.text.trim();
    if (body.isEmpty || _sending) return;
    setState(() => _sending = true);
    final done = await runGuarded(
      context,
      () => ref.read(backendProvider).adminReplySupportTicket(widget.reference, body, sendEmail: email, close: _close),
    );
    if (!mounted) return;
    setState(() => _sending = false);
    if (done == null) return;
    _reply.clear();
    showSuccess(context, email ? 'Reply sent' : 'Reply logged');
    ref.invalidate(_ticketDetailProvider(widget.reference));
  }

  void _leave(VoidCallback then) {
    Navigator.of(context).pop();
    then();
  }

  @override
  Widget build(BuildContext context) {
    final value = ref.watch(_ticketDetailProvider(widget.reference));
    return AsyncView<SupportTicketDetail>(
      value: value,
      onRetry: () => ref.invalidate(_ticketDetailProvider(widget.reference)),
      loading: const Padding(padding: EdgeInsets.all(AppSpace.xl), child: SkeletonCard(height: 220)),
      data: _content,
    );
  }

  Widget _content(SupportTicketDetail t) {
    final muted = context.textTheme.bodySmall?.copyWith(color: context.colorScheme.onSurfaceVariant);
    final open = t.status == SupportTicketDetailStatusEnum.open;
    final firstReply = t.firstReplyAt?.difference(t.createdAt).inMinutes;
    final resolved = t.closedAt?.difference(t.createdAt).inMinutes;
    return SingleChildScrollView(
      key: const Key('ticketSheet'),
      padding: EdgeInsets.fromLTRB(
        AppSpace.xl,
        AppSpace.xs,
        AppSpace.xl,
        AppSpace.lg + MediaQuery.paddingOf(context).bottom,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        mainAxisSize: MainAxisSize.min,
        children: [
          SelectableText(
            t.subject,
            style: context.textTheme.titleLarge?.copyWith(
              fontWeight: FontWeight.w800,
              letterSpacing: -0.3,
              height: 1.2,
            ),
          ),
          const SizedBox(height: 6),
          Wrap(
            spacing: AppSpace.xs,
            runSpacing: 4,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              AdminStatusPill(open ? 'Open' : 'Closed', tone: open ? AdminTone.info : AdminTone.neutral),
              Text('${t.reference} · ${widget.topicLabel(t.topic)}', style: muted),
              TimeAgo(t.createdAt, style: muted),
            ],
          ),
          const SizedBox(height: AppSpace.md),
          AppCard(
            padding: const EdgeInsets.all(AppSpace.md),
            child: t.message == null
                ? Text('This message is only in the support inbox (sent before messages were kept here).', style: muted)
                : SelectableText(t.message!, key: const Key('ticketMessage')),
          ),
          for (final r in t.replies) ...[
            const SizedBox(height: AppSpace.sm),
            Padding(
              padding: const EdgeInsets.only(left: AppSpace.xl),
              child: AppCard(
                key: Key('ticketReply-${r.id}'),
                padding: const EdgeInsets.all(AppSpace.md),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SelectableText(r.body),
                    const SizedBox(height: 6),
                    Text(
                      [r.emailed ? 'Emailed' : 'Logged (sent from the inbox)', ?r.authorEmail].join(' · '),
                      style: muted,
                    ),
                    TimeAgo(r.createdAt, style: muted),
                  ],
                ),
              ),
            ),
          ],
          const SizedBox(height: AppSpace.md),
          AppCard(
            padding: const EdgeInsets.symmetric(horizontal: AppSpace.md, vertical: AppSpace.xs),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                AdminKeyValue(
                  label: 'From',
                  value: t.userId != null && widget.onOpenUser != null
                      ? TextButton(
                          key: const Key('ticketOpenUser'),
                          onPressed: () => _leave(() => widget.onOpenUser!(t.userId!)),
                          child: Text(t.userEmail ?? t.userId!, overflow: TextOverflow.ellipsis),
                        )
                      : Text(t.userEmail ?? 'No email'),
                ),
                if (t.orgId != null)
                  AdminKeyValue(
                    label: 'Workspace',
                    value: widget.onOpenWorkspace != null
                        ? TextButton(
                            key: const Key('ticketOpenWorkspace'),
                            onPressed: () => _leave(() => widget.onOpenWorkspace!(t.orgId!)),
                            child: Text(t.orgName ?? t.orgId!, overflow: TextOverflow.ellipsis),
                          )
                        : Text(t.orgName ?? t.orgId!),
                  ),
                AdminKeyValue(
                  label: 'First reply',
                  value: Text(firstReply == null ? 'Not yet' : 'after ${adminMinutesLabel(firstReply)}'),
                ),
                if (resolved != null && !open)
                  AdminKeyValue(label: 'Closed', value: Text('after ${adminMinutesLabel(resolved)}')),
              ],
            ),
          ),
          const SizedBox(height: AppSpace.md),
          TextField(
            key: const Key('ticketReplyField'),
            controller: _reply,
            minLines: 3,
            maxLines: 10,
            maxLength: 20000,
            onChanged: (_) => setState(() {}),
            decoration: InputDecoration(
              hintText: t.userEmail == null ? 'Note a reply you sent another way' : 'Reply to ${t.userEmail}',
              border: const OutlineInputBorder(),
            ),
          ),
          CheckboxListTile(
            key: const Key('ticketReplyClose'),
            contentPadding: EdgeInsets.zero,
            controlAffinity: ListTileControlAffinity.leading,
            value: _close,
            onChanged: (v) => setState(() => _close = v ?? false),
            title: const Text('Close the ticket after this reply'),
          ),
          Wrap(
            spacing: AppSpace.xs,
            runSpacing: AppSpace.xs,
            alignment: WrapAlignment.end,
            children: [
              OutlinedButton.icon(
                key: const Key('ticketReplyLog'),
                onPressed: _sending || _reply.text.trim().isEmpty ? null : () => _send(email: false),
                icon: const Icon(LucideIcons.notebookPen, size: 16),
                label: const Text('Log a reply sent from the inbox'),
              ),
              FilledButton.icon(
                key: const Key('ticketReplySend'),
                onPressed: _sending || _reply.text.trim().isEmpty || t.userEmail == null
                    ? null
                    : () => _send(email: true),
                icon: const Icon(LucideIcons.send, size: 16),
                label: const Text('Send reply by email'),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

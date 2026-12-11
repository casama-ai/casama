import 'package:material_ui/material_ui.dart';

import '../../../theme/app_tokens.dart';

/// "Showing 100 of 412" for a section header, or null when everything is loaded or the server
/// sent no total (an older server).
String? adminShowingSummary(int loaded, int? total) =>
    total != null && total > loaded ? 'Showing $loaded of $total' : null;

/// The "Load more" button under a capped admin list.
class AdminMoreButton extends StatelessWidget {
  const AdminMoreButton({super.key, required this.onPressed, this.label = 'Load more'});

  final VoidCallback onPressed;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: AppSpace.md),
      child: Center(
        child: OutlinedButton(onPressed: onPressed, child: Text(label)),
      ),
    );
  }
}

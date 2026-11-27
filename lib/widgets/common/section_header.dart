import 'package:flutter/material.dart';

/// Section title with an optional trailing action ("See all"). The action
/// moves below the title when both don't fit on one line (large text),
/// instead of squeezing the title into broken words.
class SectionHeader extends StatelessWidget {
  const SectionHeader({
    super.key,
    required this.title,
    this.actionLabel,
    this.onAction,
  });

  final String title;
  final String? actionLabel;
  final VoidCallback? onAction;

  @override
  Widget build(BuildContext context) {
    final heading = Semantics(
      header: true,
      child: Text(title, style: Theme.of(context).textTheme.titleLarge),
    );
    final hasAction = actionLabel != null && onAction != null;
    return Padding(
      padding: const EdgeInsets.only(top: 28, bottom: 12),
      child: !hasAction
          ? Align(alignment: AlignmentDirectional.centerStart, child: heading)
          : Wrap(
              alignment: WrapAlignment.spaceBetween,
              crossAxisAlignment: WrapCrossAlignment.center,
              runSpacing: 4,
              children: [
                heading,
                TextButton(onPressed: onAction, child: Text(actionLabel!)),
              ],
            ),
    );
  }
}

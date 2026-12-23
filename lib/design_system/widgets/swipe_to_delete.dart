import 'dart:async';

import 'package:flutter/semantics.dart';
import 'package:flutter_slidable/flutter_slidable.dart';
import 'package:material_ui/material_ui.dart';

/// A row that swipes left to show a red Delete button, like in iOS's own
/// apps. Swiping all the way across does the same as the button. VoiceOver,
/// which can't swipe a row, offers [deleteLabel] in the row's actions.
///
/// Both ask [confirmDelete] first, and [onDelete] should then take the row
/// off the list. Give each row a key, and put the list in a
/// [SwipeToDeleteGroup].
class SwipeToDelete extends StatelessWidget {
  const new({
    required Key super.key,
    required this.deleteLabel,
    required this.confirmDelete,
    required this.onDelete,
    required this.child,
  });

  /// The button's label, such as "Delete".
  final String deleteLabel;

  /// Asks if Mom is sure, such as with `showConfirmDialog`. Returns false to
  /// keep the row.
  final Future<bool> Function() confirmDelete;
  final VoidCallback onDelete;
  final Widget child;

  /// The button's width at text scale 1.0: the label, which grows with the
  /// text size, and the space around it, which doesn't.
  static const double _labelWidth = 48;
  static const double _labelSpace = 24;

  Future<void> _delete() async {
    if (await confirmDelete()) onDelete();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return LayoutBuilder(
      builder: (context, constraints) {
        final buttonWidth =
            MediaQuery.textScalerOf(context).scale(_labelWidth) + _labelSpace;
        return Slidable(
          key: key,
          groupTag: SwipeToDeleteGroup,
          endActionPane: ActionPane(
            motion: const BehindMotion(),
            extentRatio: buttonWidth / constraints.maxWidth,
            dismissible: DismissiblePane(
              confirmDismiss: confirmDelete,
              onDismissed: onDelete,
              closeOnCancel: true,
              // The list closes the gap itself.
              resizeDuration: Duration.zero,
            ),
            children: [
              CustomSlidableAction(
                onPressed: (_) => unawaited(_delete()),
                backgroundColor: theme.colorScheme.error,
                foregroundColor: theme.colorScheme.onError,
                child: Text(
                  deleteLabel,
                  style: theme.textTheme.labelLarge?.copyWith(
                    color: theme.colorScheme.onError,
                  ),
                ),
              ),
            ],
          ),
          child: Semantics(
            customSemanticsActions: {
              CustomSemanticsAction(label: deleteLabel): () =>
                  unawaited(_delete()),
            },
            child: child,
          ),
        );
      },
    );
  }
}

/// Goes around a list of [SwipeToDelete] rows, so only one shows its Delete
/// button at a time and a tap elsewhere in the list hides it again.
class SwipeToDeleteGroup extends StatelessWidget {
  const new({required this.child, super.key});

  final Widget child;

  @override
  Widget build(BuildContext context) => SlidableAutoCloseBehavior(child: child);
}

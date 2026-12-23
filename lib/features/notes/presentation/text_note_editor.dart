import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:moms_list/design_system/design_system.dart';
import 'package:moms_list/features/grocery/grocery.dart';
import 'package:moms_list/l10n/l10n.dart';

/// Where Mom writes a text [note]. There is no Save button: it saves a
/// moment after she stops typing, and straight away when she leaves the
/// page or the app.
class TextNoteEditor extends ConsumerStatefulWidget {
  const new({required this.note, super.key});

  final Store note;

  /// How long after the last change the note is saved, so that typing
  /// doesn't save every letter.
  static const saveDelay = Duration(milliseconds: 500);

  @override
  ConsumerState<TextNoteEditor> createState() => _TextNoteEditorState();
}

class _TextNoteEditorState extends ConsumerState<TextNoteEditor> {
  late final _controller = TextEditingController(text: widget.note.text);
  late final AppLifecycleListener _lifecycle;

  /// Runs while there are changes that aren't saved yet.
  Timer? _saveTimer;

  @override
  void initState() {
    super.initState();
    _lifecycle = AppLifecycleListener(onInactive: _saveNow);
  }

  /// Shows changes made on another device, unless Mom is typing here.
  @override
  void didUpdateWidget(TextNoteEditor oldWidget) {
    super.didUpdateWidget(oldWidget);
    final text = widget.note.text;
    if (text != oldWidget.note.text &&
        text != _controller.text &&
        _saveTimer == null) {
      _controller.text = text;
    }
  }

  // Not in dispose, where providers can no longer be read.
  @override
  void deactivate() {
    _saveNow();
    super.deactivate();
  }

  @override
  void dispose() {
    _lifecycle.dispose();
    _controller.dispose();
    super.dispose();
  }

  void _saveSoon() {
    _saveTimer?.cancel();
    _saveTimer = Timer(TextNoteEditor.saveDelay, _saveNow);
  }

  void _saveNow() {
    final timer = _saveTimer;
    if (timer == null) return;
    timer.cancel();
    _saveTimer = null;
    ref
        .read(groceryControllerProvider.notifier)
        .updateText(widget.note.id, _controller.text);
  }

  @override
  Widget build(BuildContext context) {
    return NoteEditor(
      controller: _controller,
      hintText: context.l10n.textNoteHint,
      onChanged: (_) => _saveSoon(),
    );
  }
}

// ignore_for_file: use_key_in_widget_constructors

import 'package:flutter/material.dart';

import 'common_controls.dart';

enum _TopBarMenuAction {
  newDocument,
  autosave,
  templates,
  duplicate,
  copy,
  share,
  history,
  import,
  export,
  toolbarLayout,
  focus,
}

class TopBar extends StatelessWidget {
  const TopBar({
    super.key,
    required this.titleController,
    required this.focusMode,
    required this.saved,
    required this.autosaveEnabled,
    required this.autosaveLabel,
    required this.onNew,
    required this.onSave,
    required this.onAutosave,
    required this.onToolbarLayout,
    required this.onImport,
    required this.onTemplates,
    required this.onDuplicate,
    required this.onCopy,
    required this.onShare,
    required this.onHistory,
    required this.onExport,
    required this.onToggleFocus,
  });

  final TextEditingController titleController;
  final bool focusMode;
  final bool saved;
  final bool autosaveEnabled;

  /// Short description of the active autosave cadence (e.g. "every 2 min"),
  /// shown as a tooltip on the autosave action.
  final String autosaveLabel;
  final VoidCallback onNew;
  final VoidCallback onSave;
  final VoidCallback onAutosave;
  final VoidCallback onToolbarLayout;
  final VoidCallback onImport;
  final VoidCallback onTemplates;
  final VoidCallback onDuplicate;
  final VoidCallback onCopy;
  final VoidCallback onShare;
  final VoidCallback onHistory;
  final VoidCallback onExport;
  final VoidCallback onToggleFocus;

  void _handleMenuAction(_TopBarMenuAction action) {
    switch (action) {
      case _TopBarMenuAction.newDocument:
        onNew();
      case _TopBarMenuAction.autosave:
        onAutosave();
      case _TopBarMenuAction.templates:
        onTemplates();
      case _TopBarMenuAction.duplicate:
        onDuplicate();
      case _TopBarMenuAction.copy:
        onCopy();
      case _TopBarMenuAction.share:
        onShare();
      case _TopBarMenuAction.history:
        onHistory();
      case _TopBarMenuAction.import:
        onImport();
      case _TopBarMenuAction.export:
        onExport();
      case _TopBarMenuAction.toolbarLayout:
        onToolbarLayout();
      case _TopBarMenuAction.focus:
        onToggleFocus();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 64,
      padding: const EdgeInsets.symmetric(horizontal: 16),
      decoration: const BoxDecoration(
        color: Colors.white,
        border: Border(bottom: BorderSide(color: Color(0xffe5e7eb))),
      ),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final compact = constraints.maxWidth < 600;
          final wide = constraints.maxWidth >= 1180;
          return Row(
            children: [
              Container(
                width: compact ? 34 : 38,
                height: compact ? 34 : 38,
                decoration: BoxDecoration(
                  color: const Color(0xff2563eb),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: const Icon(Icons.article_outlined, color: Colors.white),
              ),
              SizedBox(width: compact ? 8 : 12),
              Expanded(
                child: TextField(
                  controller: titleController,
                  maxLines: 1,
                  style: TextStyle(
                    fontSize: compact ? 16 : 18,
                    fontWeight: FontWeight.w700,
                  ),
                  decoration: const InputDecoration(
                    border: InputBorder.none,
                    isDense: true,
                    contentPadding: EdgeInsets.symmetric(vertical: 8),
                  ),
                ),
              ),
              if (wide) ...[
                const SizedBox(width: 8),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 5,
                  ),
                  decoration: BoxDecoration(
                    color: saved
                        ? const Color(0xffecfdf5)
                        : const Color(0xfffffbeb),
                    borderRadius: BorderRadius.circular(999),
                    border: Border.all(
                      color: saved
                          ? const Color(0xffbbf7d0)
                          : const Color(0xfffde68a),
                    ),
                  ),
                  child: Text(
                    saved ? 'Saved' : 'Unsaved',
                    style: TextStyle(
                      color: saved
                          ? const Color(0xff047857)
                          : const Color(0xff92400e),
                      fontWeight: FontWeight.w700,
                      fontSize: 12,
                    ),
                  ),
                ),
              ],
              const SizedBox(width: 12),
              if (wide) ...[
                IconAction(
                  icon: Icons.note_add_outlined,
                  label: 'New',
                  onTap: onNew,
                ),
                IconAction(
                  icon: autosaveEnabled
                      ? Icons.timer_outlined
                      : Icons.timer_off_outlined,
                  label: autosaveEnabled
                      ? 'Autosave ($autosaveLabel)'
                      : 'Autosave off',
                  onTap: onAutosave,
                ),
                IconAction(
                  icon: Icons.group_add_outlined,
                  label: 'Share',
                  onTap: onShare,
                ),
                IconAction(
                  icon: Icons.history_outlined,
                  label: 'Versions',
                  onTap: onHistory,
                ),
              ],
              if (compact)
                IconAction(
                  icon: Icons.save_outlined,
                  label: 'Save',
                  onTap: onSave,
                )
              else ...[
                TopBarCommand(
                  icon: Icons.save_outlined,
                  label: 'Save',
                  onTap: onSave,
                  filled: !saved,
                ),
                const SizedBox(width: 8),
                if (wide) ...[
                  TopBarCommand(
                    icon: Icons.upload_file_outlined,
                    label: 'Import',
                    onTap: onImport,
                  ),
                  const SizedBox(width: 8),
                ],
                TopBarCommand(
                  icon: Icons.ios_share_outlined,
                  label: 'Export',
                  onTap: onExport,
                  filled: true,
                ),
                const SizedBox(width: 4),
              ],
              PopupMenuButton<_TopBarMenuAction>(
                tooltip: 'More actions',
                onSelected: _handleMenuAction,
                icon: const Icon(Icons.more_vert),
                itemBuilder: (context) => [
                  if (!wide) ...[
                    _menuItem(
                      _TopBarMenuAction.newDocument,
                      Icons.note_add_outlined,
                      'New document',
                    ),
                    _menuItem(
                      _TopBarMenuAction.import,
                      Icons.upload_file_outlined,
                      'Import',
                    ),
                    if (compact)
                      _menuItem(
                        _TopBarMenuAction.export,
                        Icons.ios_share_outlined,
                        'Export',
                      ),
                    _menuItem(
                      _TopBarMenuAction.share,
                      Icons.group_add_outlined,
                      'Share',
                    ),
                    _menuItem(
                      _TopBarMenuAction.history,
                      Icons.history_outlined,
                      'Version history',
                    ),
                  ],
                  _menuItem(
                    _TopBarMenuAction.autosave,
                    autosaveEnabled
                        ? Icons.timer_outlined
                        : Icons.timer_off_outlined,
                    autosaveEnabled
                        ? 'Autosave: $autosaveLabel'
                        : 'Autosave off',
                  ),
                  _menuItem(
                    _TopBarMenuAction.templates,
                    Icons.dashboard_customize_outlined,
                    'Templates',
                  ),
                  _menuItem(
                    _TopBarMenuAction.duplicate,
                    Icons.file_copy_outlined,
                    'Duplicate document',
                  ),
                  _menuItem(
                    _TopBarMenuAction.copy,
                    Icons.content_copy_outlined,
                    'Copy text',
                  ),
                  _menuItem(
                    _TopBarMenuAction.toolbarLayout,
                    Icons.view_compact_outlined,
                    'Toolbar layout',
                  ),
                  _menuItem(
                    _TopBarMenuAction.focus,
                    focusMode
                        ? Icons.fullscreen_exit_outlined
                        : Icons.fullscreen_outlined,
                    focusMode ? 'Exit focus mode' : 'Focus mode',
                  ),
                ],
              ),
            ],
          );
        },
      ),
    );
  }

  PopupMenuItem<_TopBarMenuAction> _menuItem(
    _TopBarMenuAction value,
    IconData icon,
    String label,
  ) {
    return PopupMenuItem<_TopBarMenuAction>(
      value: value,
      child: Row(
        children: [
          Icon(icon, size: 19),
          const SizedBox(width: 12),
          Text(label),
        ],
      ),
    );
  }
}

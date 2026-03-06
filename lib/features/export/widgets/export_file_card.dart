import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:life_log/core/services/export_service.dart';
import 'package:life_log/core/theme/theme_extension.dart';

class ExportFileCard extends StatelessWidget {
  final ExportedFile file;
  final VoidCallback onShare;
  final VoidCallback onDelete;

  const ExportFileCard({
    super.key,
    required this.file,
    required this.onShare,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Container(
        width: 40,
        height: 40,
        decoration: BoxDecoration(
          color: context.colorScheme.onSurfaceVariant.withValues(alpha: 0.1),
          borderRadius: .circular(10),
        ),
        child: Icon(
          CupertinoIcons.doc_text_fill,
          color: context.colorScheme.onSurfaceVariant,
          size: 20,
        ),
      ),
      title: Text(
        file.name,
        style: context.textTheme.bodyMedium?.copyWith(fontWeight: .w500),
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
      ),
      subtitle: Text(
        '${DateFormat.yMMMd().add_Hm().format(file.createdAt)}  •  ${file.formattedSize}',
        style: context.textTheme.labelSmall,
      ),
      trailing: Row(
        mainAxisSize: .min,
        children: [
          IconButton(
            icon: Icon(
              CupertinoIcons.share,
              size: 20,
              color: context.colorScheme.primary,
            ),
            onPressed: onShare,
            tooltip: 'export.share'.tr(),
          ),
          IconButton(
            icon: Icon(
              CupertinoIcons.delete,
              size: 20,
              color: context.colorScheme.error,
            ),
            onPressed: onDelete,
            tooltip: 'export.delete'.tr(),
          ),
        ],
      ),
    );
  }
}

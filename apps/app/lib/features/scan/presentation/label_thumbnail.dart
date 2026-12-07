import 'dart:io';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

import '../../../core/l10n/app_localizations.dart';
import '../../../core/theme/sn_colors.dart';
import '../../../core/theme/tokens.g.dart';

/// The label photo the draft was read from, small, so the values can be
/// checked against it. A tap opens it full size.
class LabelThumbnail extends StatelessWidget {
  const LabelThumbnail({super.key, required this.photo});

  final XFile photo;

  static const imageKey = Key('label-thumbnail');

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final c = SnColors.of(context);
    final theme = Theme.of(context);
    Widget image(BoxFit fit, {int? cacheWidth}) => Image.file(
      File(photo.path),
      fit: fit,
      cacheWidth: cacheWidth,
      errorBuilder: (_, _, _) =>
          Icon(Icons.image_not_supported_outlined, color: c.textSecondary),
    );
    return Padding(
      padding: const EdgeInsets.only(bottom: SnTokens.space2),
      child: Semantics(
        button: true,
        label: l10n.confirmLabelPhoto,
        excludeSemantics: true,
        child: InkWell(
          borderRadius: BorderRadius.circular(SnTokens.radiusMd),
          onTap: () => showDialog<void>(
            context: context,
            builder: (_) =>
                Dialog(child: InteractiveViewer(child: image(BoxFit.contain))),
          ),
          child: ConstrainedBox(
            constraints: const BoxConstraints(minHeight: 72),
            child: Row(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(SnTokens.radiusMd),
                  child: SizedBox(
                    key: imageKey,
                    width: 72,
                    height: 72,
                    child: image(BoxFit.cover, cacheWidth: 216),
                  ),
                ),
                const SizedBox(width: SnTokens.space3),
                Expanded(
                  child: Text(
                    l10n.confirmLabelPhoto,
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: c.textSecondary,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

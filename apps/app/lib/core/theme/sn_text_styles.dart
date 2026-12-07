import 'package:flutter/material.dart';

import 'tokens.g.dart';

/// Named text styles the Material text theme has no slot for. Widgets read
/// them with `SnTextStyles.of(context)` instead of overriding a font size
/// inline.
@immutable
class SnTextStyles extends ThemeExtension<SnTextStyles> {
  const SnTextStyles({required this.verdictHeadline});

  /// Built from the app's text theme (font family, colour).
  factory SnTextStyles.from(TextTheme textTheme) => SnTextStyles(
    verdictHeadline: (textTheme.titleLarge ?? const TextStyle()).copyWith(
      fontSize: SnTokens.fontSizeLg,
      fontWeight: FontWeight.w700,
      height: 1.3,
    ),
  );

  /// The member's name at the top of a verdict card.
  final TextStyle verdictHeadline;

  static SnTextStyles of(BuildContext context) =>
      Theme.of(context).extension<SnTextStyles>() ??
      SnTextStyles.from(Theme.of(context).textTheme);

  @override
  SnTextStyles copyWith({TextStyle? verdictHeadline}) =>
      SnTextStyles(verdictHeadline: verdictHeadline ?? this.verdictHeadline);

  @override
  SnTextStyles lerp(SnTextStyles? other, double t) => other == null
      ? this
      : SnTextStyles(
          verdictHeadline: TextStyle.lerp(
            verdictHeadline,
            other.verdictHeadline,
            t,
          )!,
        );
}

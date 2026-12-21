import 'package:flutter_utils/flutter_utils.dart';

class TextSizes {
  static var instance = const TextSizes(
    overline: TextStyle(fontSize: 8),
    caption: TextStyle(fontSize: 10),
    label: TextStyle(fontSize: 12),
    body: TextStyle(fontSize: 14),
    subtitle: TextStyle(fontSize: 16),
    title: TextStyle(fontSize: 18),
    header: TextStyle(fontSize: 20),
    headline: TextStyle(fontSize: 24),
    display: TextStyle(fontSize: 28),
    head: TextStyle(fontSize: 32),
  );

  static void init(TextSizes? textSizes) {
    if (textSizes == null) return;
    if (instance.fontFamily == textSizes.fontFamily &&
        instance.localFontFamily == textSizes.localFontFamily &&
        _sameFallback(
          instance.fontFamilyFallback,
          textSizes.fontFamilyFallback,
        ) &&
        textSizes.body.fontFamily == textSizes.fontFamily &&
        _sameFallback(
          textSizes.body.fontFamilyFallback,
          textSizes.fontFamilyFallback,
        )) {
      return;
    }
    if (textSizes.body.fontFamily == textSizes.fontFamily &&
        _sameFallback(
          textSizes.body.fontFamilyFallback,
          textSizes.fontFamilyFallback,
        )) {
      instance = textSizes;
      return;
    }
    instance = textSizes.withFonts(
      fontFamily: textSizes.fontFamily,
      localFontFamily: textSizes.localFontFamily,
      fontFamilyFallback: textSizes.fontFamilyFallback,
    );
  }

  static bool _sameFallback(List<String>? a, List<String>? b) {
    if (identical(a, b)) return true;
    if (a == null || b == null || a.length != b.length) return false;
    for (var i = 0; i < a.length; i++) {
      if (a[i] != b[i]) return false;
    }
    return true;
  }

  final String? fontFamily;
  final String? localFontFamily;
  final List<String>? fontFamilyFallback;

  final TextStyle overline;
  final TextStyle caption;
  final TextStyle label;
  final TextStyle body;
  final TextStyle subtitle;
  final TextStyle title;
  final TextStyle header;
  final TextStyle headline;
  final TextStyle display;
  final TextStyle head;

  const TextSizes({
    this.fontFamily,
    this.localFontFamily,
    this.fontFamilyFallback,
    required this.overline,
    required this.caption,
    required this.label,
    required this.body,
    required this.subtitle,
    required this.title,
    required this.header,
    required this.headline,
    required this.display,
    required this.head,
  });

  TextSizes withFontFamily(String? fontFamily) {
    return withFonts(fontFamily: fontFamily);
  }

  /// Copies every size with [fontFamily] and [fontFamilyFallback].
  ///
  /// [localFontFamily] is kept on [TextSizes] and is also included in the
  /// fallback list by [AppThemeData], so `context.colors.text.body` can draw
  /// English with [fontFamily] and Pashto or Dari with the local family.
  TextSizes withFonts({
    String? fontFamily,
    String? localFontFamily,
    List<String>? fontFamilyFallback,
  }) {
    final family = fontFamily ?? this.fontFamily;
    final local = localFontFamily ?? this.localFontFamily;
    final fallback = fontFamilyFallback ?? this.fontFamilyFallback;
    TextStyle apply(TextStyle style) {
      return style.copyWith(
        fontFamily: family,
        fontFamilyFallback: fallback,
      );
    }

    return TextSizes(
      fontFamily: family,
      localFontFamily: local,
      fontFamilyFallback: fallback,
      overline: apply(overline),
      caption: apply(caption),
      label: apply(label),
      body: apply(body),
      subtitle: apply(subtitle),
      title: apply(title),
      header: apply(header),
      headline: apply(headline),
      display: apply(display),
      head: apply(head),
    );
  }

  TextTheme textTheme(Color color) {
    return TextTheme(
      displayLarge: TextSizes.instance.display,
      displayMedium: TextSizes.instance.display,
      displaySmall: TextSizes.instance.display,
      headlineMedium: TextSizes.instance.headline,
      headlineSmall: TextSizes.instance.headline,
      titleLarge: TextSizes.instance.title,
      titleMedium: TextSizes.instance.title,
      titleSmall: TextSizes.instance.title,
      bodyLarge: TextSizes.instance.body,
      bodyMedium: TextSizes.instance.body,
      bodySmall: TextSizes.instance.body,
      labelSmall: TextSizes.instance.label,
    ).apply(
      decorationColor: color,
      bodyColor: color,
      displayColor: color,
    );
  }
}

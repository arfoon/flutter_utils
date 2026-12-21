import 'package:flutter_utils/flutter_utils.dart';

extension ColorUtilsStyleExt on Color {
  TextStyle? get overline => TextSizes.instance.overline
      .copyWith(fontWeight: FontWeight.w400, color: this);
  TextStyle? get caption => TextSizes.instance.caption
      .copyWith(fontWeight: FontWeight.w400, color: this);
  TextStyle? get label =>
      TextSizes.instance.label.copyWith(fontWeight: FontWeight.w400, color: this);
  TextStyle? get body =>
      TextSizes.instance.body.copyWith(fontWeight: FontWeight.w400, color: this);
  TextStyle? get subtitle => TextSizes.instance.subtitle
      .copyWith(fontWeight: FontWeight.w400, color: this);
  TextStyle? get title =>
      TextSizes.instance.title.copyWith(fontWeight: FontWeight.w400, color: this);
  TextStyle? get header => TextSizes.instance.header
      .copyWith(fontWeight: FontWeight.w400, color: this);
  TextStyle? get headline => TextSizes.instance.headline
      .copyWith(fontWeight: FontWeight.w400, color: this);
  TextStyle? get display => TextSizes.instance.display
      .copyWith(fontWeight: FontWeight.w400, color: this);
  TextStyle? get head =>
      TextSizes.instance.head.copyWith(fontWeight: FontWeight.w400, color: this);

  List<TextStyle> get styles => [
        overline,
        caption,
        label,
        body,
        subtitle,
        title,
        header,
        headline,
        display,
        head,
      ].nonNulls.toList();
}

import 'package:flutter/material.dart';

import '../constants.dart';

class AppCard extends StatelessWidget {
  const AppCard({
    Key? key,
    this.width,
    this.height,
    this.margin,
    this.padding,
    this.child,
    this.borderRadius,
    this.gradient,
    this.color,
    this.boxShadow,
    this.alignment,
    this.onTap,
    this.border,
    this.shadowColor,
    this.shadowBlur,
    this.minHeight,
    this.minWidth,
    this.heroTag,
    this.duration,
    this.onPressed,
    this.splashColor,
    this.onLongPress,
    this.maxHeight,
    this.maxWidth,
    this.bindings,
    this.onDoubleTap,
  }) : super(key: key);

  final double? width;
  final double? height;
  final EdgeInsets? padding, margin;
  final BorderRadius? borderRadius;
  final Gradient? gradient;
  final BoxShadow? boxShadow;
  final Color? color, splashColor;
  final Color? shadowColor;
  final double? shadowBlur;
  final AlignmentGeometry? alignment;
  final Widget? child;
  final Function? onTap;
  final BoxBorder? border;
  final double? minHeight;
  final double? minWidth;
  final double? maxHeight;
  final double? maxWidth;
  final String? heroTag;
  final Duration? duration;
  final Function? onPressed;
  final VoidCallback? onLongPress, onDoubleTap;
  final Map<SingleActivator, VoidCallback>? bindings;

  @override
  Widget build(BuildContext context) {
    final hasDecoration = color != null ||
        borderRadius != null ||
        gradient != null ||
        border != null ||
        shadowColor != null ||
        boxShadow != null;
    final decoration = hasDecoration
        ? BoxDecoration(
            color: color,
            borderRadius: borderRadius,
            boxShadow: (shadowColor != null || boxShadow != null)
                ? [
                    if (shadowColor != null)
                      BoxShadow(
                        color: shadowColor!,
                        blurRadius: shadowBlur ?? 6,
                      ),
                    if (boxShadow != null) boxShadow!,
                  ]
                : null,
            gradient: gradient,
            border: border,
          )
        : null;
    final hasConstraints = minHeight != null ||
        minWidth != null ||
        maxHeight != null ||
        maxWidth != null;
    final constraints = hasConstraints
        ? BoxConstraints(
            minHeight: minHeight ?? 0,
            minWidth: minWidth ?? 0,
            maxHeight: maxHeight ?? double.infinity,
            maxWidth: maxWidth ?? double.infinity,
          )
        : null;

    Widget card;
    if (duration != null) {
      card = AnimatedContainer(
        duration: duration!,
        width: width,
        height: height,
        padding: padding,
        alignment: alignment,
        constraints: constraints,
        decoration: onPressed != null ? null : decoration,
        child: child,
      );
    } else if (width != null ||
        height != null ||
        padding != null ||
        alignment != null ||
        constraints != null ||
        (onPressed == null && decoration != null)) {
      card = Container(
        width: width,
        height: height,
        padding: padding,
        alignment: alignment,
        constraints: constraints,
        decoration: onPressed != null ? null : decoration,
        child: child,
      );
    } else {
      card = child ?? const SizedBox.shrink();
    }

    if (heroTag != null) {
      card = Hero(tag: heroTag!, child: card);
    }

    if (bindings != null) {
      card = CallbackShortcuts(bindings: bindings!, child: card);
    }

    if (onPressed != null) {
      final primaryColor = Theme.of(context).primaryColor;
      final splash = splashColor ?? primaryColor.withOpacity(.05);
      final ink = Material(
        color: Colors.transparent,
        child: InkWell(
          mouseCursor: SystemMouseCursors.click,
          focusColor: primaryColor.withOpacity(.1),
          onTap: () {
            onPressed?.call();
          },
          borderRadius: borderRadius,
          highlightColor: splash,
          splashColor: splash,
          hoverColor: splash,
          overlayColor: WidgetStateProperty.all(splash),
          child: card,
        ),
      );
      card = decoration != null
          ? DecoratedBox(decoration: decoration, child: ink)
          : ink;
    }

    if (onTap != null || onLongPress != null || onDoubleTap != null) {
      card = GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onTap == null ? null : () => onTap!(),
        onLongPress: onLongPress,
        onDoubleTap: onDoubleTap,
        child: card,
      );
    }

    if (onTap != null || onPressed != null || onLongPress != null) {
      card = MouseRegion(
        cursor: SystemMouseCursors.click,
        child: card,
      );
    }

    if (margin != null && margin != EdgeInsets.zero) {
      card = Padding(padding: margin!, child: card);
    }

    return card;
  }
}

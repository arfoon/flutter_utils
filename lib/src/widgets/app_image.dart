import 'dart:io';

import 'package:flutter_utils/src/utils.dart';

class AppImage extends StatelessWidget {
  const AppImage({
    Key? key,
    this.url,
    this.width,
    this.height,
    this.fit = BoxFit.cover,
    this.borderRadius,
    this.path,
    this.cacheKey,
    this.emptyMargin,
    this.emptyIcon,
    this.border,
    this.bytes,
    this.emptyWidget,
    this.margin,
    this.onTap,
    this.heroTag,
    this.asset,
    this.onLongPress,
    this.memCacheWidth,
    this.memCacheHeight,
    this.placeholder,
  }) : super(key: key);
  final String? url;
  final String? asset;
  final double? width, height;
  final BoxFit fit;
  final BorderRadius? borderRadius;
  final String? path;
  final String? cacheKey;
  final double? emptyMargin;
  final SvgData? emptyIcon;
  final BoxBorder? border;
  final Uint8List? bytes;
  final Widget? emptyWidget;
  final EdgeInsets? margin;
  final Function? onTap;
  final VoidCallback? onLongPress;
  final String? heroTag;

  /// Decoded size in physical pixels. Set it for small images such as avatars,
  /// so a large photo is not kept in memory at full size.
  final int? memCacheWidth, memCacheHeight;

  /// Shown while [url] loads, instead of a spinner.
  final Widget? placeholder;

  @override
  Widget build(BuildContext context) {
    var cacheW = memCacheWidth;
    var cacheH = memCacheHeight;
    if (cacheW == null && cacheH == null) {
      final w = width;
      final h = height;
      if (w != null && w.isFinite && w > 0) {
        cacheW = (w * MediaQuery.devicePixelRatioOf(context)).round();
      } else if (h != null && h.isFinite && h > 0) {
        cacheH = (h * MediaQuery.devicePixelRatioOf(context)).round();
      }
    }

    Widget child;

    if (bytes != null) {
      child = Image.memory(
        bytes!,
        fit: fit,
        width: width,
        height: height,
        cacheWidth: cacheW,
        cacheHeight: cacheH,
      );
    } else if (path != null) {
      child = Image.file(
        File(path!),
        fit: fit,
        cacheWidth: cacheW,
        cacheHeight: cacheH,
        errorBuilder: (context, obj, stock) =>
            emptyWidget ?? _buildEmpty(context),
      );
    } else if (asset != null) {
      child = Image.asset(
        asset!.assetPath(context),
        fit: fit,
        cacheWidth: cacheW,
        cacheHeight: cacheH,
        errorBuilder: (context, obj, stock) =>
            emptyWidget ?? _buildEmpty(context),
      );
    } else if (url != null) {
      child = CachedNetworkImage(
        httpHeaders: AppData.of(context).imageHttpHeaders(),
        cacheKey: cacheKey,
        fit: fit,
        imageUrl: url ?? 'https://hello.com',
        memCacheWidth: cacheW,
        memCacheHeight: cacheH,
        placeholder: (context, url) =>
            placeholder ?? emptyWidget ?? _buildLoading(),
        errorWidget: (context, url, stack) =>
            emptyWidget ?? _buildEmpty(context),
      );
    } else {
      child = _buildEmpty(context);
    }

    final radius = borderRadius;
    final clipped = (radius != null && radius != BorderRadius.zero)
        ? ClipRRect(borderRadius: radius, child: child)
        : child;

    child = AppCard(
      onTap: onTap,
      onLongPress: onLongPress,
      width: width,
      height: height,
      border: border,
      borderRadius: radius,
      margin: margin,
      child: clipped,
    );

    if (heroTag != null) {
      child = Hero(
        tag: heroTag!,
        child: child,
      );
    }

    return child;
  }

  _buildLoading() {
    return SizedBox(
      width: width ?? height,
      height: height ?? width,
      child: const Center(
        child: LoadingWidget(),
      ),
    );
  }

  _buildEmpty(BuildContext context) {
    final size = (width ?? height) ?? 24;

    return AppCard(
      width: width ?? height,
      height: height ?? width,
      border: emptyWidget != null
          ? null
          : context.theme.border(
              color: context.theme.disabledColor.withOpacity(.5),
            ),
      borderRadius: borderRadius,
      child: emptyWidget ??
          Center(
            child: SvgIcon(
              emptyIcon ?? AppData.of(context).defaultImage,
              margin: Spaces.only(all: emptyMargin ?? (size / 4.2)),
              color: context.theme.disabledColor,
              size: size,
            ),
          ),
    );
  }
}

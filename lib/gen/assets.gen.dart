// dart format width=80

/// GENERATED CODE - DO NOT MODIFY BY HAND
/// *****************************************************
///  FlutterGen
/// *****************************************************

// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: deprecated_member_use,directives_ordering,implicit_dynamic_list_literal,unnecessary_import

import 'package:flutter/widgets.dart';

class $AssetsImagesGen {
  const $AssetsImagesGen();

  /// Directory path: assets/images/png
  $AssetsImagesPngGen get png => const $AssetsImagesPngGen();

  /// Directory path: assets/images/svgs
  $AssetsImagesSvgsGen get svgs => const $AssetsImagesSvgsGen();
}

class $AssetsImagesPngGen {
  const $AssetsImagesPngGen();

  /// File path: assets/images/png/layer_1.png
  AssetGenImage get layer1 =>
      const AssetGenImage('assets/images/png/layer_1.png');

  /// File path: assets/images/png/layer_2.png
  AssetGenImage get layer2 =>
      const AssetGenImage('assets/images/png/layer_2.png');

  /// File path: assets/images/png/on_boarding.png
  AssetGenImage get onBoarding =>
      const AssetGenImage('assets/images/png/on_boarding.png');

  /// List of all assets
  List<AssetGenImage> get values => [layer1, layer2, onBoarding];
}

class $AssetsImagesSvgsGen {
  const $AssetsImagesSvgsGen();

  /// File path: assets/images/svgs/Home.svg
  String get home => 'assets/images/svgs/Home.svg';

  /// File path: assets/images/svgs/Notification.svg
  String get notification => 'assets/images/svgs/Notification.svg';

  /// File path: assets/images/svgs/Profile.svg
  String get profile => 'assets/images/svgs/Profile.svg';

  /// File path: assets/images/svgs/Send.svg
  String get send => 'assets/images/svgs/Send.svg';

  /// File path: assets/images/svgs/Wallet.svg
  String get wallet => 'assets/images/svgs/Wallet.svg';

  /// File path: assets/images/svgs/apple.svg
  String get apple => 'assets/images/svgs/apple.svg';

  /// File path: assets/images/svgs/done.svg
  String get done => 'assets/images/svgs/done.svg';

  /// File path: assets/images/svgs/edit.svg
  String get edit => 'assets/images/svgs/edit.svg';

  /// File path: assets/images/svgs/facebook.svg
  String get facebook => 'assets/images/svgs/facebook.svg';

  /// File path: assets/images/svgs/google.svg
  String get google => 'assets/images/svgs/google.svg';

  /// File path: assets/images/svgs/stat.svg
  String get stat => 'assets/images/svgs/stat.svg';

  /// File path: assets/images/svgs/users.svg
  String get users => 'assets/images/svgs/users.svg';

  /// File path: assets/images/svgs/visa.svg
  String get visa => 'assets/images/svgs/visa.svg';

  /// List of all assets
  List<String> get values => [
    home,
    notification,
    profile,
    send,
    wallet,
    apple,
    done,
    edit,
    facebook,
    google,
    stat,
    users,
    visa,
  ];
}

class Assets {
  const Assets._();

  static const $AssetsImagesGen images = $AssetsImagesGen();
}

class AssetGenImage {
  const AssetGenImage(
    this._assetName, {
    this.size,
    this.flavors = const {},
    this.animation,
  });

  final String _assetName;

  final Size? size;
  final Set<String> flavors;
  final AssetGenImageAnimation? animation;

  Image image({
    Key? key,
    AssetBundle? bundle,
    ImageFrameBuilder? frameBuilder,
    ImageErrorWidgetBuilder? errorBuilder,
    String? semanticLabel,
    bool excludeFromSemantics = false,
    double? scale,
    double? width,
    double? height,
    Color? color,
    Animation<double>? opacity,
    BlendMode? colorBlendMode,
    BoxFit? fit,
    AlignmentGeometry alignment = Alignment.center,
    ImageRepeat repeat = ImageRepeat.noRepeat,
    Rect? centerSlice,
    bool matchTextDirection = false,
    bool gaplessPlayback = true,
    bool isAntiAlias = false,
    String? package,
    FilterQuality filterQuality = FilterQuality.medium,
    int? cacheWidth,
    int? cacheHeight,
  }) {
    return Image.asset(
      _assetName,
      key: key,
      bundle: bundle,
      frameBuilder: frameBuilder,
      errorBuilder: errorBuilder,
      semanticLabel: semanticLabel,
      excludeFromSemantics: excludeFromSemantics,
      scale: scale,
      width: width,
      height: height,
      color: color,
      opacity: opacity,
      colorBlendMode: colorBlendMode,
      fit: fit,
      alignment: alignment,
      repeat: repeat,
      centerSlice: centerSlice,
      matchTextDirection: matchTextDirection,
      gaplessPlayback: gaplessPlayback,
      isAntiAlias: isAntiAlias,
      package: package,
      filterQuality: filterQuality,
      cacheWidth: cacheWidth,
      cacheHeight: cacheHeight,
    );
  }

  ImageProvider provider({AssetBundle? bundle, String? package}) {
    return AssetImage(_assetName, bundle: bundle, package: package);
  }

  String get path => _assetName;

  String get keyName => _assetName;
}

class AssetGenImageAnimation {
  const AssetGenImageAnimation({
    required this.isAnimation,
    required this.duration,
    required this.frames,
  });

  final bool isAnimation;
  final Duration duration;
  final int frames;
}

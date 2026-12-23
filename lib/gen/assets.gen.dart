/// GENERATED CODE - DO NOT MODIFY BY HAND
/// *****************************************************
///  FlutterGen
/// *****************************************************

// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: directives_ordering,unnecessary_import,implicit_dynamic_list_literal,deprecated_member_use

import 'package:flutter/widgets.dart';

class $AssetsImagesGen {
  const $AssetsImagesGen();

  /// Directory path: assets/images/jpg
  $AssetsImagesJpgGen get jpg => const $AssetsImagesJpgGen();

  /// Directory path: assets/images/png
  $AssetsImagesPngGen get png => const $AssetsImagesPngGen();
}

class $AssetsLogosGen {
  const $AssetsLogosGen();

  /// File path: assets/logos/logo-x.png
  AssetGenImage get logoX => const AssetGenImage('assets/logos/logo-x.png');

  /// File path: assets/logos/logo_two.png
  AssetGenImage get logoTwo => const AssetGenImage('assets/logos/logo_two.png');

  /// File path: assets/logos/oqsf_logo.png
  AssetGenImage get oqsfLogo =>
      const AssetGenImage('assets/logos/oqsf_logo.png');

  /// List of all assets
  List<AssetGenImage> get values => [logoX, logoTwo, oqsfLogo];
}

class $AssetsImagesJpgGen {
  const $AssetsImagesJpgGen();

  /// File path: assets/images/jpg/plainte-01.jpg
  AssetGenImage get plainte01 =>
      const AssetGenImage('assets/images/jpg/plainte-01.jpg');

  /// File path: assets/images/jpg/plainte-02.jpg
  AssetGenImage get plainte02 =>
      const AssetGenImage('assets/images/jpg/plainte-02.jpg');

  /// File path: assets/images/jpg/slide.png
  AssetGenImage get slide => const AssetGenImage('assets/images/jpg/slide.png');

  /// File path: assets/images/jpg/suivi.jpg
  AssetGenImage get suivi => const AssetGenImage('assets/images/jpg/suivi.jpg');

  /// List of all assets
  List<AssetGenImage> get values => [plainte01, plainte02, slide, suivi];
}

class $AssetsImagesPngGen {
  const $AssetsImagesPngGen();

  /// File path: assets/images/png/bpbf.png
  AssetGenImage get bpbf => const AssetGenImage('assets/images/png/bpbf.png');

  /// File path: assets/images/png/cards.png
  AssetGenImage get cards => const AssetGenImage('assets/images/png/cards.png');

  /// File path: assets/images/png/default-pdf.png
  AssetGenImage get defaultPdf =>
      const AssetGenImage('assets/images/png/default-pdf.png');

  /// File path: assets/images/png/favorite-chart.png
  AssetGenImage get favoriteChart =>
      const AssetGenImage('assets/images/png/favorite-chart.png');

  /// File path: assets/images/png/fr.png
  AssetGenImage get fr => const AssetGenImage('assets/images/png/fr.png');

  /// File path: assets/images/png/gb.png
  AssetGenImage get gb => const AssetGenImage('assets/images/png/gb.png');

  /// File path: assets/images/png/logo_two.png
  AssetGenImage get logoTwo =>
      const AssetGenImage('assets/images/png/logo_two.png');

  /// File path: assets/images/png/oqsf_logo.png
  AssetGenImage get oqsfLogo =>
      const AssetGenImage('assets/images/png/oqsf_logo.png');

  /// File path: assets/images/png/shop.png
  AssetGenImage get shop => const AssetGenImage('assets/images/png/shop.png');

  /// List of all assets
  List<AssetGenImage> get values => [
    bpbf,
    cards,
    defaultPdf,
    favoriteChart,
    fr,
    gb,
    logoTwo,
    oqsfLogo,
    shop,
  ];
}

class Assets {
  const Assets._();

  static const $AssetsImagesGen images = $AssetsImagesGen();
  static const $AssetsLogosGen logos = $AssetsLogosGen();
}

class AssetGenImage {
  const AssetGenImage(this._assetName, {this.size, this.flavors = const {}});

  final String _assetName;

  final Size? size;
  final Set<String> flavors;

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

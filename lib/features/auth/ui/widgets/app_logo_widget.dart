import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

import '../../../../app/assets_path.dart';

class AppLogoWidget extends StatelessWidget {
  const AppLogoWidget({super.key, this.height, this.width, this.boxFit});

  final double? height;
  final double? width;
  final BoxFit? boxFit;

  @override
  Widget build(BuildContext context) {
    return SvgPicture.asset(
      AssetsPath.appLogoSvg,
      height: height ?? 120,
      width: width ?? 120,
      fit: boxFit ?? BoxFit.scaleDown,
    );
  }
}

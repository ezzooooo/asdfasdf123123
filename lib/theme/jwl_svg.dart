// ignore_for_file: constant_identifier_names

import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

enum Svgs {
  logo,
  home,
  close,
  expand_more,
  red_error,
}

class JwlSvg extends StatelessWidget {
  const JwlSvg({
    required this.svgPath,
    this.color,
    this.size,
    super.key,
  });

  final String svgPath;
  final Color? color;
  final double? size;

  @override
  Widget build(BuildContext context) {
    return _buildSvg(color);
  }

  Widget _buildSvg(Color? color) {
    return SvgPicture.asset(svgPath,
        width: size,
        height: size,
        colorFilter:
            color != null ? ColorFilter.mode(color, BlendMode.srcIn) : null);
  }

  JwlSvg.asset(Svgs svg, {this.color, this.size, super.key})
      : svgPath = _getSvgPath(svg);

  static String _getSvgPath(Svgs svg) {
    switch (svg) {
      /* Common */
      case Svgs.logo:
      case Svgs.close:
      case Svgs.expand_more:
      case Svgs.red_error:
        return 'assets/svgs/${svg.name}.svg';

      /* Bottom Navigation */
      case Svgs.home:
        return 'assets/svgs/bottom_navigation/${svg.name}.svg';
    }
  }
}

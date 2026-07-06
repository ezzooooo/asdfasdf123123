// ignore_for_file: constant_identifier_names

import 'package:flutter/material.dart';

enum Pngs {
  test,
}

class JwlPng extends StatelessWidget {
  const JwlPng({
    required this.pngPath,
    this.color,
    this.width,
    this.height,
    super.key,
  });

  final String pngPath;
  final Color? color;
  final double? width;
  final double? height;

  @override
  Widget build(BuildContext context) {
    return _buildPng(color);
  }

  Widget _buildPng(Color? color) {
    return Image.asset(
      pngPath,
      width: width,
      height: height,
      color: color,
    );
  }

  JwlPng.asset(Pngs png, {this.color, this.width, this.height, super.key})
      : pngPath = _getpngPath(
          png,
        );

  static String _getpngPath(Pngs png) {
    switch (png) {
      /* Common */
      case Pngs.test:
        return 'assets/pngs/${png.name}.png';
    }
  }
}

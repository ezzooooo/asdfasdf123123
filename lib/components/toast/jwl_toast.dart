import 'package:flutter/material.dart';
import 'package:flutter_web_test/foundation/jwl_color.dart';
import 'package:flutter_web_test/foundation/jwl_typo.dart';
import 'package:flutter_web_test/theme/jwl_svg.dart';

class NmToast extends StatelessWidget {
  const NmToast({
    super.key,
    required this.svg,
    required this.text,
    this.svgColor,
  });

  final Svgs svg;
  final String text;
  final Color? svgColor;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 12.0),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(68.0),
        color: JwlColors.gray.shade600,
      ),
      child: Row(
        children: [
          JwlSvg.asset(
            svg,
            size: 24,
            color: svgColor ?? JwlColors.white,
          ),
          const SizedBox(
            width: 12.0,
          ),
          Text(
            text,
            style: JwlTypo.body.copyWith(color: JwlColors.white),
          ),
        ],
      ),
    );
  }
}

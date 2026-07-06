import 'package:flutter/material.dart';
import 'package:flutter_web_test/components/tooltip/jwl_tooltip_container.dart';
import 'package:flutter_web_test/foundation/jwl_color.dart';
import 'package:flutter_web_test/foundation/jwl_typo.dart';
import 'package:flutter_web_test/theme/jwl_svg.dart';

class JwlTooltip extends StatelessWidget {
  const JwlTooltip({
    super.key,
    this.showText = true,
  });

  final bool showText;

  @override
  Widget build(BuildContext context) {
    return NmTooltipContainer(
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          JwlSvg.asset(Svgs.logo),
          if (showText)
            Flexible(
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const SizedBox(width: 6),
                  Flexible(
                    child: Text(
                      '새로운 메시지가 도착했어요!',
                      style: JwlTypo.body.copyWith(color: JwlColors.white),
                    ),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:flutter_web_test/foundation/jwl_color.dart';
import 'package:flutter_web_test/foundation/jwl_typo.dart';
import 'package:flutter_web_test/theme/jwl_svg.dart';

class NmDropdown extends StatelessWidget {
  const NmDropdown({
    super.key,
    required this.label,
    required this.placeholder,
    this.prefix,
    this.onTap,
  });

  final Widget? prefix;
  final String? label;
  final String placeholder;
  final void Function()? onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(8),
          color: JwlColors.gray.shade100,
        ),
        child: Row(
          children: [
            if (prefix != null) prefix!,
            Expanded(
              child: Text(
                label ?? placeholder,
                style: label != null
                    ? JwlTypo.bodyLarge
                    : JwlTypo.bodyLarge
                        .copyWith(color: JwlColors.gray.shade600),
                maxLines: 1,
                overflow: TextOverflow.clip,
              ),
            ),
            const SizedBox(width: 16),
            JwlSvg.asset(Svgs.expand_more, size: 24, color: JwlColors.gray),
          ],
        ),
      ),
    );
  }
}

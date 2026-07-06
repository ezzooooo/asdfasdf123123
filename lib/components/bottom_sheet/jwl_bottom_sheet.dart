import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_web_test/foundation/jwl_color.dart';
import 'package:flutter_web_test/foundation/jwl_typo.dart';
import 'package:flutter_web_test/theme/jwl_svg.dart';

class NmBottomSheet extends ConsumerWidget {
  const NmBottomSheet({
    super.key,
    this.showClose = true,
    this.title,
    this.padding,
    required this.content,
  });

  final bool showClose;

  final String? title;
  final Widget content;
  final EdgeInsetsGeometry? padding;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return _buildNmBottomSheet(context);
  }

  Widget _buildNmBottomSheet(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
        color: JwlColors.white,
      ),
      padding: padding ?? const EdgeInsets.all(20.0),
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            if (showClose)
              Container(
                margin: const EdgeInsets.only(bottom: 20),
                child: GestureDetector(
                  onTap: () => Navigator.pop(context),
                  child: JwlSvg.asset(Svgs.close, size: 24),
                ),
              ),
            if (title != null)
              Column(
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          title!,
                          style: JwlTypo.title,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),
                ],
              ),
            content,
          ],
        ),
      ),
    );
  }
}

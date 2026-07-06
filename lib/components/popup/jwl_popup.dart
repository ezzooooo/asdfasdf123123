import 'package:flutter/material.dart';
import 'package:flutter_web_test/components/button/jwl_button.dart';
import 'package:flutter_web_test/foundation/jwl_color.dart';
import 'package:flutter_web_test/foundation/jwl_typo.dart';
import 'package:flutter_web_test/theme/jwl_svg.dart';

enum NmPopupType { basic }

enum NmPopupButtonNumber { one, two }

enum NmPopupContentAlignment { top, center }

class NmPopup extends StatelessWidget {
  const NmPopup({
    super.key,
    required this.title,
    this.subText,
    this.targetText,
    this.type = NmPopupType.basic,
    required this.buttonNumber,
    required this.mainButtonLabel,
    required this.mainButtonOnPressed,
    this.mainButtonEnabled = true,
    this.subButtonLabel,
    this.subButtonOnPressed,
    this.content,
    this.contentAlignment = NmPopupContentAlignment.center,
    this.showClose = false,
  });

  final String title;
  final String? subText;
  final String? targetText;
  final NmPopupType type;
  final NmPopupButtonNumber buttonNumber;
  final String mainButtonLabel;
  final void Function() mainButtonOnPressed;
  final bool mainButtonEnabled;
  final String? subButtonLabel;
  final void Function()? subButtonOnPressed;
  final Widget? content;
  final NmPopupContentAlignment? contentAlignment;
  final bool showClose;

  @override
  Widget build(BuildContext context) {
    return Dialog(
      insetPadding: const EdgeInsets.all(20),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: JwlColors.white,
          borderRadius: BorderRadius.circular(20),
        ),
        child: _buildChild(),
      ),
    );
  }

  Column _buildChild() {
    final chlidren = <Widget>[];

    if (showClose) {
      chlidren.add(Row(
          mainAxisAlignment: MainAxisAlignment.end,
          children: [JwlSvg.asset(Svgs.close, size: 24)]));
    }

    if (contentAlignment == NmPopupContentAlignment.top && content != null) {
      chlidren.add(content!);
    }

    chlidren.addAll([
      Row(children: [Expanded(child: Text(title, style: JwlTypo.title))]),
    ]);

    if (subText != null) {
      chlidren.addAll([
        const SizedBox(height: 12),
        Row(
          children: [
            Expanded(
              child: _buildColoredText(
                  subText!, targetText, JwlColors.gray.shade600),
            ),
          ],
        )
      ]);
    }

    if (contentAlignment == NmPopupContentAlignment.center && content != null) {
      chlidren.add(content!);
    }

    chlidren.addAll([
      const SizedBox(height: 20),
      _buildButtons(),
    ]);

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: chlidren,
    );
  }

  Widget _buildButtons() {
    return Row(
      children: [
        if (buttonNumber == NmPopupButtonNumber.two && subButtonLabel != null)
          Expanded(child: _buildSubButton()),
        Expanded(child: _buildMainButton()),
      ],
    );
  }

  Widget _buildMainButton() {
    switch (type) {
      case NmPopupType.basic:
        return NmButton(
          type: NmButtonType.main,
          label: mainButtonLabel,
          onPressed: mainButtonOnPressed,
          enabled: mainButtonEnabled,
        );
    }
  }

  Widget _buildSubButton() {
    switch (type) {
      case NmPopupType.basic:
        return Row(
          children: [
            Expanded(
              child: NmButton(
                type: NmButtonType.sub,
                label: subButtonLabel!,
                onPressed: subButtonOnPressed!,
              ),
            ),
            const SizedBox(width: 7),
          ],
        );
    }
  }

  Widget _buildColoredText(String text, String? target, Color color) {
    List<TextSpan> spans = [];
    int start = 0;
    int index;

    if (target == null) {
      return Text(
        text,
        style: JwlTypo.body.copyWith(color: JwlColors.gray.shade600),
      );
    }

    while ((index = text.indexOf(target, start)) != -1) {
      if (index > start) {
        spans.add(TextSpan(
          text: text.substring(start, index),
          style: JwlTypo.body.copyWith(color: JwlColors.gray.shade600),
        ));
      }
      spans.add(
          TextSpan(text: target, style: JwlTypo.body.copyWith(color: color)));
      start = index + target.length;
    }

    if (start < text.length) {
      spans.add(TextSpan(
        text: text.substring(start),
        style: JwlTypo.body.copyWith(color: JwlColors.gray.shade600),
      ));
    }

    return RichText(
      text: TextSpan(children: spans),
    );
  }
}

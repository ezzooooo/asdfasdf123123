import 'package:flutter/material.dart';
import 'package:flutter_web_test/foundation/jwl_color.dart';
import 'package:flutter_web_test/foundation/jwl_typo.dart';

enum NmChipType { filled, outlined }

class NmChip extends StatelessWidget {
  const NmChip({
    super.key,
    required this.label,
    required this.type,
    this.onTap,
  });

  final String label;
  final NmChipType type;
  final void Function()? onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        onTap?.call();
      },
      child: Container(
        alignment: Alignment.center,
        padding: _getPadding(),
        decoration: BoxDecoration(
          color: _getBackgroundColor(),
          border: _getBorder(),
          borderRadius: _getBorderRadius(),
        ),
        child: MediaQuery(
          data: MediaQuery.of(context).copyWith(
            textScaler: TextScaler.linear(1.0),
          ),
          child: Text(
            label,
            style: _getTextStyle(),
          ),
        ),
      ),
    );
  }

  BoxBorder? _getBorder() {
    switch (type) {
      case NmChipType.filled:
        return null;
      case NmChipType.outlined:
        return Border.all(color: JwlColors.gray.shade200);
    }
  }

  BorderRadiusGeometry _getBorderRadius() {
    return BorderRadius.circular(50);
  }

  Color _getBackgroundColor() {
    switch (type) {
      case NmChipType.filled:
        return JwlColors.tint;
      case NmChipType.outlined:
        return JwlColors.white;
    }
  }

  EdgeInsets _getPadding() {
    return const EdgeInsets.symmetric(vertical: 6, horizontal: 16);
  }

  TextStyle _getTextStyle() {
    TextStyle typo = JwlTypo.body;

    switch (type) {
      case NmChipType.filled:
        typo = typo.copyWith(color: JwlColors.white);
      case NmChipType.outlined:
        typo = typo.copyWith(color: JwlColors.gray.shade600);
    }

    return typo;
  }
}

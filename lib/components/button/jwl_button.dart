import 'package:flutter/material.dart';
import 'package:flutter_web_test/foundation/jwl_color.dart';
import 'package:flutter_web_test/foundation/jwl_typo.dart';

enum NmButtonType { main, sub }

class NmButton extends StatefulWidget {
  const NmButton({
    super.key,
    required this.type,
    required this.label,
    required this.onPressed,
    this.enabled = true,
    this.child,
  });

  final NmButtonType type;
  final String label;
  final void Function() onPressed;
  final bool enabled;
  final Widget? child;

  @override
  State<NmButton> createState() => _NmButtonState();
}

class _NmButtonState extends State<NmButton> {
  final statesController = WidgetStatesController();
  bool isPressed = false;

  @override
  void initState() {
    super.initState();

    statesController.addListener(() {
      if (statesController.value.contains(WidgetState.pressed)) {
        if (mounted) {
          setState(() {
            isPressed = true;
          });
        }
      }

      if (statesController.value.isEmpty) {
        Future.delayed(Durations.short2, () {
          if (mounted) {
            setState(() {
              isPressed = false;
            });
          }
        });
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: FilledButton(
            onPressed: (widget.enabled) ? widget.onPressed : null,
            statesController: statesController,
            style: ButtonStyle(
              tapTargetSize: MaterialTapTargetSize.shrinkWrap,
              alignment: Alignment.center,
              padding: WidgetStatePropertyAll(_getPadding()),
              shape: WidgetStateProperty.all(
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(6)),
              ),
              backgroundColor: _getBackgroundColor(),
              overlayColor: WidgetStateProperty.all(Colors.transparent),
            ),
            child: _buildChild(),
          ),
        ),
      ],
    );
  }

  Widget _buildChild() {
    if (widget.child != null) {
      return widget.child!;
    }

    return Text(
      widget.label,
      style: _getTextStyle(),
    );
  }

  WidgetStateProperty<Color?>? _getBackgroundColor() {
    if (!widget.enabled) {
      return WidgetStatePropertyAll(JwlColors.gray.shade600);
    }

    return switch (widget.type) {
      NmButtonType.main => WidgetStatePropertyAll(JwlColors.gray.shade900),
      NmButtonType.sub => WidgetStatePropertyAll(JwlColors.gray.shade200),
    };
  }

  EdgeInsets _getPadding() {
    return const EdgeInsets.symmetric(horizontal: 24, vertical: 16);
  }

  TextStyle _getTextStyle() {
    TextStyle typo = switch (widget.type) {
      NmButtonType.main => JwlTypo.bodyLarge.copyWith(color: JwlColors.white),
      NmButtonType.sub =>
        JwlTypo.bodyLarge.copyWith(color: JwlColors.gray.shade600),
    };

    if (!widget.enabled) {
      typo = typo.copyWith(color: JwlColors.white);
    }

    return typo;
  }
}

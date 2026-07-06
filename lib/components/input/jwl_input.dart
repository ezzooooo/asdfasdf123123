import 'package:flutter/material.dart';
import 'package:flutter_web_test/foundation/jwl_color.dart';
import 'package:flutter_web_test/foundation/jwl_typo.dart';

class NmInputField extends StatefulWidget {
  const NmInputField({
    super.key,
    required this.controller,
    this.onChanged,
    this.hintText,
    this.maxLength,
    this.enabled = true,
    this.minLines,
    this.maxLines,
    this.autofocus = false,
  });

  final TextEditingController controller;
  final void Function(String text)? onChanged;
  final String? hintText;
  final int? maxLength;
  final bool enabled;
  final int? minLines;
  final int? maxLines;
  final bool autofocus;
  @override
  State<NmInputField> createState() => _NmInputFieldState();
}

class _NmInputFieldState extends State<NmInputField> {
  @override
  void initState() {
    super.initState();
  }

  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: TextFormField(
            enabled: widget.enabled,
            maxLength: widget.maxLength,
            controller: widget.controller,
            onChanged: widget.onChanged,
            autofocus: widget.autofocus,
            cursorColor: JwlColors.gray,
            cursorErrorColor: JwlColors.error,
            cursorWidth: 2,
            cursorHeight: 18,
            cursorRadius: const Radius.circular(99),
            style: JwlTypo.bodyLarge,
            decoration: InputDecoration(
              contentPadding: const EdgeInsets.fromLTRB(12, 14, 12, 14),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
                borderSide: BorderSide.none,
              ),
              filled: true,
              fillColor: JwlColors.gray.shade100,
              hintText: widget.hintText,
              hintStyle:
                  JwlTypo.bodyLarge.copyWith(color: JwlColors.gray.shade600),
              counterText: '',
            ),
            minLines: widget.minLines,
            maxLines: widget.maxLines,
            onTapOutside: (value) {
              FocusScope.of(context).unfocus();
            },
          ),
        ),
      ],
    );
  }
}

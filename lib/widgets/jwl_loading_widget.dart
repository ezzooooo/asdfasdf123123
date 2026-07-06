import 'package:flutter/material.dart';
import 'package:flutter_web_test/foundation/jwl_color.dart';

class JwlLoadingWidget extends StatelessWidget {
  const JwlLoadingWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: CircularProgressIndicator(
        color: JwlColors.tint,
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_web_test/components/button/jwl_button.dart';
import 'package:flutter_web_test/foundation/jwl_typo.dart';
import 'package:flutter_web_test/theme/jwl_svg.dart';

class JwlErrorWidget extends ConsumerWidget {
  const JwlErrorWidget({
    super.key,
    this.topPadding = 250,
    this.invalidateProviders = const [],
    this.error,
    this.stack,
    this.onRefresh,
  });

  final Object? error;
  final StackTrace? stack;
  final double topPadding;
  final List<ProviderOrFamily> invalidateProviders;
  final void Function()? onRefresh;
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Column(
      children: [
        SizedBox(height: topPadding),
        JwlSvg.asset(Svgs.red_error),
        const SizedBox(height: 12),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Expanded(
              child: Text(
                '정보를 불러올 수 없어요',
                style: JwlTypo.bodyLarge,
                textAlign: TextAlign.center,
              ),
            ),
          ],
        ),
        const SizedBox(height: 24),
        SizedBox(
          width: 144,
          child: NmButton(
            label: '다시 불러오기',
            type: NmButtonType.main,
            onPressed: () {
              onRefresh?.call();
              _invalidateProviders(ref);
            },
          ),
        ),
      ],
    );
  }

  void _invalidateProviders(WidgetRef ref) {
    for (var provider in invalidateProviders) {
      ref.invalidate(provider);
    }
  }
}

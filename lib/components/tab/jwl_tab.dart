import 'package:flutter/material.dart';
import 'package:flutter_web_test/foundation/jwl_color.dart';
import 'package:flutter_web_test/foundation/jwl_typo.dart';

enum JwlTabDivider { horizontal, vertical }

class JwlTabBar extends StatefulWidget implements PreferredSizeWidget {
  const JwlTabBar({
    super.key,
    required this.tabs,
    required this.controller,
    this.onTap,
    this.showBorder = true,
    this.divider = JwlTabDivider.horizontal,
  });

  final List<Widget> tabs;
  final TabController controller;
  final void Function(int index)? onTap;
  final bool showBorder;
  final JwlTabDivider divider;

  @override
  State<JwlTabBar> createState() => _JwlTabBarState();

  @override
  Size get preferredSize => const Size.fromHeight(48);
}

class _JwlTabBarState extends State<JwlTabBar> {
  int _currentIndex = 0;

  @override
  void initState() {
    super.initState();
    widget.controller.addListener(_handleTabControllerTick);
  }

  @override
  void dispose() {
    widget.controller.removeListener(_handleTabControllerTick);
    super.dispose();
  }

  void _handleTabControllerTick() {
    if (widget.controller.index != _currentIndex) {
      _currentIndex = widget.controller.index;
    }
    setState(() {});
  }

  void _handleTap(int index) {
    assert(index >= 0 && index < widget.tabs.length);
    setState(() {
      _currentIndex = index;
    });
    widget.controller.animateTo(index);
    widget.onTap?.call(index);
  }

  TextStyle _getTextStyle(bool selected) {
    if (selected) {
      return JwlTypo.bodyLarge.copyWith(color: JwlColors.tint);
    } else {
      return JwlTypo.bodyLarge;
    }
  }

  @override
  Widget build(BuildContext context) {
    final bool isHorizontal = widget.divider == JwlTabDivider.horizontal;
    final int tabCount = widget.tabs.length;
    final List<Widget> wrappedTabs = <Widget>[];

    for (int i = 0; i < tabCount; i++) {
      final bool selected = _currentIndex == i;

      final wrappedTab = GestureDetector(
        onTap: () {
          _handleTap(i);
        },
        behavior: HitTestBehavior.translucent,
        child: AnimatedContainer(
          duration: Durations.short4,
          margin: isHorizontal
              ? const EdgeInsets.fromLTRB(16, 0, 16, 0)
              : EdgeInsets.zero,
          child: DefaultTextStyle(
            style: _getTextStyle(selected),
            child: Container(
              alignment: Alignment.center,
              child: IntrinsicWidth(
                child: IntrinsicHeight(
                  child: Container(
                    decoration: BoxDecoration(
                      border: selected
                          ? Border(
                              bottom: isHorizontal
                                  ? BorderSide(
                                      width: selected ? 2.0 : 0,
                                      color: JwlColors.tint,
                                    )
                                  : BorderSide.none,
                            )
                          : null,
                    ),
                    padding: isHorizontal
                        ? EdgeInsets.fromLTRB(0, 14, 0, selected ? 8 : 10)
                        : const EdgeInsets.fromLTRB(12, 0, 12, 0),
                    child: widget.tabs[i],
                  ),
                ),
              ),
            ),
          ),
        ),
      );

      if (isHorizontal) {
        wrappedTabs.add(Expanded(child: wrappedTab));
      } else {
        wrappedTabs.add(wrappedTab);
      }
    }

    if (isHorizontal) {
      return Stack(
        children: [
          if (widget.showBorder)
            Positioned(
              bottom: 0,
              child: Container(
                width: MediaQuery.of(context).size.width,
                height: 1,
                color: JwlColors.tint.shade50,
              ),
            ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: wrappedTabs,
          ),
        ],
      );
    } else {
      return SizedBox(
        height: 48,
        child: ListView.separated(
          scrollDirection: Axis.horizontal,
          itemCount: wrappedTabs.length,
          itemBuilder: (context, index) => wrappedTabs[index],
          separatorBuilder: (context, index) {
            return Container(
              margin: const EdgeInsets.symmetric(vertical: 17),
              width: 1,
              color: JwlColors.tint.shade100,
            );
          },
        ),
      );
    }
  }
}

class JwlTab extends StatelessWidget {
  const JwlTab({
    super.key,
    required this.label,
  });

  final String label;

  @override
  Widget build(BuildContext context) {
    return Text(
      label,
      textAlign: TextAlign.center,
    );
  }
}

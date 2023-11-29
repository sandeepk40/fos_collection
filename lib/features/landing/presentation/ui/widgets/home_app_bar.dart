import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class HomeAppBar extends StatelessWidget implements PreferredSizeWidget {
  const HomeAppBar({
    super.key,
    required this.title,
    this.actions,
    this.leading,
    this.backgroundColour,
    this.titleStyle,
    this.titleSpacing,
    this.subTitle,
    this.subTitleStyle,
  });

  final String title;
  final String? subTitle;
  final List<Widget>? actions;
  final IconButton? leading;
  final Color? backgroundColour;
  final TextStyle? titleStyle;
  final TextStyle? subTitleStyle;
  final double? titleSpacing;

  @override
  Widget build(BuildContext context) {
    return AppBar(
      title: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          Text(
            title,
            style: titleStyle,
          ),
          if ((subTitle ?? '').isNotEmpty) ...[
            Text(
              subTitle ?? '',
              style: subTitleStyle,
            ),
          ]
        ],
      ),
      leadingWidth: 0.0,
      actions: actions,
      leading: leading,
      backgroundColor: backgroundColour,
      centerTitle: false,
      titleSpacing: titleSpacing,
      systemOverlayStyle: const SystemUiOverlayStyle(
        // Status bar color
        statusBarColor: Colors.white,
      ),
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}

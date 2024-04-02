import "package:dls/assets/constants.dart";
import "package:dls/colors/app_color.dart";
import "package:dls/colors/app_theme_context_extension.dart";
import "package:flutter/material.dart";

class TabWidget extends StatefulWidget {
  final List<String> tabTitles;
  final List<Widget> tabContent;
  final Key? tabBarKey;
  final AppColor color;
  final int? selectedIndex;
  final TabController? tabController;
  final ValueChanged<int>? onTap;

  const TabWidget({
    Key? key,
    required this.tabTitles,
    required this.tabContent,
    this.tabController,
    this.selectedIndex,
    this.tabBarKey,
    this.color = AppColor.primary_background_white,
    this.onTap,
  }) : super(key: key);

  @override
  State<TabWidget> createState() => _TabWidgetState();
}

class _TabWidgetState extends State<TabWidget>
    with SingleTickerProviderStateMixin {
  Color getColor(AppColor color) {
    return context.getColor(color);
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        TabBar(
          labelPadding: const EdgeInsets.all(0),
          labelColor: context.getColor(AppColor.primary_dark_grey),
          labelStyle: Theme.of(context).textTheme.displayMedium?.copyWith(
              fontWeight: FontWeight.w600,
              fontSize: Constants.kSize14,
              color: context.getColor(AppColor.primary_shadow_black)),
          unselectedLabelColor: context.getColor(AppColor.primary_dark_grey),
          unselectedLabelStyle: Theme.of(context).textTheme.bodyMedium,
          indicatorColor: context.getColor(AppColor.secondary_blue),
          overlayColor: MaterialStateProperty.resolveWith<Color>(
            (states) => Colors.transparent,
          ),
          controller: widget.tabController,
          onTap: widget.onTap,
          tabs: [
            for (final title in widget.tabTitles)
              Tab(
                text: title,
              ),
          ],
        ),
        Expanded(
          child: TabBarView(
            physics: const NeverScrollableScrollPhysics(),
            controller: widget.tabController,
            children: widget.tabContent,
          ),
        ),
      ],
    );
  }
}

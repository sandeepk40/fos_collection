import "package:dls/assets/constants.dart";
import "package:dls/assets/f_o_s_icons_icons.dart";
import "package:dls/assets/json_key.dart";
import "package:dls/colors/app_color.dart";
import "package:dls/colors/app_theme_context_extension.dart";
import "package:flutter/material.dart";
import "package:fnc/notification_center.dart";

class SmeAccordionWidget extends StatefulWidget {
  final String title;
  final Widget content;
  final double? contentHeight;
  final bool isExpanded;
  final bool isMandatory;
  final bool? isEditable;
  final String? jsonKey;
  final ValueChanged<bool>? onExpansionChanged;
  final bool isEnable;

  SmeAccordionWidget(
      {required this.title,
      required this.content,
      required this.isExpanded,
      this.onExpansionChanged,
      this.isMandatory = false,
      this.isEditable,
      this.isEnable = true,
      this.contentHeight,
      this.jsonKey});

  @override
  State<SmeAccordionWidget> createState() => _AccordionSection();
}

class _AccordionSection extends State<SmeAccordionWidget> {
  bool _isExpanded = false;
  final HeaderWidgetController _controller = HeaderWidgetController();

  @override
  void initState() {
    _isExpanded = widget.isExpanded && widget.isEnable;
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        boxShadow: [
          BoxShadow(
            color: context
                .getColor(AppColor.primary_shadow_black)
                .withOpacity(0.1),
            blurRadius: 10,
          ),
        ],
      ),
      child: Card(
        semanticContainer: false,
        elevation: 0,
        color: context.getColor(AppColor.primary_white),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        child: Theme(
          data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
          child: ExpansionTile(
            trailing: Padding(
              padding: const EdgeInsets.only(right: Constants.kPadding24),
              child: widget.isExpanded && widget.isEnable
                  ? Icon(
                      FOSIcons.accordion_up_arrow,
                      color: context.getColor(AppColor.primary_dark_grey),
                      size: Constants.kSize8,
                    )
                  : Icon(
                      FOSIcons.accordion_down_arrow,
                      color: context.getColor(AppColor.primary_dark_grey),
                      size: Constants.kSize8,
                    ),
            ),
            tilePadding: EdgeInsets.zero,
            title: HeaderWidget(
              widget: widget,
              isExpanded: widget.isExpanded && widget.isEnable,
              isMandatory: widget.isMandatory,
              controller: _controller,
            ),
            iconColor: context.getColor(AppColor.primary_dark_grey),
            collapsedIconColor: context.getColor(AppColor.primary_dark_grey),
            onExpansionChanged: (bool expanded) {
              setState(() {
                _isExpanded = expanded;
                if (widget.jsonKey == JsonKey.consentRequest.name &&
                    widget.isEditable == true) {
                  _controller.getSMSCountController!();
                }

                NotificationCenter().notify(
                    NotificationCentreKey.accodionUpate.name,
                    data: expanded);
              });
              widget.onExpansionChanged?.call(expanded);
            },
            initiallyExpanded: _isExpanded && widget.isEnable,
            children: <Widget>[
              Visibility(
                visible: widget.isExpanded && widget.isEnable,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Divider(
                      color: context.getColor(AppColor.primary_light_grey1),
                      thickness: 1,
                      height: 1,
                    ),
                    ContentWidget(
                        content: widget.content,
                        height: widget.contentHeight,
                        key: UniqueKey()),
                    const Padding(
                        padding: EdgeInsets.only(bottom: Constants.kPadding12))
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class HeaderWidgetController {
  void Function()? getSMSCountController;
}

class HeaderWidget extends StatefulWidget {
  const HeaderWidget({
    super.key,
    required this.widget,
    required this.isExpanded,
    required this.controller,
    this.isMandatory = false,
  });

  final SmeAccordionWidget widget;
  final bool isExpanded;
  final bool isMandatory;
  final HeaderWidgetController? controller;

  @override
  State<HeaderWidget> createState() => _HeaderWidgetState();
}

class _HeaderWidgetState extends State<HeaderWidget> {
  int? smsCount;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: widget.widget.title,
      container: true,
      explicitChildNodes: true,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(Constants.kBorderRadius4),
        child: Container(
          decoration: BoxDecoration(
            border: Border(
              left: BorderSide(
                color: context.getColor(AppColor.secondary_blue),
                width: Constants.kSize4,
              ),
            ),
          ),
          constraints: const BoxConstraints(
            minHeight: Constants.kSize56,
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Padding(
                padding: const EdgeInsets.only(
                    left: Constants.kPadding8,
                    top: Constants.kPadding20,
                    bottom: Constants.kPadding20),
                child: widget.isMandatory
                    ? Text.rich(
                        semanticsLabel: widget.widget.title,
                        TextSpan(
                          children: <InlineSpan>[
                            WidgetSpan(
                              child: Text(widget.widget.title,
                                  style: Theme.of(context)
                                      .textTheme
                                      .displayLarge
                                      ?.copyWith(
                                          fontWeight: FontWeight.w600,
                                          fontSize: 16,
                                          color: context.getColor(
                                              AppColor.primary_shadow_black))),
                            ),
                            WidgetSpan(
                              child: Text(
                                "*",
                                style: TextStyle(
                                  color: context.getColor(AppColor.primary_red),
                                ),
                              ),
                            )
                          ],
                        ),
                      )
                    : Text.rich(
                        semanticsLabel: widget.widget.title,
                        WidgetSpan(
                          child: Text(
                            widget.widget.title,
                            style: Theme.of(context)
                                .textTheme
                                .displayLarge
                                ?.copyWith(
                                  fontWeight: FontWeight.w600,
                                  fontSize: 16,
                                  color: context
                                      .getColor(AppColor.primary_shadow_black),
                                ),
                          ),
                        ),
                      ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class ContentWidget extends StatefulWidget {
  final Widget content;
  final double? height;

  const ContentWidget({Key? key, required this.content, this.height})
      : super(key: key);

  @override
  State<ContentWidget> createState() => _ContentWidgetState();
}

class _ContentWidgetState extends State<ContentWidget> {
  @override
  Widget build(BuildContext context) {
    return SizedBox(
        height: widget.height ?? MediaQuery.of(context).size.height * 0.45,
        child: widget.content);
  }
}

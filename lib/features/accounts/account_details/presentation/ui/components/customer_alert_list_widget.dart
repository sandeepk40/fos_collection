import "package:dls/assets/constants.dart";
import "package:dls/assets/f_o_s_icons_icons.dart";
import "package:flutter/material.dart";

import "../../../../../../core/collection_enums.dart";
import "../../../../../../core/components/blue_nudge_widget.dart";
import "../../../domain/entities/AlertEntity.dart";
import "alert_widget.dart";

class CustomerAlertListWidget extends StatelessWidget {
  final bool isExpanded;
  final List<AlertEntity>? alerts;

  const CustomerAlertListWidget(
      {Key? key,
        required this.alerts,
        required this.isExpanded,
      })
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(
              left: Constants.kPadding16,
              right: Constants.kPadding16,
              top: Constants.kPadding12),
          child: InkWell(
            onTap: () {
              //onRegisterNACHTap!();
            },
            child: BlueNudgeWidget(
              title: alerts?.first.alertTitle ?? "",
              prefixIcon: FOSIcons.error_icon,
              suffixIcon: FOSIcons.arrow_icon,
              width: MediaQuery.of(context).size.width,
            ),
          ),
        ),
        if (isExpanded)
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(
                          left: Constants.kPadding16,
                          right: Constants.kPadding16,
                          top: Constants.kPadding12),
                      child: InkWell(
                        onTap: () {
                          //onRegisterNACHTap!();
                        },
                        child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: alerts?.getRange(1, alerts?.length ?? 0).map((e) =>
                              AlertWidget(
                              title: e.alertTitle ?? "",
                              prefixIcon: e.prefixIcon,
                              suffixIcon: e.suffixIcon,
                              alertType: AlertType.nachInActive,
                              width: MediaQuery.of(context).size.width
                            ),
                        ).toList() ??[],
                        ),
                      ),
                    ),
                  ],
                )
            ],
          ),
        InkWell(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
            child: Text(
              isExpanded ? "View less" : "View more",
              style: TextStyle(color: Colors.blue),
            ),
          ),
        ),
      ],
    );
  }
}

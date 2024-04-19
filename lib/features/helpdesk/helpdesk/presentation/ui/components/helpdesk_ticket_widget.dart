import "package:dls/assets/constants.dart";
import "package:dls/colors/app_color.dart";
import "package:dls/colors/app_theme_context_extension.dart";
import "package:dls/fonts/app_fonts.dart";
import "package:flutter/material.dart";
import "../../../../../../core/constants/app_colors.dart";
import "../../../helpdesk_constants.dart";

class TicketCard extends StatelessWidget {
  const TicketCard({
    super.key,
    required this.ticketID,
    required this.issueType,
    required this.issueSubType,
    required this.createdOn,
    this.onTapCard,
  });

  final Function()? onTapCard;
  final String ticketID;
  final String issueType;
  final String issueSubType;
  final String createdOn;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTapCard,
      child: Stack(
        children: [
          Container(
            padding: const EdgeInsets.only(
                left: Constants.kPadding20,
                top: Constants.kPadding16,
                bottom: Constants.kPadding16),
            margin: const EdgeInsets.symmetric(
                horizontal: Constants.kPadding20,
                vertical: Constants.kPadding10),
            decoration: ShapeDecoration(
              color: context.getColor(AppColor.primary_white),
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(
                    Constants.kBorderRadius10,
                  ),
                  side: BorderSide(color: Colors.transparent)),
              shadows: const [
                BoxShadow(
                  color: kShadowColor,
                  blurRadius: Constants.kBorderRadius10,
                )
              ],
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.only(right: Constants.kPadding48),
                  child: Text(
                    "${HelpdeskConstants.kTicketId}: $ticketID",
                    style: AppFonts.georamaSemiBold14.copyWith(
                        color: context.getColor(AppColor.primary_dark_grey)),
                  ),
                ),
                const SizedBox(height: Constants.kPadding18),
                Container(
                    padding: const EdgeInsets.only(right: Constants.kPadding20),
                    child: _BottomDueDateSection(
                      createdOn: createdOn,
                      issueType: issueType,
                      issueSubType: issueSubType,
                    )),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _KeyValueColumn extends StatelessWidget {
  const _KeyValueColumn({required this.fieldKey, required this.fieldValue});

  final String fieldValue;
  final String fieldKey;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          fieldKey,
          style: AppFonts.georamaRegular12,
        ),
        const SizedBox(height: Constants.kSize5),
        Text(
          fieldValue,
          style: AppFonts.georamaSemiBold12,
        ),
      ],
    );
  }
}

class _KeyValueRow extends StatelessWidget {
  const _KeyValueRow({required this.issueType, required this.issueSubType});

  final String issueType;
  final String issueSubType;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "${HelpdeskConstants.kIssueType} : $issueType",
          style: AppFonts.georamaRegular12,
        ),
        const SizedBox(height: Constants.kSize5),
        Text(
          "${HelpdeskConstants.kIssueSubType} : $issueSubType",
          style: AppFonts.georamaRegular12,
          overflow: TextOverflow.ellipsis,
        ),
      ],
    );
  }
}

class _BottomDueDateSection extends StatelessWidget {
  final String createdOn;
  final String issueType;
  final String issueSubType;

  const _BottomDueDateSection(
      {required this.createdOn,
      required this.issueType,
      required this.issueSubType});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        _KeyValueRow(issueType: issueType, issueSubType: issueType),
        _KeyValueColumn(
            fieldKey: "${HelpdeskConstants.kCreatedOn}", fieldValue: createdOn),
      ],
    );
  }
}

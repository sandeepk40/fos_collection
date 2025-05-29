import "package:dls/assets/constants.dart";
import "package:dls/colors/app_color.dart";
import "package:dls/colors/app_theme_context_extension.dart";
import "package:flutter/material.dart";
import "../../../../common/components/deposition_card_widget.dart";
import "../../../../unbatched_deposition/domain/entities/unbatched_payment_entity.dart";

class SelectReceiptsWithCheckBoxWidget extends StatelessWidget {
  final String? label;
  final List<ReceiptDataEntity> receiptsData;
  final Function(bool, int) onTapSelected;
  final bool isTag;
  final Color? tagColor;
  final TextStyle? tagTextStyle;
  final TagType? tagType;
  final Function onViewReceiptClick;
  SelectReceiptsWithCheckBoxWidget(
      {Key? key,
      this.label,
      this.receiptsData = const [],
      required this.onTapSelected,
      this.isTag = false,
      this.tagColor,
      this.tagTextStyle,
      this.tagType,
      required this.onViewReceiptClick})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return (receiptsData.isNotEmpty)
        ? Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: EdgeInsets.fromLTRB(Constants.kSize16,
                    Constants.kSize16, 0.0, Constants.kSize16),
                child: Text(
                  label ?? "",
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontSize: Constants.kSize14, fontWeight: FontWeight.w600),
                ),
              ),
              ListView.builder(
                key: key,
                itemCount: receiptsData.length,
                physics: NeverScrollableScrollPhysics(),
                shrinkWrap: true,
                itemBuilder: (BuildContext context, int index) {
                  return Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Checkbox(
                        value: receiptsData[index].isSelected,
                        activeColor: context.getColor(AppColor.secondary_blue),
                        onChanged: (selectedValue) =>
                            onTapSelected(selectedValue ?? false, index),
                      ),
                      Expanded(
                        child: Container(
                          margin: const EdgeInsets.only(
                              bottom: Constants.kPadding16),
                          child: DepositionCardWidget(
                            receiptDataEntity: receiptsData[index],
                            tagType: tagType,
                            tagColor: tagColor,
                            tagTextStyle: tagTextStyle,
                            isTag: isTag,
                            onViewReceiptClick: onViewReceiptClick,
                          ),
                        ),
                      ),
                    ],
                  );
                },
              ),
            ],
          )
        : IgnorePointer();
  }
}

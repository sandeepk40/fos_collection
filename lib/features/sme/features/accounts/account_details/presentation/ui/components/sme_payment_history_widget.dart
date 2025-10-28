import "package:dls/assets/constants.dart";
import "package:dls/colors/app_color.dart";
import "package:dls/colors/app_theme_context_extension.dart";
import "package:flutter/material.dart";
import "../../../../../../../../core/constants/app_strings.dart";
import "../../../../../../../../core/extensions/collection_localization_extension.dart";
import "../../../../../../../accounts/account_details/domain/entities/payment_history_entity.dart";
import "../../../../../../../accounts/account_details/presentation/ui/components/no_data_found_widget.dart";
import "sme_payment_history_list_widget.dart";

class SmePaymentHistoryWidget extends StatelessWidget {
  SmePaymentHistoryWidget({
    super.key,
    required this.paymentHistoryEntity,
    required this.isOffline,
    required this.contractType,
    this.installmentAmount,
  });

  final PaymentHistoryEntity? paymentHistoryEntity;
  final bool isOffline;
  final double? installmentAmount;
  final String contractType;

  @override
  Widget build(BuildContext context) {
    return paymentHistoryEntity != null
        ? paymentHistoryEntity?.isLoading ?? false
            ? Center(child: CircularProgressIndicator())
            : Padding(
                padding: const EdgeInsets.all(Constants.kPadding10),
                child: paymentHistoryEntity?.status == kFail
                    ? Center(
                        child: Text(
                          context.collectionCommonLocalization.failureText,
                          style: TextStyle(
                              color: context.getColor(
                                AppColor.primary_disabled_grey,
                              ),
                              fontSize: Constants.kSize16),
                        ),
                      )
                    : SingleChildScrollView(
                        child: Column(
                          children: [
                            SmePaymentHistoryListWidget(
                              paymentHistoryEntity: paymentHistoryEntity,
                            ),
                            //SizedBox(height: Constants.kPadding4),
                          ],
                        ),
                      ),
              )
        : NoDataFoundWidget();
  }
}

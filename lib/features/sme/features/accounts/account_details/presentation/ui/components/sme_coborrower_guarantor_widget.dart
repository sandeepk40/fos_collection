import "package:dls/assets/constants.dart";
import "package:flutter/material.dart";
import "package:fos_collection/features/accounts/account_details/presentation/ui/components/no_data_found_widget.dart";
import "../../../../../../../../core/constants/app_strings.dart";
import "../../../../../../../accounts/account_details/domain/entities/co_borrower_guarantor_entity.dart";
import "../../../../../../../accounts/account_details/domain/entities/guarantor_entity.dart";
import "../../../../../../../accounts/account_details/presentation/ui/components/table_widget.dart";

class SMECoBorrowerGuarantorWidget extends StatelessWidget {
  final List<CoBorrowerEntity>? coBorrowers;
  final List<GuarantorEntity>? guarantors;
  final String? type;

  const SMECoBorrowerGuarantorWidget(
      {super.key, this.coBorrowers, this.guarantors, this.type});

  @override
  Widget build(BuildContext context) {
    return coBorrowerGuarantorListWidget();
  }

  Widget coBorrowerGuarantorListWidget() {
    List<dynamic>? coBorrowerGuarantorList;
    switch (type) {
      case kCoBorrowerTitle:
        coBorrowerGuarantorList = coBorrowers;
        break;
      case kGuarantorTitle:
        coBorrowerGuarantorList = guarantors;
        break;
    }

    return coBorrowerGuarantorList != null ||
            coBorrowerGuarantorList!.isNotEmpty
        ? ListView.builder(
            shrinkWrap: true,
            itemCount: coBorrowerGuarantorList.length,
            itemBuilder: (BuildContext context, int index) {
              return Padding(
                padding: const EdgeInsets.all(Constants.kSize16),
                child: Column(
                  children: [
                    TableWidget(
                        keyValueHash: coBorrowerGuarantorList![index]
                            .getSmeDetails(index + 1)),
                  ],
                ),
              );
            },
          )
        : NoDataFoundWidget();
  }
}

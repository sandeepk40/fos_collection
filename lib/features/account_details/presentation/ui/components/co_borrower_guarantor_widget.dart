import "package:dls/assets/constants.dart";
import "package:flutter/material.dart";
import "package:fos_collection/features/account_details/domain/entities/co_borrower_guarantor_entity.dart";
import "package:fos_collection/features/account_details/domain/entities/guarantor_entity.dart";
import "../../../../../core/constants/app_strings.dart";
import "no_data_found_widget.dart";
import "table_widget.dart" as tableWidget;

class CoBorrowerGuarantorWidget extends StatelessWidget {
  final List<CoBorrowerEntity>? coBorrowers;
  final List<GuarantorEntity>? guarantors;
  final String? type;
  const CoBorrowerGuarantorWidget(
      {super.key, this.coBorrowers, this.guarantors, this.type});

  @override
  Widget build(BuildContext context) {
    return coBorrowerGuarantorListWidget();
  }

  Widget coBorrowerGuarantorListWidget() {
    var coBorrowerGuarantorList;
    switch (type) {
      case kCoBorrowerTitle:
        coBorrowerGuarantorList = coBorrowers;
        break;
      case kGuarantorTitle:
        coBorrowerGuarantorList = guarantors;
        break;
    }

    return coBorrowerGuarantorList != null
        ? ListView.builder(
            shrinkWrap: true,
            itemCount: coBorrowerGuarantorList?.length,
            itemBuilder: (BuildContext context, int index) {
              return Padding(
                padding: const EdgeInsets.all(Constants.kSize16),
                child: Column(
                  children: [
                    tableWidget.TableWidget(
                        keyValueHash:
                            coBorrowerGuarantorList![index].getDetails()),
                  ],
                ),
              );
            },
          )
        : NoDataFoundWidget();
  }
}

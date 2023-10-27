import 'package:dls/assets/constants.dart';
import 'package:flutter/material.dart';
import 'package:fos_collection/features/account_details/domain/entities/co_borrower_guarantor_entity.dart';
import 'package:fos_collection/features/account_details/presentation/ui/components/blue_nudge.dart';
import 'package:fos_collection/features/account_details/presentation/ui/components/table_widget.dart';

class CoBorrowerGuarantorWidget extends StatelessWidget {
  final List<CoBorrowerGuarantorEntity>? coBorrowerGuarantorTableData;
  const CoBorrowerGuarantorWidget(
      {super.key, this.coBorrowerGuarantorTableData});

  @override
  Widget build(BuildContext context) {
    return coBorrowerGuarantorTableData!.isNotEmpty
        ? coBorrowerGuarantorListWidget()
        : noDataFoundWidget();
  }

  Widget coBorrowerGuarantorListWidget() {
    return ListView.builder(
        shrinkWrap: true,
        itemCount: coBorrowerGuarantorTableData?.length,
        itemBuilder: (BuildContext context, int index) {
          return Padding(
            padding: const EdgeInsets.all(Constants.kSize12),
            child: Column(
              children: [
                BlueNudge(
                    description:
                        '${coBorrowerGuarantorTableData![index].title} ${index + 1}'),
                SizedBox(
                  height: Constants.kPadding4,
                ),
                TableWidget(
                    keyValueHash: coBorrowerGuarantorTableData![index]
                        .coBorrowerDetails()),
              ],
            ),
          );
        });
  }

  Widget noDataFoundWidget() {
    return const Center(
      child: Text('No Data Found!'),
    );
  }
}

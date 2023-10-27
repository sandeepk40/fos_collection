import 'package:flutter/material.dart';
import 'package:fos_collection/features/account_details/domain/entities/account_details_entity.dart';
import 'package:fos_collection/features/account_details/presentation/ui/components/borrower_widget.dart';
import 'package:fos_collection/features/account_details/presentation/ui/components/co_borrower_guarantor_widget.dart';
import 'package:fos_collection/features/account_details/presentation/ui/components/tab_widget.dart';

class BorrowerCoBorrowerWidget extends StatefulWidget {
  final AccountDetailsEntity entity;
  const BorrowerCoBorrowerWidget({super.key, required this.entity});

  @override
  State<BorrowerCoBorrowerWidget> createState() =>
      _BorrowerCoBorrowerWidgetState();
}

class _BorrowerCoBorrowerWidgetState extends State<BorrowerCoBorrowerWidget>
    with TickerProviderStateMixin {
  @override
  Widget build(BuildContext context) {
    return TabWidget(
        selectedIndex: 0,
        tabController: TabController(
            length: widget.entity.borrowerCoBorrowerTabs?.length ?? 0,
            vsync: this),
        tabTitles: widget.entity.borrowerCoBorrowerTabs ?? [],
        tabContent: [
          BorrowerWidget(
              borrowerTableData:
                  widget.entity.borrowerDetailsEntity?.borrowerDetails(),
              tableHeading:
                  widget.entity.borrowerDetailsEntity?.borrowerTitle ?? ''),
          CoBorrowerGuarantorWidget(
              coBorrowerGuarantorTableData:
                  widget.entity.coBorrowerEntity ?? []),
          CoBorrowerGuarantorWidget(
              coBorrowerGuarantorTableData:
                  widget.entity.guarantorEntity ?? []),
        ]);
  }
}

import "package:flutter/material.dart";
import "../../../../../../core/constants/app_strings.dart";
import "../../../domain/entities/account_details_entity.dart";
import "borrower_widget.dart";
import "co_borrower_guarantor_widget.dart";
import "tab_widget.dart";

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
                widget.entity.borrowerDetailsEntity?.borrowerTitle ?? "",
            accountDetailsEntity: widget.entity,
          ),
          CoBorrowerGuarantorWidget(
            type: kCoBorrowerTitle,
            coBorrowers: widget.entity.coBorrowerEntity,
          ),
          CoBorrowerGuarantorWidget(
            type: kGuarantorTitle,
            guarantors: widget.entity.guarantorEntity,
          ),
        ]);
  }
}

import "package:flutter/material.dart";
import "package:flutter/widgets.dart";

import "../../../../../../../../core/constants/app_strings.dart";
import "../../../../../../../accounts/account_details/domain/entities/account_details_entity.dart";
import "../../../../../../../accounts/account_details/presentation/ui/components/tab_widget.dart";
import "sme_borrower_widget.dart";
import "sme_coborrower_guarantor_widget.dart";

class SMEBorrowerCoBorrowerWidget extends StatefulWidget {
  final AccountDetailsEntity entity;
  const SMEBorrowerCoBorrowerWidget({super.key, required this.entity});

  @override
  State<SMEBorrowerCoBorrowerWidget> createState() =>
      _SMEBorrowerCoBorrowerWidgetState();
}

class _SMEBorrowerCoBorrowerWidgetState
    extends State<SMEBorrowerCoBorrowerWidget> with TickerProviderStateMixin {
  @override
  Widget build(BuildContext context) {
    return TabWidget(
        selectedIndex: 0,
        tabController: TabController(
            length: widget.entity.borrowerCoBorrowerTabs?.length ?? 0,
            vsync: this),
        tabTitles: widget.entity.borrowerCoBorrowerTabs ?? [],
        tabContent: [
          SMEBorrowerWidget(
            borrowerTableData:
                widget.entity.borrowerDetailsEntity?.smeBorrowerDetails(),
            tableHeading:
                widget.entity.borrowerDetailsEntity?.borrowerTitle ?? "",
            accountDetailsEntity: widget.entity,
          ),
          SMECoBorrowerGuarantorWidget(
            type: kCoBorrowerTitle,
            coBorrowers: widget.entity.coBorrowerEntity,
          ),
          SMECoBorrowerGuarantorWidget(
            type: kGuarantorTitle,
            guarantors: widget.entity.guarantorEntity,
          ),
        ]);
  }
}

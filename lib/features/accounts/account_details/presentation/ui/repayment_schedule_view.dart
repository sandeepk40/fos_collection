import "package:dls/assets/constants.dart";
import "package:dls/assets/f_o_s_icons_icons.dart";
import "package:dls/colors/app_color.dart";
import "package:dls/colors/app_theme_context_extension.dart";
import "package:dls/widgets/appbar/appbar_widget_fullscreen.dart";
import "package:flutter/material.dart";
import "../../../../../core/extensions/collection_localization_extension.dart";
import "../../../../../core/utils/secure_screen_helper.dart";
import "components/table_widget.dart" as table_widget;
import "../../domain/entities/loan_details_entity.dart";
import "components/repayment_schedule_details_widget.dart";

class RepaymentScheduleView extends StatefulWidget {
  final LoanDetailsEntity? loanDetailsEntity;

  const RepaymentScheduleView({super.key, this.loanDetailsEntity});

  @override
  State<StatefulWidget> createState() =>
      RepaymentScheduleViewState(loanDetailsEntity: loanDetailsEntity);
}

class RepaymentScheduleViewState extends State<RepaymentScheduleView> {
  RepaymentScheduleViewState({required this.loanDetailsEntity});

  final LoanDetailsEntity? loanDetailsEntity;

  @override
  void initState() {
    SecureScreenHelper.instance.enable();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.getColor(AppColor.primary_background_white),
      appBar: AppBarFullScreenWidget(
        titleWidget: Text(
          context.allocatedAccountLocalization.repaymentScheduleTitleText,
          style: Theme.of(context).textTheme.titleMedium,
        ),
        centerTitle: false,
        automaticallyImplyLeading: false,
        trailingIcons: <Widget>[],
        leadingIcon: IconButton(
          icon: Icon(
            FOSIcons.back_icon,
            size: Constants.kSize16,
            color: context.getColor(AppColor.primary_dark_grey),
            semanticLabel:
                context.collectionCommonLocalization.backButtonLabelText,
          ),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
      ),
      body: Container(
        child: SingleChildScrollView(
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.all(Constants.kPadding16),
                child: RepaymentScheduleDetailsWidget(
                    keyValueHash:
                        loanDetailsEntity!.getRepaymentScheduleBasicDetails()),
              ),
              Padding(
                padding: const EdgeInsets.all(Constants.kPadding16),
                child: table_widget.TableWidget(
                  keyValueHash:
                      loanDetailsEntity!.getRepaymentScheduleDetails(),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }

  @override
  void dispose() {
    SecureScreenHelper.instance.disable();
    super.dispose();
  }
}

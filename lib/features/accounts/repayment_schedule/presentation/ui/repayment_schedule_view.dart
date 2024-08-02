import "package:dls/assets/app_asset.dart";
import "package:dls/assets/constants.dart";
import "package:dls/assets/f_o_s_icons_icons.dart";
import "package:dls/colors/app_color.dart";
import "package:dls/colors/app_theme_context_extension.dart";
import "package:dls/widgets/appbar/appbar_widget_fullscreen.dart";
import "package:dls/widgets/image_view/image_view_widget.dart";
import "package:flutter/material.dart";
import "package:flutter_bloc/flutter_bloc.dart";
import "../../../../../core/extensions/collection_localization_extension.dart";
import "../../../../../core/utils/secure_screen_helper.dart";
import "../../../account_details/presentation/ui/components/repayment_schedule_details_widget.dart";
import "../../../account_details/presentation/ui/components/table_widget.dart"
    as table_widget;
import "../../data/model/repayment_schedule_request_model.dart";
import "../bloc/repayment_schedule_bloc.dart";

class RepaymentScheduleScreen extends StatelessWidget {
  final String hpaNumber;
  String? instalmentType;
  double? amountFinanced;
  int? tenure;
  double? rate;

  RepaymentScheduleScreen({
    super.key,
    required this.hpaNumber,
    this.amountFinanced,
    this.instalmentType,
    this.rate,
    this.tenure,
  });

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => RepaymentScheduleBloc(),
      child: RepaymentScheduleView(
        hpaNumber: hpaNumber,
        amountFinanced: amountFinanced,
        instalmentType: instalmentType,
        rate: rate,
        tenure: tenure,
      ),
    );
  }
}

class RepaymentScheduleView extends StatefulWidget {
  final String? hpaNumber;
  String? instalmentType;
  double? amountFinanced;
  int? tenure;
  double? rate;

  RepaymentScheduleView({
    super.key,
    required this.hpaNumber,
    this.amountFinanced,
    this.instalmentType,
    this.rate,
    this.tenure,
  });

  @override
  State<StatefulWidget> createState() => RepaymentScheduleViewState();
}

class RepaymentScheduleViewState extends State<RepaymentScheduleView> {
  @override
  void initState() {
    super.initState();
    BlocProvider.of<RepaymentScheduleBloc>(context)
        .add(GetRepaymentScheduleEvent(
      repaymentScheduleRequestModel:
          RepaymentScheduleRequestModel(hpaNumber: widget.hpaNumber ?? ""),
    ));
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
        body: Column(
          children: [
            BlocListener<RepaymentScheduleBloc, RepaymentScheduleDataState>(
              listener: (context, state) {},
              child: BlocBuilder<RepaymentScheduleBloc,
                  RepaymentScheduleDataState>(
                buildWhen: (preState, currentState) {
                  return (currentState.status != null &&
                      (currentState.status ==
                              RepaymentScheduleStatus
                                  .repaymentScheduleAPISuccess ||
                          currentState.status ==
                              RepaymentScheduleStatus.loading ||
                          currentState.status ==
                              RepaymentScheduleStatus.initial ||
                          currentState.status ==
                              RepaymentScheduleStatus
                                  .repaymentScheduleAPIFailure));
                },
                builder: (context, state) {
                  if (state.status == RepaymentScheduleStatus.loading ||
                      state.status == RepaymentScheduleStatus.initial) {
                    return Expanded(
                      child: Container(
                        padding: const EdgeInsets.all(Constants.kSize24),
                        child: Center(
                          child: ImageViewWidget(
                            asset: AppAsset.circular_loader,
                            height: Constants.kSize60,
                            width: Constants.kSize60,
                          ),
                        ),
                      ),
                    );
                  } else if (state.status ==
                      RepaymentScheduleStatus.repaymentScheduleAPIFailure) {
                    return Expanded(
                      child: Center(
                        child: Text(
                          context.collectionCommonLocalization.failureText,
                          style: TextStyle(
                              color: context.getColor(
                                AppColor.primary_disabled_grey,
                              ),
                              fontSize: Constants.kSize16),
                        ),
                      ),
                    );
                  } else if (state.status ==
                      RepaymentScheduleStatus.repaymentScheduleAPISuccess) {
                    return Container(
                      child: SingleChildScrollView(
                        child: Column(
                          children: [
                            Padding(
                              padding:
                                  const EdgeInsets.all(Constants.kPadding16),
                              child: RepaymentScheduleDetailsWidget(
                                  keyValueHash: state
                                      .repaymentScheduleEntityList!
                                      .getRepaymentScheduleBasicDetails(
                                instalmentType: widget.instalmentType,
                                amountFinanced: widget.amountFinanced,
                                tenure: widget.tenure,
                                rate: widget.rate,
                              )),
                            ),
                            Padding(
                              padding:
                                  const EdgeInsets.all(Constants.kPadding16),
                              child: table_widget.TableWidget(
                                keyValueHash: state.repaymentScheduleEntityList!
                                    .getRepaymentScheduleDetails(),
                              ),
                            )
                          ],
                        ),
                      ),
                    );
                  }
                  return SizedBox();
                },
              ),
            ),
          ],
        ));
  }

  @override
  void dispose() {
    SecureScreenHelper.instance.disable();
    super.dispose();
  }
}

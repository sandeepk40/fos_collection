import "package:dls/assets/constants.dart";
import "package:dls/colors/app_color.dart";
import "package:dls/colors/app_theme_context_extension.dart";
import "package:dls/fonts/app_fonts.dart";
import "package:dls/widgets/buttons/filled_buttons/filled_icon_button_widget.dart";
import "package:dls/widgets/steppers/time_line_widget.dart";
import "package:flutter/material.dart";
import "package:flutter/scheduler.dart";
import "package:flutter_bloc/flutter_bloc.dart";
import "package:google_maps_flutter/google_maps_flutter.dart";
import "../../../../../core/extensions/collection_localization_extension.dart";
import "../../../../../core/utils/common_utils.dart";
import "../../../../accounts/allocated_accounts/presentation/ui/components/allocated_account_card.dart";
import "../../../domain/entities/srp_entity.dart";
import "../../bloc/srp_bloc.dart";

class SRPItemBottomSheet extends StatefulWidget {
  int selectedSrpIndex;
  final SRPDetailsEntity srpDetailsEntity;
  final int totalAccounts;
  bool isSwipeUp;
  Function(LatLng) onNavigateTap;

  SRPItemBottomSheet({
    super.key,
    required this.selectedSrpIndex,
    required this.srpDetailsEntity,
    required this.totalAccounts,
    this.isSwipeUp = false,
    required this.onNavigateTap,
  });

  @override
  State<SRPItemBottomSheet> createState() => _SRPItemBottomSheetState();
}

class _SRPItemBottomSheetState extends State<SRPItemBottomSheet> {
  final PageController _pageController = PageController();
  int _activePage = 0;
  ScrollController timeLineScrollController = ScrollController();

  @override
  Widget build(BuildContext context) {
    var size = MediaQuery.of(context).size;
    SchedulerBinding.instance.addPostFrameCallback((_) {
      jumpToSelectedContractIndex();
    });
    return AnimatedPositioned(
      curve: Curves.decelerate,
      duration: const Duration(milliseconds: 400),
      top: !widget.isSwipeUp ? size.height * 0.4 : size.height * 0.84,
      child: GestureDetector(
        onPanEnd: (details) {
          final isSwipeUp = details.velocity.pixelsPerSecond.dy > -100;
          context
              .read<SrpBloc>()
              .add(OnSRPBottomSheetSwipeEvent(isSwipeUp: isSwipeUp));
        },
        child: SafeArea(
          child: SingleChildScrollView(
            child: Container(
              // height: size.height * 0.84,
              width: size.width,
              decoration: BoxDecoration(
                  color: context.getColor(AppColor.primary_white),
                  borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(Constants.kSize20),
                      topRight: Radius.circular(Constants.kSize20))),
              child: Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.symmetric(
                        vertical: Constants.kSize12,
                        horizontal: Constants.kSize80),
                    child: Container(
                      width: Constants.kSize88,
                      height: Constants.kSize4,
                      color: context.getColor(AppColor.primary_light_grey1),
                    ),
                  ),
                  if (!widget.isSwipeUp)
                    Column(
                      children: [
                        Padding(
                          padding:
                              const EdgeInsets.only(left: Constants.kPadding20),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              SizedBox(
                                width: Constants.kSize20,
                                height: Constants.kSize260,
                                child: ListView.builder(
                                  shrinkWrap: true,
                                  controller: timeLineScrollController,
                                  itemCount: widget.totalAccounts + 1,
                                  itemBuilder:
                                      (BuildContext context, int index) {
                                    return SizedBox(
                                      height: Constants.kSize30,
                                      child: TimeLineWidget(
                                        isFirstItem: index == 0,
                                        isLastItem:
                                            index == widget.totalAccounts,
                                        cellTopPadding: Constants.kSize10,
                                        verticalLineColor: context.getColor(
                                            AppColor.primary_dark_grey),
                                        isSelectedIndex:
                                            index == widget.selectedSrpIndex,
                                        icon: index == widget.selectedSrpIndex
                                            ? Container(
                                                height: Constants.kSize20,
                                                width: Constants.kSize20,
                                                decoration: BoxDecoration(
                                                  shape: BoxShape.circle,
                                                  color: context.getColor(AppColor
                                                      .primary_black), // inner circle color
                                                ),
                                                child: Center(
                                                  child: Text(
                                                    "$index",
                                                    style: AppFonts
                                                        .georamaMedium16
                                                        .copyWith(
                                                            fontSize:
                                                                widget.selectedSrpIndex >
                                                                        9
                                                                    ? Constants
                                                                        .kSize10
                                                                    : Constants
                                                                        .kSize15,
                                                            fontWeight:
                                                                FontWeight.w600,
                                                            color: context
                                                                .getColor(AppColor
                                                                    .primary_white)),
                                                  ),
                                                ),
                                              )
                                            : Container(
                                                height: Constants.kSize8,
                                                width: Constants.kSize8,
                                                decoration: BoxDecoration(
                                                  shape: BoxShape.circle,
                                                  color: context.getColor(
                                                    index == 0
                                                        ? AppColor.primary_red
                                                        : AppColor
                                                            .primary_black,
                                                  ), // inner circle color
                                                ),
                                              ),
                                      ),
                                    );
                                  },
                                ),
                              ),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Padding(
                                      padding: const EdgeInsets.only(
                                          left: Constants.kSize20,
                                          top: Constants.kSize6),
                                      child: Text(
                                        context.allocatedAccountLocalization
                                            .yourLocation,
                                        style: AppFonts.georamaSemiBold16,
                                      ),
                                    ),
                                    SizedBox(height: Constants.kSize10),
                                    Container(
                                      height: size.height * 0.27,
                                      child: PageView.builder(
                                        controller: _pageController,
                                        onPageChanged: (int page) {
                                          setState(() {
                                            widget.selectedSrpIndex = widget
                                                    .srpDetailsEntity
                                                    .startIndex +
                                                page;
                                            jumpToSelectedContractIndex();
                                            _activePage = page;
                                          });
                                        },
                                        itemCount: widget
                                                .srpDetailsEntity
                                                .srpAccountsListEntity
                                                ?.length ??
                                            0,
                                        itemBuilder: (context, index) {
                                          if (widget
                                                  .srpDetailsEntity
                                                  .srpAccountsListEntity
                                                  ?.isNotEmpty ==
                                              true) {
                                            SRPAccountsListEntity entity =
                                                widget.srpDetailsEntity
                                                        .srpAccountsListEntity![
                                                    index];
                                            return AllocatedAccountCard(
                                              accountName: entity.accountName,
                                              loanAccountNumber:
                                                  entity.loanAccountNumber,
                                              amount: entity.amount,
                                              currentDemand: CommonUtils
                                                  .formatAmountWithCommas(
                                                      entity.currentDemand ??
                                                          0),
                                              riskType: entity.riskType,
                                              dDate: entity.dDate,
                                              ccReferred: entity.ccReferred,
                                              openingDPD: entity.openingDPD,
                                              currentDPD: entity.currentDPD,
                                              lastEmiDate: entity.lastEmiDate,
                                              caseType: entity.caseType!,
                                              riskRatingText:
                                                  entity.riskRatingText,
                                              riskRatingColor:
                                                  entity.riskRatingColor!,
                                              contactNumberEntity:
                                                  entity.contactNumberList ??
                                                      [],
                                            );
                                          }
                                        },
                                      ),
                                    ),
                                    if ((widget
                                                .srpDetailsEntity
                                                .srpAccountsListEntity
                                                ?.length ??
                                            1) >
                                        1)
                                      Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        children: List<Widget>.generate(
                                            widget
                                                    .srpDetailsEntity
                                                    .srpAccountsListEntity
                                                    ?.length ??
                                                1,
                                            (index) => Padding(
                                                  padding: const EdgeInsets
                                                          .symmetric(
                                                      horizontal:
                                                          Constants.kPadding4),
                                                  child: InkWell(
                                                    onTap: () {
                                                      _pageController.animateToPage(
                                                          index,
                                                          duration:
                                                              const Duration(
                                                                  milliseconds:
                                                                      300),
                                                          curve: Curves.easeIn);
                                                    },
                                                    child: CircleAvatar(
                                                      radius: Constants.kSize4,
                                                      backgroundColor: _activePage ==
                                                              index
                                                          ? context.getColor(
                                                              AppColor
                                                                  .primary_red)
                                                          : context.getColor(
                                                              AppColor
                                                                  .primary_grey),
                                                    ),
                                                  ),
                                                )),
                                      ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.only(
                              left: Constants.kSize20,
                              right: Constants.kSize20,
                              top: Constants.kSize30,
                              bottom: Constants.kSize20),
                          child: FilledIconButtonWidget(
                            height: Constants.kSize40,
                            width: double.infinity,
                            title:
                                context.allocatedAccountLocalization.navigate,
                            onButtonPress: () {
                              widget.onNavigateTap(
                                  widget.srpDetailsEntity.latLng ??
                                      LatLng(0, 0));
                            },
                            iconName: Icons.near_me_outlined,
                          ),
                        ),
                      ],
                    ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  void jumpToSelectedContractIndex() {
    timeLineScrollController
        .jumpTo(widget.selectedSrpIndex * Constants.kSize12);
  }
}

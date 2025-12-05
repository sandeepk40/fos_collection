import "package:dls/assets/app_asset.dart";
import "package:dls/assets/constants.dart";
import "package:dls/fonts/app_fonts.dart";
import "package:dls/widgets/appbar/new_dashboard_appbar_widget.dart";
import "package:flutter/material.dart";
import "package:flutter_bloc/flutter_bloc.dart";
import "../../../../../../../core/components/custom_loading_indicator.dart";
import "../../../../../../../core/constants/app_constants.dart";
import "../../../../../../../core/constants/app_route.dart";
import "../../../../../../../core/extensions/collection_localization_extension.dart";
import "../../../../../../../core/utils/user_session_info.dart";
import "../../../../../../collection_dashboard/data/models/quick_utilities_model.dart";
import "../../../../../../collection_dashboard/domain/entities/collection_summary/collection_summary_activity_type.dart";
import "../../../../../../collection_dashboard/domain/entities/collection_summary/collection_summary_entity.dart";
import "../../../../../../collection_dashboard/domain/entities/collection_summary/collection_summary_type.dart";
import "../../../../../../collection_dashboard/domain/entities/my_task/my_task_entity.dart";
import "../../../../../../collection_dashboard/domain/entities/my_task/my_task_type.dart";
import "../../../../../../collection_dashboard/presentation/ui/widgets/mytasks/home_my_tasks_widget.dart";

import "../../../../../../widgets/custom_dialog_box_widget.dart";
import "../../../../accounts/allocated_accounts/presentation/ui/sme_allocated_accounts_actions.dart";
import "../../../../accounts/allocated_accounts/presentation/ui/sme_allocated_accounts_screen.dart";
import "../../bloc/home/sme_home_bloc.dart";
import "../../bloc/home/sme_home_event.dart";
import "../../bloc/home/sme_home_state.dart";
import "../widgets/sme_home_collection_summery_widget.dart";
import "../widgets/sme_quick_utilities_widget.dart";

class HomeScreen extends StatelessWidget {
  final Function()? onLogout;

  const HomeScreen({super.key, required this.onLogout});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => SmeHomeBloc()..add(GetLandingSmeCollectionsEvent()),
      child: BlocConsumer<SmeHomeBloc, SmeHomeScreenCompletedState>(
          listener: (BuildContext context, SmeHomeScreenCompletedState state) {
        if (state.status == SmeHomeScreenStatus.failure) {
          showFailurePopup(context, state.errorMessage);
        }
      }, builder: (context, state) {
        return Scaffold(
          appBar: NewDashboardAppBar(
            height: Constants.kSize128,
            toggleVisibility: false,
            onPressed: (p0) {},
            selectedToggle: const [true, false],
            userLoggedInName: _getUserFullName(
                UserSessionInfo().loggedInUserName, state.userInfoEntity?.name),
            hasBellIcon: true,
            onlineVisibility: true,
            isOnline: true,
            onLogout: onLogout,
          ),
          body: state.status == SmeHomeScreenStatus.success
              ? SingleChildScrollView(
                  child: Container(
                  width: double.infinity,
                  color: const Color(0xffFAFAFA),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: Constants.kSize18,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const SizedBox(
                          height: Constants.kSize14,
                        ),
                        Text(
                          "SME Collections",
                          style: AppFonts.georamaRegular16.copyWith(
                              fontWeight: FontWeight.w600, fontSize: 18),
                          textAlign: TextAlign.center,
                        ),
                        HomeMyTasksWidget(
                          myTasksEntityList: [
                            MyTaskEntity(
                                taskType: MyTaskType.casesToday,
                                title: "Overall Cases",
                                type: "",
                                value: double.parse(state.smeHomeScreenEntity
                                        ?.smeActivityDetails?.overallCase ??
                                    "0")),
                          ],
                          onItemSelected: (p0) {},
                        ),
                        SmeHomeCollectionSummaryWidget(
                          myCollectionSummary: [
                            CollectionSummaryEntity(
                              type: CollectionSummaryType.mtd,
                              collectionSummaryMetrics: [],
                              activityDetails: [
                                CollectionSummaryActivityEntity(
                                  type: CollectionSummaryActivityType
                                      .customerContacted,
                                  value: state
                                          .smeHomeScreenEntity
                                          ?.smeActivityDetails
                                          ?.customerContacted ??
                                      "0",
                                ),
                                CollectionSummaryActivityEntity(
                                  type: CollectionSummaryActivityType
                                      .customerVisited,
                                  value: state
                                          .smeHomeScreenEntity
                                          ?.smeActivityDetails
                                          ?.customerVisited ??
                                      "0",
                                ),
                                CollectionSummaryActivityEntity(
                                  type: CollectionSummaryActivityType.ptpCount,
                                  value: state.smeHomeScreenEntity
                                          ?.smeActivityDetails?.ptpCount ??
                                      "0",
                                ),
                                CollectionSummaryActivityEntity(
                                  type: CollectionSummaryActivityType
                                      .ptpDuevsBroken,
                                  value: state
                                          .smeHomeScreenEntity
                                          ?.smeActivityDetails
                                          ?.ptpDueVsBroken ??
                                      "0/0",
                                )
                              ],
                            )
                          ],
                          isOnline: false,
                        ),
                        Column(
                          children: [
                            const SizedBox(height: Constants.kSize16),
                            const QuickUtilitiesHeader(),
                            const SizedBox(height: Constants.kSize16),
                            QuickUtilitiesDetails(
                              isSuperVisor: false,
                              isOnline: false,
                              onPressedTile: (menu) {
                                switch (menu) {
                                  case QuickUtilMenu.account:
                                    collectionGlobalNavigatorKey.currentState
                                        ?.push(MaterialPageRoute(
                                            settings: RouteSettings(
                                                name: AppRouteNames
                                                    .allocatedAccountsScreen),
                                            builder: (context) {
                                              return SmeAllocatedAccountsPage(
                                                  allocatedAccountsActions:
                                                      SmeAllocatedAccountsActions());
                                            }));

                                    break;
                                  case QuickUtilMenu.rollRate:
                                    break;
                                  case QuickUtilMenu.calendar:
                                    break;
                                  case QuickUtilMenu.focusCustomer:
                                    break;

                                  case QuickUtilMenu.feTracking:
                                    break;
                                  default:
                                    break;
                                }
                              },
                            ),
                            const SizedBox(height: Constants.kSize16),
                          ],
                        ),
                      ],
                    ),
                  ),
                ))
              : state.status == SmeHomeScreenStatus.loading
                  ? Center(child: CustomLoadingIndicator())
                  : Container(),
        );
      }),
    );
  }

  String _getUserFullName(String? fullName, String? userProfileName) {
    if (userProfileName != null && userProfileName.isNotEmpty) {
      return userProfileName;
    } else {
      return fullName ?? "";
    }
  }

  void showFailurePopup(BuildContext context, String? errorMessage) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return CustomDialogBoxWidget(
          key: ValueKey("k_sme_failure_popup"),
          image: AppAsset.technical_error,
          title: errorMessage ??
              context.collectionCommonLocalization.technicalError,
        );
      },
      barrierDismissible: false,
    );
  }
}

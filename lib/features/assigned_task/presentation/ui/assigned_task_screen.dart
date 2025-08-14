import "package:dls/assets/app_asset.dart";
import "package:dls/assets/constants.dart";
import "package:dls/assets/f_o_s_icons_icons.dart";
import "package:dls/assets/network_call_constants.dart";
import "package:dls/colors/app_color.dart";
import "package:dls/colors/app_theme_context_extension.dart";
import "package:dls/widgets/appbar/appbar_widget_fullscreen.dart";
import "package:dls/widgets/bottom_sheet/address_verification_bottom_sheet_widget.dart";
import "package:dls/widgets/bottom_sheet/bottom_sheet_widget.dart";
import "package:dls/widgets/cards/applications_leads_list_card_widget.dart";
import "package:dls/widgets/cards/deferred_card/kebab_menu_button.dart";
import "package:dls/widgets/dialog_box/dialog_box_widget.dart";
import "package:dls/widgets/image_view/image_view_widget.dart";
import "package:dls/widgets/radiobutton/radio_button_widget.dart";
import "package:flutter/material.dart";
import "package:flutter_bloc/flutter_bloc.dart";
import "package:url_launcher/url_launcher.dart";
import "../../../../core/constants/app_constants.dart";
import "../../../../core/entity/collection_business_route/address_vertification_route_entity.dart";
import "../../../../core/entity/collection_business_route/page_route_entity.dart";
import "../../../../core/extensions/collection_localization_extension.dart";

import "../../../../core/utils/common_utils.dart";
import "../../../../core/utils/user_session_info.dart";
import "../../../common/user/domain/entities/user_info_entity.dart";
import "../bloc/assigned_task_bloc.dart";
import "component/AssignedApplicationListsNoDataWidget.dart";

class AssigendTaskScreen extends StatelessWidget {
  const AssigendTaskScreen({super.key, this.routeBack});
  final void Function({required PageRouteEntity pageRoute})? routeBack;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
        create: (context) => AssigendTaskBloc(),
        child: AssigendTaskView(
          routeBack: routeBack,
        ));
  }
}

class AssigendTaskView extends StatefulWidget {
  final NavigationFrom? navigationFrom;
  final void Function({required PageRouteEntity pageRoute})? routeBack;
  AssigendTaskView({this.navigationFrom, this.routeBack});

  @override
  State<AssigendTaskView> createState() => _AssigendTaskViewState();
}

class _AssigendTaskViewState extends State<AssigendTaskView> {
  @override
  void initState() {
    context.read<AssigendTaskBloc>().add(GetAssignedTaskLeadEvent());
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: const ValueKey("k_assigned_task"),
      appBar: AppBarFullScreenWidget(
        titleWidget: Text(
          "Assigned Task",
          style: Theme.of(context).textTheme.titleMedium,
        ),
        centerTitle: false,
        automaticallyImplyLeading: false,
        trailingIcons: <Widget>[
          Visibility(
            visible: false,
            child: kebabMenuButton(
                key: GlobalKey(),
                popList: [
                  context.collectionCommonLocalization.raiseATicketText,
                  context.allocatedAccountLocalization.addContactNumberText,
                  context.allocatedAccountLocalization.addAddressText
                ],
                onItemSelected: (onItemSelected) {}),
          ),
        ],
        leadingIcon: IconButton(
          icon: Icon(
            FOSIcons.back_icon,
            size: Constants.kSize16,
            color: context.getColor(AppColor.primary_dark_grey),
            semanticLabel: ClaimsConstants.kBackButton,
          ),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
      ),
      // body: Text("data")
      body: BlocConsumer<AssigendTaskBloc, AssigendTaskState>(
        listener: (context, state) {
          if (state.assigendTaskStatus == AssigendTaskStatus.showCustomerData) {
            Navigator.pop(context);
            _showAddressVerificationModal(
                state.allCustomerDetailModal?[0].customerId ?? "",
                state.allCustomerDetailModal ?? [],
                shouldRetry: false);
          }
          if (state.assigendTaskStatus == AssigendTaskStatus.taskLoader) {
            _showPopUp("Please Wait");
          }
          if (state.assigendTaskStatus == AssigendTaskStatus.error) {
            _showPopUp(state.errMsg ?? "");
          }
          if (state.assigendTaskStatus == AssigendTaskStatus.conductNowError) {
            Navigator.pop(context);
            _showPopUp(state.errMsg ?? "");
          }
          if (state.assigendTaskStatus == AssigendTaskStatus.addressVerified) {
            Navigator.pop(context);
            widget.routeBack?.call(
                pageRoute: PageRouteEntity(
                    pageName: "addressVerfication",
                    addressVertificationRouteEntity: AddressVertificationRouteEntity(
                        leadID: state.reassignedAddressVerificationModal?.leadID ??
                            "",
                        userRole: UserRole.collections,
                        applicantId: state.reassignedAddressVerificationModal?.applicantId ??
                            "",
                        customerId: state.reassignedAddressVerificationModal
                            ?.customerDetailModal.customerId,
                        applicationId: state.reassignedAddressVerificationModal?.applicationId ??
                            "",
                        customerDetailModel: state
                            .reassignedAddressVerificationModal
                            ?.customerDetailModal,
                        cpvId: state.reassignedAddressVerificationModal?.cpvId ??
                            "",
                        selectedAddress: state
                            .reassignedAddressVerificationModal
                            ?.selectedAddress,
                        selectedAddressType: state
                            .reassignedAddressVerificationModal
                            ?.selectedAddressType,
                        customerType: state.reassignedAddressVerificationModal?.customerDetailModal.customerType ??
                            CustomerType.Primary)));
          }
        },
        buildWhen: (preState, currentState) {
          return (currentState.assigendTaskStatus != null &&
              (currentState.assigendTaskStatus == AssigendTaskStatus.loading ||
                  currentState.assigendTaskStatus ==
                      AssigendTaskStatus.success ||
                  currentState.assigendTaskStatus ==
                      AssigendTaskStatus.isOffline ||
                  currentState.assigendTaskStatus ==
                      AssigendTaskStatus.failed));
        },
        builder: (context, state) {
          if (state.assigendTaskStatus == AssigendTaskStatus.loading) {
            return Center(
              child: ImageViewWidget(
                asset: AppAsset.circular_loader,
                height: Constants.kSize60,
                width: Constants.kSize60,
              ),
            );
          } else if (state.assigendTaskStatus == AssigendTaskStatus.success &&
              state.filteredLists?.isNotEmpty == true) {
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                SizedBox(height: Constants.kPadding14),
                Expanded(
                  child: ListView.builder(
                    // controller: scrollController,
                    padding: const EdgeInsets.all(Constants.kPadding20),
                    itemCount: state.filteredLists?.length,
                    itemBuilder: (BuildContext context, int index) {
                      return GestureDetector(
                          onTap: () async {
                            context.read<AssigendTaskBloc>().add(
                                GetLeadAddressesEvent(
                                    applicationsViewModel:
                                        state.filteredLists?[index]));
                          },
                          child: Column(
                            children: [
                              ApplicationsLeadsListCardWidget(
                                applicationslistmodel:
                                    state.filteredLists?[index] ??
                                        ApplicationsViewModel(),
                              ),
                            ],
                          ));
                    },
                  ),
                ),
              ],
            );
          } else if (state.assigendTaskStatus == AssigendTaskStatus.isOffline) {
            return AssignedApplicationsListsNoDataWidget(
                state.errMsg ?? "No Internet found");
          } else if (state.assigendTaskStatus == AssigendTaskStatus.failed) {
            return AssignedApplicationsListsNoDataWidget(
                state.errMsg ?? "No Data Found");
          } else if (state.filteredLists?.isEmpty == true) {
            return AssignedApplicationsListsNoDataWidget("No Data Found");
          } else {
            return SizedBox();
          }
        },
      ),
    );
  }

  void _showPopUp(String message) {
    showDialog(
      useRootNavigator: false,
      context: context,
      builder: (BuildContext context) {
        return DialogBoxWidget(
          onCrossButtonPress: () {
            Navigator.pop(context);
          },
          showCrossButton: message == "Please Wait" ? false : true,
          image: message == "Please Wait"
              ? AppAsset.circular_loader
              : AppAsset.technical_error,
          title: message,
          subTitle: RichText(
              textAlign: TextAlign.center,
              text: TextSpan(
                children: [],
              )),
        );
      },
      barrierDismissible: false,
    );
  }

  Future<void> verifyAssignedTaskCustomerAddress(networkCall,
      {List<RadioButtonModal>? addresses,
      List<CustomerDetailModal>? allCustomerDetailModal,
      CustomerDetailModal? customerDetailModal,
      bool? isMandatoryCpv,
      String? selectedAddress,
      AddressesModal? selectedAddressModel}) async {
    context.read<AssigendTaskBloc>().add(verifyAssignedTaskCustomerAddressEvent(
        addresses: addresses,
        allCustomerDetailModal: allCustomerDetailModal,
        customerDetailModal: customerDetailModal,
        isMandatoryCpv: isMandatoryCpv,
        selectedAddress: selectedAddress,
        selectedAddressModel: selectedAddressModel));
  }

  void _showAddressVerificationModal(
      String customerId, List<CustomerDetailModal> allCustomerDetailModal,
      {required bool shouldRetry}) {
    showModalBottomSheet<void>(
      isDismissible: false,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(Constants.kSize12),
        ),
      ),
      context: context,
      builder: (BuildContext context) {
        return BottomSheetWidget(
          content: AddressVerificationWidget(
            customerId: customerId,
            allCustomerDetailModal: allCustomerDetailModal,
            apiCallback: verifyAssignedTaskCustomerAddress,
            isAssignee: true,
            phoneCallback: (phone) async {
              if (phone != null && phone.isNotEmpty) {
                var parsedUrl = Uri.parse(Constants.kPhoneCallAction + phone);
                await launchUrl(parsedUrl);
              }
            },
          ),
        );
      },
    );
  }
}

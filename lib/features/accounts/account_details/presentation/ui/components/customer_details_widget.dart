import "package:dls/assets/constants.dart";
import "package:dls/assets/f_o_s_icons_icons.dart";
import "package:dls/colors/app_color.dart";
import "package:dls/colors/app_theme_context_extension.dart";
import "package:flutter/material.dart";
import "../../../../../../core/collection_enums.dart";
import "../../../../../../core/constants/app_colors.dart";
import "../../../../../../core/constants/app_strings.dart";
import "../../../../../../core/entity/contact_number_entity.dart";
import "../../../../../../core/extensions/collection_localization_extension.dart";
import "../../../../../../core/utils/user_session_info.dart";
import "../../../domain/entities/account_details_alert_entity.dart";
import "../../../domain/entities/account_details_entity.dart";
import "contact_action_item_widget.dart";
import "customer_card_alert_list_item_alert_widget.dart";

class CustomerDetailsWidget extends StatelessWidget {
  final AccountDetailsEntity accountDetailsEntity;
  final String? hpaNumber;
  final String? userName;
  final List<ContactNumberEntity> listContactNumber;
  final Function(ContactActionItemType actionType)? onActionTap;
  final Function(AlertType alertType)? onAlertTap;
  final bool isExpanded;
  final Function() onAlertListToggle;

  const CustomerDetailsWidget(
      {Key? key,
      required this.accountDetailsEntity,
      this.hpaNumber = "",
      this.userName = "",
      required this.listContactNumber,
      this.onActionTap,
      this.onAlertTap,
      this.isExpanded = true,
      required this.onAlertListToggle})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Card(
      clipBehavior: Clip.antiAliasWithSaveLayer,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(Constants.kSize10),
      ),
      color: context
          .getColor(AppColor.primary_white), // Set the card to transparent
      child: Column(
        children: [
          ListTile(
            tileColor: kLightGreyColor,
            leading: const CircleAvatar(child: Icon(Icons.person)),
            title: Text(
              userName?.isNotEmpty ?? false
                  ? userName.toString()
                  : (accountDetailsEntity.borrowerDetailsEntity?.isIndividual ??
                              false
                          ? accountDetailsEntity.borrowerDetailsEntity?.name()
                          : accountDetailsEntity
                              .borrowerDetailsEntity?.entityName) ??
                      "",
              style: Theme.of(context).textTheme.displayLarge?.copyWith(
                  fontWeight: FontWeight.w600,
                  fontSize: Constants.kSize16,
                  color: context.getColor(AppColor.primary_shadow_black)),
            ),
            subtitle: Text(
                "${context.collectionCommonLocalization.hpaText}: $hpaNumber",
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: context.getColor(AppColor.primary_shadow_black))),
          ),
          GridView.count(
            shrinkWrap: true,
            crossAxisCount: 3,
            childAspectRatio: 11 / 9,
            children: List.generate(
                accountDetailsEntity.customerDetailsEntity
                        ?.contactActionItemModelList?.length ??
                    0, (index) {
              return Center(
                child: ContactActionItemWidget(
                  listContactNumber: listContactNumber,
                  hpaNumber: hpaNumber ?? "",
                  contactActionItemType: accountDetailsEntity
                      .customerDetailsEntity
                      ?.contactActionItemModelList![index]
                      .contactActionItemType,
                  isEnable: accountDetailsEntity.customerDetailsEntity
                          ?.contactActionItemModelList![index].isEnabled ??
                      true,
                  iconData: accountDetailsEntity.customerDetailsEntity
                          ?.contactActionItemModelList![index].iconData ??
                      Icons.filter_none,
                  onTap: (contactActionItemType) async {
                    switch (contactActionItemType) {
                      case ContactActionItemType.call:
                        {
                          onActionTap!(ContactActionItemType.call);
                        }
                        break;
                      case ContactActionItemType.whatsApp:
                        {
                          onActionTap!(ContactActionItemType.whatsApp);
                        }
                        break;

                      case ContactActionItemType.sms:
                        {
                          onActionTap!(ContactActionItemType.sms);
                        }
                        break;
                      case ContactActionItemType.location:
                        onActionTap!(ContactActionItemType.location);
                        break;
                      case ContactActionItemType.viewStatCard:
                        onActionTap?.call(ContactActionItemType.viewStatCard);
                        break;
                      case ContactActionItemType.recordPTPMOM:
                        onActionTap!(ContactActionItemType.recordPTPMOM);
                        break;
                      case ContactActionItemType.collectPayment:
                        onActionTap!(ContactActionItemType.collectPayment);
                        break;
                      case ContactActionItemType.paymentLink:
                        onActionTap!(ContactActionItemType.paymentLink);
                        break;
                      default:
                        break;
                    }
                  },
                  label: accountDetailsEntity.customerDetailsEntity
                          ?.contactActionItemModelList![index].label ??
                      "",
                ),
              );
            }),
          ),
          Padding(
            padding: const EdgeInsets.only(
              left: Constants.kPadding16,
              right: Constants.kPadding16,
            ),
            child: ListView.separated(
                shrinkWrap: true,
                itemCount: _getAlertListLength(
                    accountDetailsEntity.alerts, isExpanded),
                itemBuilder: (BuildContext context, int index) {
                  return CustomerCardAlertListItemWidget(
                      alertEntity: accountDetailsEntity.alerts![index],
                      isEnable: isAlertEnable(
                          alertsList: accountDetailsEntity.alerts![index]),
                      showInfoWindow: _showInfo(
                          accountDetailsEntity.alerts![index].alertType),
                      prefixIcon: _prefixIcon(
                          accountDetailsEntity.alerts![index].alertType,
                          accountDetailsEntity.alerts![index].status ?? false),
                      suffixText: _suffixButtonText(accountDetailsEntity.alerts![index].alertType) ,
                      suffixIcon: _suffixIcon(
                          accountDetailsEntity.alerts![index].alertType),
                      onClickAlert: onAlertTap);
                },
                separatorBuilder: (BuildContext context, int index) {
                  return SizedBox(height: Constants.kSize14);
                }),
          ),
          Visibility(
            visible: (accountDetailsEntity.alerts?.length ?? 0) > 1,
            child: Column(
              children: [
                InkWell(
                  onTap: () {
                    onAlertListToggle();
                  },
                  child: Padding(
                    padding:
                        EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
                    child: Text(
                      isExpanded ? "View less" : "View more",
                      style: TextStyle(color: Colors.blue),
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(
            height: Constants.kSize16,
          ),
        ],
      ),
    );
  }

  bool isAlertEnable({required AccountDetailsAlertEntity alertsList}) {
    return (alertsList.alertType == AlertType.linkedLoans &&
            accountDetailsEntity.isUserHasLimitedAccess == true)
        ? false
        : true;
  }

  bool _showInfo(AlertType alertType) {
    return (alertType == AlertType.aicPendingStatus) ||
        (alertType == AlertType.repossessStatus) ||
        (alertType == AlertType.legalInitiated) ||
        (alertType == AlertType.settlement) ||
        (alertType == AlertType.rcUpdateStatus) ||
        (alertType == AlertType.preApprovedSettlement);
  }
  String? _suffixButtonText(AlertType alertType) {
    switch (alertType) {
      case AlertType.rcUpdateStatus:
       return kVehicleRcUpdate;
      case AlertType.nachStatus:
      case AlertType.linkedLoans:
      case AlertType.preApprovedSettlement:
      case AlertType.settlement:
      case AlertType.repossessStatus:
      case AlertType.aicPendingStatus:
      case AlertType.legalInitiated:
      case AlertType.none:
        return null;

    }
  }
  IconData? _prefixIcon(AlertType alertType, bool status) {
    switch (alertType) {
      case AlertType.preApprovedSettlement:
      case AlertType.settlement:
      case AlertType.aicPendingStatus:
        return FOSIcons.info_blue;

      case AlertType.nachStatus:
      case AlertType.legalInitiated:
      case AlertType.repossessStatus:
        return FOSIcons.error_icon;

      case AlertType.linkedLoans:
        return status ? FOSIcons.error_icon : null;
      case AlertType.none:
      case AlertType.rcUpdateStatus:
        return null;
    }
  }

  IconData? _suffixIcon(AlertType alertType) {
    switch (alertType) {
      case AlertType.nachStatus:
      case AlertType.linkedLoans:
        return FOSIcons.arrow_icon;
      case AlertType.rcUpdateStatus:
      case AlertType.preApprovedSettlement:
      case AlertType.settlement:
      case AlertType.repossessStatus:
      case AlertType.aicPendingStatus:
      case AlertType.legalInitiated:
      case AlertType.none:
        return null;
    }
  }

  int _getAlertListLength(
      List<AccountDetailsAlertEntity>? alerts, bool isExpanded) {
    if (alerts != null || alerts?.isNotEmpty == true) {
      return isExpanded ? alerts!.length : 1;
    }
    return 0;
  }
}

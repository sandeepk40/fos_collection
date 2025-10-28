import "package:dls/assets/constants.dart";
import "package:dls/colors/app_color.dart";
import "package:dls/colors/app_theme_context_extension.dart";
import "package:flutter/material.dart";
import "../../../../../../../../core/collection_enums.dart";
import "../../../../../../../../core/constants/app_colors.dart";
import "../../../../../../../../core/extensions/collection_localization_extension.dart";
import "../../../../../../../accounts/account_details/domain/entities/account_details_entity.dart";
import "../../../../../../../accounts/account_details/presentation/ui/components/contact_action_item_widget.dart";

class SmeCustomerDetailsWidget extends StatelessWidget {
  final AccountDetailsEntity accountDetailsEntity;
  final String? hpaNumber;
  final String? userName;
  final Function(ContactActionItemType actionType)? onActionTap;

  const SmeCustomerDetailsWidget({
    Key? key,
    required this.accountDetailsEntity,
    this.hpaNumber = "",
    this.userName = "",
    this.onActionTap,
  }) : super(key: key);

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
                  listContactNumber: [],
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
                        onActionTap!(contactActionItemType!);
                        break;
                      case ContactActionItemType.whatsApp:
                        break;

                      case ContactActionItemType.sms:
                        break;
                      case ContactActionItemType.location:
                        break;
                      case ContactActionItemType.viewStatCard:
                        break;
                      case ContactActionItemType.recordPTPMOM:
                        onActionTap!(contactActionItemType!);
                        break;
                      case ContactActionItemType.collectPayment:
                        break;
                      case ContactActionItemType.paymentLink:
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
          const SizedBox(
            height: Constants.kSize16,
          ),
        ],
      ),
    );
  }
}

import "package:dls/assets/constants.dart";
import "package:dls/colors/app_color.dart";
import "package:dls/colors/app_theme_context_extension.dart";
import "package:flutter/material.dart";
import "../../../../../../core/collection_enums.dart";
import "../../../../../../core/constants/app_colors.dart";
import "../../../../../../core/entity/contact_number_entity.dart";
import "../../../../../../core/extensions/collection_localization_extension.dart";
import "../../../domain/entities/account_details_entity.dart";
import "contact_action_item_widget.dart";

class CustomerDetailsWidget extends StatelessWidget {
  final AccountDetailsEntity accountDetailsEntity;
  final String? hpaNumber;
  final String? userName;
  final List<ContactNumberEntity> listContactNumber;
  final Function(ContactActionItemType actionType)? onActionTap;

  const CustomerDetailsWidget(
      {Key? key,
      required this.accountDetailsEntity,
      this.hpaNumber = "",
      this.userName = "",
      required this.listContactNumber,
      this.onActionTap})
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
              accountDetailsEntity.isOffline ?? false
                  ? userName.toString()
                  : accountDetailsEntity.borrowerDetailsEntity?.isIndividual ??
                          false
                      ? "${accountDetailsEntity.customerDetailsEntity?.name()}"
                      : "${accountDetailsEntity.borrowerDetailsEntity?.entityName}",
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
            crossAxisCount: 4,
            crossAxisSpacing: 2.0,
            mainAxisSpacing: 4.0,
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
                        // TODO: Handle this case.
                        break;
                      case ContactActionItemType.sms:
                        // TODO: Handle this case.
                        break;
                      case ContactActionItemType.location:
                        // TODO: Handle this case.
                        break;
                      case ContactActionItemType.viewStatCard:
                        // TODO: Handle this case.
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
          const SizedBox(
            height: Constants.kSize16,
          ),
        ],
      ),
    );
  }
}

import 'package:dls/assets/constants.dart';
import 'package:dls/colors/app_color.dart';
import 'package:dls/colors/app_theme_context_extension.dart';
import 'package:flutter/material.dart';
import 'package:fos_collection/core/constants/app_colors.dart';
import 'package:fos_collection/features/account_details/domain/entities/account_details_entity.dart';
import 'package:fos_collection/features/account_details/presentation/ui/components/contact_action_item_widget.dart';

class CustomerDetailsWidget extends StatelessWidget {
  final AccountDetailsEntity accountDetailsEntity;
  final String? hpaNumber;
  const CustomerDetailsWidget(
      {Key? key, required this.accountDetailsEntity, this.hpaNumber = ''})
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
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisSize: MainAxisSize.max,
        children: [
          ListTile(
            tileColor: kLightGreyColor,
            leading: const CircleAvatar(child: Icon(Icons.person)),
            title: Text(
              "${accountDetailsEntity.customerDetailsEntity?.name()}",
              style: Theme.of(context).textTheme.displayLarge?.copyWith(
                  fontWeight: FontWeight.w600,
                  fontSize: 16,
                  color: context.getColor(AppColor.primary_shadow_black)),
            ),
            subtitle: Text('HPA: $hpaNumber',
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: context.getColor(AppColor.primary_shadow_black))),
          ),
          SizedBox(
            height: MediaQuery.of(context).size.height * 0.2,
            child: GridView.count(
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
                    onTap: (contactActionItemType) {
                      //TODO: Handle tap event for icon
                    },
                    label: accountDetailsEntity.customerDetailsEntity
                            ?.contactActionItemModelList![index].label ??
                        '',
                  ),
                );
              }),
            ),
          ),
          const SizedBox(
            height: Constants.kSize16,
          ),
        ],
      ),
    );
  }
}

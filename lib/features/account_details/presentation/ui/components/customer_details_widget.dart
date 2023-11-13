<<<<<<< HEAD
import "package:dls/assets/constants.dart";
import "package:dls/colors/app_color.dart";
import "package:dls/colors/app_theme_context_extension.dart";
import "package:flutter/material.dart";
import "package:flutter_bloc/flutter_bloc.dart";
import "package:fos_collection/features/ptp_mom/presentation/ui/record_ptp_mom_screen.dart";
import "../../../../../core/constants/app_colors.dart";
import "../../../../../core/constants/app_strings.dart";
import "../../../../ptp_mom/presentation/bloc/record_ptp_mom_bloc.dart";
import "../../../domain/entities/account_details_entity.dart";
import "../../../domain/entities/borrower_details_entity.dart";
import "borrower_contact_widget.dart";
import "contact_action_item_widget.dart";
//import "package:url_launcher/url_launcher.dart";
=======
import 'package:dls/assets/constants.dart';
import 'package:dls/colors/app_color.dart';
import 'package:dls/colors/app_theme_context_extension.dart';
import 'package:flutter/material.dart';
import 'package:fos_collection/core/collection_enums.dart';
import 'package:fos_collection/core/constants/app_colors.dart';
import 'package:fos_collection/core/constants/app_strings.dart';
import 'package:fos_collection/features/account_details/domain/entities/account_details_entity.dart';
import 'package:fos_collection/features/account_details/domain/entities/borrower_details_entity.dart';
import 'package:fos_collection/features/account_details/presentation/ui/components/borrower_contact_widget.dart';
import 'package:fos_collection/features/account_details/presentation/ui/components/contact_action_item_widget.dart';
import "package:url_launcher/url_launcher.dart";
>>>>>>> 085e7610790029fa35a4206a8a652d54535d439e

class CustomerDetailsWidget extends StatelessWidget {
  final AccountDetailsEntity accountDetailsEntity;
  final String? hpaNumber;

  const CustomerDetailsWidget(
      {Key? key, required this.accountDetailsEntity, this.hpaNumber = ""})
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
              accountDetailsEntity.borrowerDetailsEntity?.isIndividual ?? false
                  ? "${accountDetailsEntity.customerDetailsEntity?.name()}"
                  : "${accountDetailsEntity.borrowerDetailsEntity?.representativeName}",
              style: Theme.of(context).textTheme.displayLarge?.copyWith(
                  fontWeight: FontWeight.w600,
                  fontSize: Constants.kSize16,
                  color: context.getColor(AppColor.primary_shadow_black)),
            ),
            subtitle: Text("$kHpa: $hpaNumber",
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
<<<<<<< HEAD
                  onTap: (contactActionItemType) {
                    if (index == 0 &&
                        checkForSingleContact(
                            accountDetailsEntity.borrowerDetailsEntity)) {
                      var selectedValue;
                      if (accountDetailsEntity
                          .borrowerDetailsEntity!.mobileNumber
                          .toString()
                          .isNotEmpty) {
                        selectedValue = accountDetailsEntity
                            .borrowerDetailsEntity!.mobileNumber
                            .toString();
                      }
                      if (accountDetailsEntity
                          .borrowerDetailsEntity!.altMobileNumber
                          .toString()
                          .isNotEmpty) {
                        selectedValue = accountDetailsEntity
                            .borrowerDetailsEntity!.altMobileNumber
                            .toString();
                      }
                      var parsedUrl = Uri.parse("tel://" + selectedValue);
                      //await launchUrl(parsedUrl); TODO: Resolve the compilation issue
                    } else {
                      performActionOnClick(
                          index, context, accountDetailsEntity);
=======
                  onTap: (contactActionItemType) async {
                    switch (contactActionItemType) {
                      case ContactActionItemType.call:
                        {
                          if (checkForSingleContact(
                              accountDetailsEntity.borrowerDetailsEntity)) {
                            var selectedValue;
                            if (accountDetailsEntity
                                .borrowerDetailsEntity!.mobileNumber
                                .toString()
                                .isNotEmpty) {
                              selectedValue = accountDetailsEntity
                                  .borrowerDetailsEntity!.mobileNumber
                                  .toString();
                            }
                            if (accountDetailsEntity
                                .borrowerDetailsEntity!.altMobileNumber
                                .toString()
                                .isNotEmpty) {
                              selectedValue = accountDetailsEntity
                                  .borrowerDetailsEntity!.altMobileNumber
                                  .toString();
                            }
                            var parsedUrl = Uri.parse(kCallNow + selectedValue);
                            await launchUrl(parsedUrl);
                          } else {
                            performActionOnClick(contactActionItemType!,
                                context, accountDetailsEntity);
                          }
                        }
>>>>>>> 085e7610790029fa35a4206a8a652d54535d439e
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

<<<<<<< HEAD
Future? performActionOnClick(int index, BuildContext context,
    AccountDetailsEntity accountDetailsEntity) {
  switch (index) {
    case 0:
=======
Future? performActionOnClick(ContactActionItemType actionItemType,
    BuildContext context, AccountDetailsEntity accountDetailsEntity) {
  switch (actionItemType) {
    case ContactActionItemType.sms:
    case ContactActionItemType.whatsApp:
    case ContactActionItemType.call:
>>>>>>> 085e7610790029fa35a4206a8a652d54535d439e
      {
        return showModalBottomSheet(
          shape: const RoundedRectangleBorder(
            borderRadius: BorderRadius.only(
                topLeft: Radius.circular(15), topRight: Radius.circular(15)),
          ),
          context: context,
          builder: (context) {
            return BorrowerContactWidget(
<<<<<<< HEAD
                accountDetailsEntity.borrowerDetailsEntity!, index);
          },
        );
      }
    case 5:
      {
        Navigator.push(context, MaterialPageRoute(builder: (context) {
          return BlocProvider(
            create: (context) {
              return RecordPtpMomBloc(
                  accountDetailsEntityObj: accountDetailsEntity);
            },
            child: RecordPtpMomScreen(
              isFromLandingPage: false,
            ),
          );
        }));
        break;
      }
=======
                accountDetailsEntity.borrowerDetailsEntity!, actionItemType);
          },
        );
      }
>>>>>>> 085e7610790029fa35a4206a8a652d54535d439e
    default:
      return null;
  }
}

bool checkForSingleContact(BorrowerDetailsEntity? borrowerDetailsEntity) {
<<<<<<< HEAD
  int isSingleContact = 0;
  if (borrowerDetailsEntity!.mobileNumber.toString().isEmpty) {
    isSingleContact++;
  }
  if (borrowerDetailsEntity.altMobileNumber.toString().isEmpty) {
    isSingleContact++;
  }
  return isSingleContact == 1 ? true : false;
=======
  int contactCount = 0;
  if (borrowerDetailsEntity!.mobileNumber.toString().isEmpty) {
    contactCount++;
  }
  if (borrowerDetailsEntity.altMobileNumber.toString().isEmpty) {
    contactCount++;
  }
  return contactCount == 1 ? true : false;
>>>>>>> 085e7610790029fa35a4206a8a652d54535d439e
}

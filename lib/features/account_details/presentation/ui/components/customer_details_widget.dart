import "dart:io";

import "package:dls/assets/constants.dart";
import "package:dls/colors/app_color.dart";
import "package:dls/colors/app_theme_context_extension.dart";
import "package:flutter/material.dart";
import "package:flutter_bloc/flutter_bloc.dart";
import "package:url_launcher/url_launcher.dart";

import "../../../../../core/collection_enums.dart";
import "../../../../../core/constants/app_colors.dart";
import "../../../../../core/constants/app_constants.dart";
import "../../../../../core/constants/app_strings.dart";
import "../../../domain/entities/account_details_entity.dart";
import "../../../domain/entities/borrower_details_entity.dart";
import "borrower_contact_widget.dart";
import "contact_action_item_widget.dart";
import "../../../../record_ptp/presentation/bloc/record_ptp_bloc.dart";
import "../../../../record_ptp/presentation/ui/record_ptp_screen.dart";
import "../../../../record_ptp/domain/entities/record_ptp_hpa_search_entity.dart";
import "no_data_found_widget.dart";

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
                  onTap: (contactActionItemType) async {
                    switch (contactActionItemType) {
                      case ContactActionItemType.call:
                        {
                          if (checkForSingleContact(
                                  accountDetailsEntity.borrowerDetailsEntity) &&
                              isValidContactNumberExists(
                                  accountDetailsEntity.borrowerDetailsEntity)) {
                            var selectedValue;
                            var item =
                                accountDetailsEntity.borrowerDetailsEntity ??
                                    BorrowerDetailsEntity();
                            if (item?.isIndividual == true) {
                              if (item.mobileNumber.toString().isNotEmpty) {
                                selectedValue = item.mobileNumber.toString();
                              }
                              if (item.altMobileNumber.toString().isNotEmpty) {
                                selectedValue = item.altMobileNumber.toString();
                              }
                            } else {
                              if (item.representativeMobileNo
                                  .toString()
                                  .isNotEmpty) {
                                selectedValue =
                                    item.representativeMobileNo.toString();
                              }
                              if (item.officePhoneNo.toString().isNotEmpty) {
                                selectedValue = item.officePhoneNo.toString();
                              }
                            }
                            var parsedUrl =
                                Uri.parse(kPhoneCallAction + selectedValue);
                            if (!Platform.environment
                                .containsKey('FLUTTER_TEST')) {
                              await launchUrl(parsedUrl);
                            }
                          } else {
                            performActionOnClick(contactActionItemType!,
                                context, accountDetailsEntity);
                          }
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
                        performActionOnClick(contactActionItemType!, context,
                            accountDetailsEntity);
                        break;
                      case ContactActionItemType.collectPayment:
                        // TODO: Handle this case.
                        break;
                      case ContactActionItemType.paymentLink:
                        performActionOnClick(contactActionItemType!, context,
                            accountDetailsEntity);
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

Future<dynamic>? performActionOnClick(ContactActionItemType actionItemType,
    BuildContext context, AccountDetailsEntity accountDetailsEntity) {
  switch (actionItemType) {
    case ContactActionItemType.sms:
    case ContactActionItemType.whatsApp:
    case ContactActionItemType.call:
      {
        return showModalBottomSheet(
          shape: const RoundedRectangleBorder(
            borderRadius: BorderRadius.only(
                topLeft: Radius.circular(15), topRight: Radius.circular(15)),
          ),
          context: context,
          builder: (context) {
            return getCustomerContactDetailWidget(
                accountDetailsEntity?.borrowerDetailsEntity, actionItemType);
          },
        );
      }
    case ContactActionItemType.recordPTPMOM:
      {
        RecordPtpHpaSearchEntity hpaNumberEntity =
            mapToHpaNumberEntity(accountDetailsEntity);
        return collectionGlobalNavigatorKey.currentState
            ?.push(MaterialPageRoute(builder: (context) {
          return BlocProvider(
            create: (context) =>
                RecordPtpBloc(hpaNumberSearchEntity: hpaNumberEntity),
            child: RecordPtpScreen(),
          );
        }));
      }
    case ContactActionItemType.paymentLink:
      {
        RecordPtpHpaSearchEntity hpaNumberEntity =
            mapToHpaNumberEntity(accountDetailsEntity);
        return collectionGlobalNavigatorKey.currentState
            ?.push(MaterialPageRoute(builder: (context) {
          return BlocProvider(
            create: (context) => RecordPtpBloc(
                hpaNumberSearchEntity: hpaNumberEntity,
                isSendPaymentLinkStatus: true),
            child: RecordPtpScreen(),
          );
        }));
      }
    default:
      return null;
  }
}

Widget getCustomerContactDetailWidget(
    BorrowerDetailsEntity? borrowerDetailsEntity,
    ContactActionItemType actionItemType) {
  if (isValidContactNumberExists(borrowerDetailsEntity) &&
      borrowerDetailsEntity != null) {
    return BorrowerContactWidget(borrowerDetailsEntity, actionItemType);
  } else {
    return NoDataFoundWidget();
  }
}

bool isValidContactNumberExists(BorrowerDetailsEntity? borrowerDetailsEntity) {
  return borrowerDetailsEntity?.contactNumbers
          ?.any((element) => element.phoneNumber?.isNotEmpty == true) ==
      true;
}

RecordPtpHpaSearchEntity mapToHpaNumberEntity(
    AccountDetailsEntity accountDetailsEntity) {
  return RecordPtpHpaSearchEntity(
    hpaNumber: accountDetailsEntity.hpaNumber,
    contactNumberEntity:
        accountDetailsEntity.borrowerDetailsEntity?.contactNumbers,
    contactAddressEntity:
        accountDetailsEntity.borrowerDetailsEntity?.contactAddress,
    lineOfBusiness: accountDetailsEntity.loanDetailsEntity?.lineOfBusiness,
    contractStatus: accountDetailsEntity.loanDetailsEntity?.contractStatus,
    repoStatus: accountDetailsEntity.loanDetailsEntity?.repoStatus,
    customerEmail: "",
    //TODO: Need to add here not coming from API
    customerName: accountDetailsEntity.borrowerDetailsEntity?.name(),
    clusterId: accountDetailsEntity.borrowerDetailsEntity?.clusterId,
    legalInitiated: "", //TODO: Need to add here
  );
}

bool checkForSingleContact(BorrowerDetailsEntity? borrowerDetailsEntity) {
  int contactCount = 0;
  if (borrowerDetailsEntity?.isIndividual == true) {
    var mobileNumber = borrowerDetailsEntity?.mobileNumber ?? "";
    var altNumber = borrowerDetailsEntity?.altMobileNumber ?? "";
    if (mobileNumber.isNotEmpty) {
      contactCount++;
    }
    if (altNumber.isNotEmpty) {
      contactCount++;
    }
  } else {
    var mobileNumber = borrowerDetailsEntity?.representativeMobileNo ?? "";
    var altNumber = borrowerDetailsEntity?.officePhoneNo ?? "";
    if (mobileNumber.isNotEmpty) {
      contactCount++;
    }
    if (altNumber.isNotEmpty) {
      contactCount++;
    }
  }
  return contactCount == 1 ? true : false;
}

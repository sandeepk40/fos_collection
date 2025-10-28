import "package:dls/assets/f_o_s_icons_icons.dart";
import "../../../../../core/collection_enums.dart";
import "../../../../../core/constants/app_strings.dart";
import "../../../../../core/utils/user_session_info.dart";
import "../../../../common/user/user_info_imports.dart";
import "contact_action_item_entity.dart";

class CustomerDetailsEntity {
  String? photo;
  String? firstName;
  String? middleName;
  String? lastName;
  String? clusterId;
  List<ContactActionItemEntity>? contactActionItemModelList;

  CustomerDetailsEntity copyWith(
      {List<ContactActionItemEntity>? contactActionItemModelList}) {
    return CustomerDetailsEntity(
        firstName: firstName,
        middleName: middleName,
        lastName: lastName,
        clusterId: clusterId,
        photo: photo,
        contactActionItemModelList:
            contactActionItemModelList ?? this.contactActionItemModelList);
  }

  List<ContactActionItemEntity>? getContactActionItems(
      {bool isOffline = false}) {
    contactActionItemModelList = [
      ContactActionItemEntity(
          iconData: FOSIcons.phone_icon,
          label: kCall,
          contactActionItemType: ContactActionItemType.call),

      /// TODO:
      /// COL-3699 disable Whatsapp & SMS Icon
      // ContactActionItemEntity(
      //     iconData: FOSIcons.whatsapp_icon,
      //     label: kWhatsapp,
      //     //isEnabled: !isOffline,
      //     contactActionItemType: ContactActionItemType.whatsApp),
      // ContactActionItemEntity(
      //     iconData: FOSIcons.sms,
      //     label: kSms,
      //     //isEnabled: !isOffline,
      //     contactActionItemType: ContactActionItemType.sms),
      ContactActionItemEntity(
          iconData: FOSIcons.navigation,
          label: kLocation,
          //isEnabled: !isOffline,
          contactActionItemType: ContactActionItemType.location),
      ContactActionItemEntity(
          iconData: FOSIcons.assignment,
          label: kViewStatCard,
          isEnabled: !isOffline &&
              !UserSessionInfo().userInfoEntity.isUserHasLimitedAccess,
          contactActionItemType: ContactActionItemType.viewStatCard),
      ContactActionItemEntity(
          iconData: FOSIcons.do_insurance_icon,
          label: kRecordPtp,
          contactActionItemType: ContactActionItemType.recordPTPMOM),
      ContactActionItemEntity(
          iconData: FOSIcons.collect_payment,
          label: kCollectPayment,
          contactActionItemType: ContactActionItemType.collectPayment),
      ContactActionItemEntity(
          iconData: FOSIcons.link,
          label: kPaymentLink,
          contactActionItemType: ContactActionItemType.paymentLink),
    ];
    return contactActionItemModelList;
  }

  List<ContactActionItemEntity>? getSmeContactActionItems(
      {bool isOffline = false}) {
    contactActionItemModelList = [
      ContactActionItemEntity(
          iconData: FOSIcons.phone_icon,
          label: kCall,
          contactActionItemType: ContactActionItemType.call),
      ContactActionItemEntity(
          iconData: FOSIcons.navigation,
          label: kLocation,
          isEnabled: false,
          contactActionItemType: ContactActionItemType.location),
      ContactActionItemEntity(
          iconData: FOSIcons.assignment,
          label: kViewStatCard,
          isEnabled: false,
          contactActionItemType: ContactActionItemType.viewStatCard),
      ContactActionItemEntity(
          iconData: FOSIcons.do_insurance_icon,
          label: kRecordPtp,
          contactActionItemType: ContactActionItemType.recordPTPMOM),
      ContactActionItemEntity(
          iconData: FOSIcons.collect_payment,
          label: kCollectPayment,
          isEnabled: false,
          contactActionItemType: ContactActionItemType.collectPayment),
      ContactActionItemEntity(
          iconData: FOSIcons.link,
          label: kPaymentLink,
          isEnabled: false,
          contactActionItemType: ContactActionItemType.paymentLink),
    ];
    return contactActionItemModelList;
  }

  String name() {
    return "$firstName $middleName $lastName";
  }

  CustomerDetailsEntity(
      {this.photo,
      this.firstName,
      this.middleName,
      this.lastName,
      this.clusterId,
      this.contactActionItemModelList});
}

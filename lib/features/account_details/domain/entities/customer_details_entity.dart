import "package:dls/assets/f_o_s_icons_icons.dart";
import "../../../../core/collection_enums.dart";
import "../../../../core/constants/app_strings.dart";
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
          isEnabled: true,
          contactActionItemType: ContactActionItemType.call),
      ContactActionItemEntity(
          iconData: FOSIcons.whatsapp_icon,
          label: kWhatsapp,
          isEnabled: !isOffline,
          contactActionItemType: ContactActionItemType.whatsApp),
      ContactActionItemEntity(
          iconData: FOSIcons.bell_icon, //TODO-FIX sms,
          label: kSms,
          isEnabled: !isOffline,
          contactActionItemType: ContactActionItemType.sms),
      ContactActionItemEntity(
          iconData: FOSIcons.bell_icon, //TODO-FIX navigation,
          label: kLocation,
          isEnabled: !isOffline,
          contactActionItemType: ContactActionItemType.location),
      ContactActionItemEntity(
          iconData: FOSIcons.bell_icon, //TODO-FIX assignment,
          label: kViewStatCard,
          isEnabled: !isOffline,
          contactActionItemType: ContactActionItemType.viewStatCard),
      ContactActionItemEntity(
          iconData: FOSIcons.do_insurance_icon,
          label: kRecordPtp,
          isEnabled: !isOffline,
          contactActionItemType: ContactActionItemType.recordPTPMOM),
      ContactActionItemEntity(
          iconData: FOSIcons.bell_icon, //TODO-FIX collect_payment,
          label: kCollectPayment,
          isEnabled: !isOffline,
          contactActionItemType: ContactActionItemType.collectPayment),
      ContactActionItemEntity(
          iconData: FOSIcons.bell_icon, //<TODO-FIX  link>,
          label: kPaymentLink,
          isEnabled: !isOffline,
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

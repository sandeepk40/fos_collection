import "entities/user_info_entity.dart";

extension UserTypeExtension on UserType {
  UserRole get userStatus {
    switch (this) {
      case UserType.bau:
      case UserType.bcv:
      case UserType.bfe:
      case UserType.blm:
      case UserType.bre:
      case UserType.bso:
      case UserType.bdm:
        return UserRole.businessAndCollections;
      case UserType.csb:
      case UserType.chb:
      case UserType.cas:
      case UserType.cnp:
      case UserType.cbd:
      case UserType.cam:
      case UserType.rpv:
      case UserType.rcv:
      case UserType.rtl:
      case UserType.ccc:
      case UserType.ldl:
      case UserType.lgl:
        return UserRole.collections;
      case UserType.bpl:
      case UserType.b2w:
      case UserType.unavailable:
        return UserRole.noAccess;
      case UserType.cmsmr:
        return UserRole.smeCollections;
      default:
        return UserRole.businessAndCollections;
    }
  }
}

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
      case UserType.cnp:
      case UserType.cbd:
      case UserType.rpv:
        return UserRole.collections;
      case UserType.rcv3:
        return UserRole.collections;
      case UserType.rtl:
        return UserRole.collections;
      case UserType.bpl:
      case UserType.b2w:
        return UserRole.noAccess;
      default:
        return UserRole.businessAndCollections;
    }
  }
}

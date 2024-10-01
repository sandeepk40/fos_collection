import "../../../../../../core/collection_enums.dart";

extension DocSubTypesExtension on DocSubTypes {
  String get subType {
    switch (this) {
      case DocSubTypes.recallNotice:
        return "RECALLNOTICE";
      case DocSubTypes.demandNotice:
        return "DEMANDNOTICE";
      case DocSubTypes.arbNotice:
        return "ARBNOTICE";
    }
  }
}

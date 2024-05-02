import "package:database/collection/data_sync/tables/allocated_account_db.dart";

abstract class GetContactDBRepository {
  AllocatedAccountDB? fetchContactNoForSelectedHPA({required String? hpaNumber});
  Future<bool> updateContactNumber({required AllocatedAccountDB allocatedAccountDB,required ContactNumberListDB contactNumberListDB});
}

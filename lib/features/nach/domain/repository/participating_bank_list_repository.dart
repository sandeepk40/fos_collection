import "package:network/repository/models/result.dart";
import "../entities/participating_banks_entity.dart";

abstract class ParticipatingBankListRepository {
  Future<Result<ParticipatingBankListsEntity>> getParticipatingBankList();
}

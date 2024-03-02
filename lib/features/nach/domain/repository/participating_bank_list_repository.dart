import "package:network/repository/models/result.dart";

abstract class ParticipatingBankListRepository{
  Future<Result<dynamic>> getParticipatingBankList();
}
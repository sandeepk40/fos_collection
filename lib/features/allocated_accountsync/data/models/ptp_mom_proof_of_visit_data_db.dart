import "package:realm/realm.dart";
part "ptp_mom_proof_of_visit_data_db.g.dart";

@RealmModel()
class _ProofOfVisitDataDB {
  @PrimaryKey()
  late String id;

  late String name;
}

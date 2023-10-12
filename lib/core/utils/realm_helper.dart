//
// import 'package:realm/realm.dart' hide User;
//
// class RealmHelper {
//   late Realm _realm;
//   late Configuration _config;
//
//   RealmHelper() {
//     // final List<int> key = List<int>.generate(64, (i) => 1);
//     _config = Configuration.local([
//       // User.schema,
//       // LoanAccount.schema,
//       // DispositionDBModel.schema,
//       // SubDispositionDBModel.schema,
//       // PersonContactedDBModel.schema,
//       // VehicleWithDBModel.schema,
//       // VisitTypeProofDBModel.schema,
//       // PaymentModeDBModel.schema,
//       // TransactionTypeDBModel.schema,
//       // InsuranceTypeDBModel.schema,
//       // BranchDBModel.schema,
//       // BankAccountDBModel.schema,
//       // StatAccountDBModel.schema,
//     ]); // , encryptionKey: key
//   }
//
//   openRealm() {
//     return _realm = Realm(_config);
//   }
//
//   closeRealm() {
//     if (!_realm.isClosed) {
//       _realm.close();
//     }
//   }
// }

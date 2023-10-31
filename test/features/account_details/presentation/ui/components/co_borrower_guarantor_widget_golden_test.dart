import 'dart:collection';
import 'package:dls/theme/app_theme.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fos_collection/features/account_details/domain/entities/borrower_details_entity.dart';
import 'package:fos_collection/features/account_details/domain/entities/co_borrower_guarantor_entity.dart';
import 'package:fos_collection/features/account_details/presentation/ui/components/co_borrower_guarantor_widget.dart';
import 'package:golden_toolkit/golden_toolkit.dart';

void main() {
  var builder;

  setUp(
    () => {builder = GoldenBuilder.grid(columns: 3, widthToHeightRatio: 1)},
  );

  List<CoBorrowerGuarantorEntity> coBorrowerDetails({String title = ''}) {
    List<CoBorrowerGuarantorEntity> coBorrowers = [
      CoBorrowerGuarantorEntity(
        title: title,
        firstName: '',
        middleName: '',
        lastName: '',
        mobileNumber: '',
        currentAddress:
            Address(addressLine1: '', addressLine2: '', city: '', state: ''),
        permanentAddress:
            Address(addressLine1: '', addressLine2: '', city: '', state: ''),
      ),
      CoBorrowerGuarantorEntity(
        title: title,
        firstName: '',
        middleName: '',
        lastName: '',
        mobileNumber: '',
        currentAddress:
            Address(addressLine1: '', addressLine2: '', city: '', state: ''),
        permanentAddress:
            Address(addressLine1: '', addressLine2: '', city: '', state: ''),
      ),
      CoBorrowerGuarantorEntity(
        title: title,
        firstName: '',
        middleName: '',
        lastName: '',
        mobileNumber: '',
        currentAddress:
            Address(addressLine1: '', addressLine2: '', city: '', state: ''),
        permanentAddress:
            Address(addressLine1: '', addressLine2: '', city: '', state: ''),
      ),
    ];
    return coBorrowers;
  }

  testGoldens(
    'Borrower Details',
    (tester) async {
      builder
        ..addScenario(
          'CoBorrowers',
          CoBorrowerGuarantorWidget(
            coBorrowerGuarantorTableData:
                coBorrowerDetails(title: 'CoBorrower'),
          ),
        )
        ..addScenario(
          'Guarantors',
          CoBorrowerGuarantorWidget(
            coBorrowerGuarantorTableData: coBorrowerDetails(title: 'Guarantor'),
          ),
        );
      await tester.pumpWidgetBuilder(builder.build(),
          wrapper: materialAppWrapper(
            theme: AppTheme.lightTheme,
          ));
      await screenMatchesGolden(tester, 'co_borrower_guarantor_golden_test');
    },
  );
}

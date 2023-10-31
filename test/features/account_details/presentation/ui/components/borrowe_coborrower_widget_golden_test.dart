import 'package:dls/theme/app_theme.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fos_collection/features/account_details/domain/entities/account_details_entity.dart';
import 'package:fos_collection/features/account_details/domain/entities/borrower_details_entity.dart';
import 'package:fos_collection/features/account_details/domain/entities/co_borrower_guarantor_entity.dart';
import 'package:fos_collection/features/account_details/presentation/ui/components/borrower_coborrower_widget.dart';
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

  AccountDetailsEntity getAccountDetails(
      {bool isIndividual = false, bool isExpanded = false}) {
    var borrwerEntity;
    if (isIndividual) {
      borrwerEntity = BorrowerDetailsEntity(
          isIndividual: true,
          firstName: '',
          middleName: '',
          lastName: '',
          fatherName: '',
          mobileNumber: '',
          altMobileNumber: '',
          currentAddress:
              Address(addressLine1: '', addressLine2: '', city: '', state: ''),
          permanentAddress:
              Address(addressLine1: '', addressLine2: '', city: '', state: ''),
          officeAddress:
              Address(addressLine1: '', addressLine2: '', city: '', state: ''),
          segment: '',
          segmentSubType: '');
    } else {
      borrwerEntity = BorrowerDetailsEntity(
        isIndividual: false,
        clusterId: '',
        entityName: '',
        constitution: '',
        registeredAddress:
            Address(addressLine1: '', addressLine2: '', city: '', state: ''),
        businessAddress:
            Address(addressLine1: '', addressLine2: '', city: '', state: ''),
        officePhoneNo: '',
        representativeName: '',
        representativeDesignation: '',
        representativeMobileNo: '',
        representativeEmailId: '',
      );
    }

    AccountDetailsEntity entity = AccountDetailsEntity(
        borrowerDetailsEntity: borrwerEntity,
        coBorrowerEntity: coBorrowerDetails(title: 'CoBorrower'),
        guarantorEntity: coBorrowerDetails(title: 'Guarantor'));
    entity = entity.copyWith(
        borrowerCoBorrowerTabs: entity.getBorrowerCoBorrowerTabs(),
        accordionsEntity: entity.getAccordions(isExpanded: isExpanded));
    return entity;
  }

  testGoldens(
    'Borrower CoBorrower',
    (tester) async {
      builder.addScenario(
          'All Accordions',
          BorrowerCoBorrowerWidget(
              entity: getAccountDetails(isExpanded: true)));
      await tester.pumpWidgetBuilder(builder.build(),
          wrapper: materialAppWrapper(
            theme: AppTheme.lightTheme,
          ));
      await screenMatchesGolden(
          tester, 'account_details_accordions_golden_test');
    },
  );
}

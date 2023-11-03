import 'dart:collection';
import 'package:dls/theme/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fos_collection/features/account_details/domain/entities/borrower_details_entity.dart';
import 'package:fos_collection/features/account_details/presentation/ui/components/borrower_widget.dart';
import 'package:golden_toolkit/golden_toolkit.dart';

void main() {
  var builder;

  setUp(
    () => {builder = GoldenBuilder.grid(columns: 2, widthToHeightRatio: 1)},
  );

  LinkedHashMap<String, String>? borrowerDetails({bool isIndividual = false}) {
    var entity;
    if (isIndividual) {
      entity = BorrowerDetailsEntity(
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
      entity = BorrowerDetailsEntity(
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
    return entity.borrowerDetails();
  }

  testGoldens(
    'Borrower Details',
    (tester) async {
      builder
        ..addScenario(
          'Individual',
          Expanded(
            child: BorrowerWidget(
                borrowerTableData: borrowerDetails(isIndividual: true),
                tableHeading: 'Basic Profile'),
          ),
        )
        ..addScenario(
          'Non-Individual',
          Expanded(
            child: BorrowerWidget(
                borrowerTableData: borrowerDetails(isIndividual: false),
                tableHeading: 'Basic Profile'),
          ),
        );
      await tester.pumpWidgetBuilder(builder.build(),
          wrapper: materialAppWrapper(
            theme: AppTheme.lightTheme,
          ));
      await screenMatchesGolden(tester, 'borrower_golden_test');
    },
  );
}

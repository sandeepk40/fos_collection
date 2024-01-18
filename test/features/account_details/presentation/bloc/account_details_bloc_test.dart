import "package:dls/assets/app_asset.dart";
import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/core/collection_enums.dart";
import "package:fos_collection/core/constants/app_strings.dart";
import "package:fos_collection/core/entity/contact_number_entity.dart";
import "package:fos_collection/features/accounts/account_details/data/model/account_details_request_model.dart";
import "package:fos_collection/features/accounts/account_details/data/model/resend_receipt_response_model.dart";
import "package:fos_collection/features/accounts/account_details/domain/entities/account_details_entity.dart";
import "package:fos_collection/features/accounts/account_details/domain/entities/borrower_details_entity.dart";
import "package:fos_collection/features/accounts/account_details/domain/entities/co_borrower_guarantor_entity.dart";
import "package:fos_collection/features/accounts/account_details/domain/entities/contact_address_entity.dart";
import "package:fos_collection/features/accounts/account_details/domain/entities/customer_details_entity.dart";
import "package:fos_collection/features/accounts/account_details/domain/entities/guarantor_entity.dart";
import "package:fos_collection/features/accounts/account_details/domain/entities/payment_history_entity.dart";
import "package:fos_collection/features/accounts/account_details/domain/repositories/account_details_repository.dart";
import "package:fos_collection/features/accounts/account_details/domain/repositories/payment_history_repository.dart";
import "package:fos_collection/features/accounts/account_details/domain/repositories/resend_receipt_repository.dart";
import "package:fos_collection/features/accounts/account_details/presentation/bloc/account_details_bloc.dart";
import "package:fos_collection/features/common/account/domain/repositories/call_status_repository.dart";
import "package:fos_collection/features/common/account/domain/repositories/online_call_repository.dart";
import "package:fos_collection/features/common/user/data/datasource/remote/user_info_api.dart";
import "package:fos_collection/features/common/user/data/repository_impl/user_info_repository_impl.dart";
import "package:fos_collection/features/common/user/domain/entities/user_info_entity.dart";
import "package:fos_collection/features/common/user/domain/repository/user_info_repository.dart";
import "package:fos_collection/features/common/account/domain/repositories/allocated_accounts_repository.dart";

import "package:mocktail/mocktail.dart";
import "package:network/endpoints/common/error_response.dart";
import "package:network/repository/models/result.dart";
import "package:network/utils/connectivity_info.dart";
import "package:realm/realm.dart";

class MockAccountDetailsRepository extends Mock
    implements AccountDetailsRepository {}

class MockPaymentHistoryRepository extends Mock
    implements PaymentHistoryRepository {}

class MockOnlineCallRepository extends Mock implements OnlineCallRepository {}

class MockNetworkConnectivityInfo extends Mock
    implements NetworkConnectivityInfo {}

class MockCallStatusRepository extends Mock implements CallStatusRepository {}

class MockResendReceiptRepository extends Mock
    implements ResendReceiptRepository {}

class MockUserInfoRepository extends Mock implements UserInfoRepository {}

class MockAllocatedAccountsRepository extends Mock
    implements AllocatedAccountsRepository {}

void main() {
  late MockAccountDetailsRepository mockAccountDetailsRepository;
  late MockOnlineCallRepository mockOnlineCallRepository;
  late MockPaymentHistoryRepository mockPaymentHistoryRepository;
  late AccountDetailsBloc accountDetailsBloc;
  late AccountDetailsEntity accountDetailsEntity;
  late MockCallStatusRepository mockCallStatusRepository;
  late MockResendReceiptRepository mockResendReceiptRepository;
  late MockUserInfoRepository mockUserInfoRepository;
  late MockAllocatedAccountsRepository mockAllocatedAccountsRepository;

  AccountDetailsRequestModel accountDetailsRequestModel =
      AccountDetailsRequestModel(hpaNumber: "12345");

  String hpaNo = "12345";
  PaymentHistoryEntity paymentHistoryEntity = PaymentHistoryEntity(
      currentNACHMandateStatus: "Inactive",
      lastReceiptIssuedMobileNo: "9845634567",
      payments: [
        PaymentHistoryItemEntity(
            mobileNo: "9845634567",
            paymentMode: "Cash",
            receiptNo: "1004260261",
            amount: 15000.00,
            paymentDate: "05 Feb 2023"),
        PaymentHistoryItemEntity(
            mobileNo: "9445634564",
            paymentMode: "Cash",
            receiptNo: "1004260262",
            amount: 25000.00,
            paymentDate: "05 Jan 2023")
      ]);

  List<CoBorrowerEntity> coBorrowerDetails({String title = ""}) {
    List<CoBorrowerEntity> coBorrowers = [
      CoBorrowerEntity(
        title: title,
        firstName: "",
        middleName: "",
        lastName: "",
        mobileNumber: "",
        currentAddress: ContactAddressEntity(
            addressLine1: "", addressLine2: "", city: "", state: ""),
        permanentAddress: ContactAddressEntity(
            addressLine1: "", addressLine2: "", city: "", state: ""),
      ),
      CoBorrowerEntity(
        title: title,
        firstName: "",
        middleName: "",
        lastName: "",
        mobileNumber: "",
        currentAddress: ContactAddressEntity(
            addressLine1: "", addressLine2: "", city: "", state: ""),
        permanentAddress: ContactAddressEntity(
            addressLine1: "", addressLine2: "", city: "", state: ""),
      ),
      CoBorrowerEntity(
        title: title,
        firstName: "",
        middleName: "",
        lastName: "",
        mobileNumber: "",
        currentAddress: ContactAddressEntity(
            addressLine1: "", addressLine2: "", city: "", state: ""),
        permanentAddress: ContactAddressEntity(
            addressLine1: "", addressLine2: "", city: "", state: ""),
      ),
    ];
    return coBorrowers;
  }

  List<ContactNumberEntity> listContactNumberEntity = [
    ContactNumberEntity(
        id: 650,
        isContactNumberValid: false,
        phoneNumber: "8057575453",
        type: "PRIMARYMOBILENO"),
    ContactNumberEntity(
        id: 2044,
        isContactNumberValid: false,
        phoneNumber: "8095770008",
        type: "ALTERNATEMOBILENO")
  ];

  List<GuarantorEntity> guarantorDetails({String title = ""}) {
    List<GuarantorEntity> guarantor = [
      GuarantorEntity(
        title: title,
        firstName: "",
        middleName: "",
        lastName: "",
        mobileNumber: "",
        currentAddress: ContactAddressEntity(
            addressLine1: "", addressLine2: "", city: "", state: ""),
        permanentAddress: ContactAddressEntity(
            addressLine1: "", addressLine2: "", city: "", state: ""),
      ),
      GuarantorEntity(
        title: title,
        firstName: "",
        middleName: "",
        lastName: "",
        mobileNumber: "",
        currentAddress: ContactAddressEntity(
            addressLine1: "", addressLine2: "", city: "", state: ""),
        permanentAddress: ContactAddressEntity(
            addressLine1: "", addressLine2: "", city: "", state: ""),
      ),
      GuarantorEntity(
        title: title,
        firstName: "",
        middleName: "",
        lastName: "",
        mobileNumber: "",
        currentAddress: ContactAddressEntity(
            addressLine1: "", addressLine2: "", city: "", state: ""),
        permanentAddress: ContactAddressEntity(
            addressLine1: "", addressLine2: "", city: "", state: ""),
      ),
    ];
    return guarantor;
  }

  AccountDetailsEntity getAccountDetails(
      {bool isIndividual = false, bool isExpanded = false}) {
    BorrowerDetailsEntity borrowerEntity;
    if (isIndividual) {
      borrowerEntity = BorrowerDetailsEntity(
          borrowerTitle: "Basic Profile",
          isIndividual: true,
          firstName: "",
          middleName: "",
          lastName: "",
          fatherName: "",
          mobileNumber: "",
          altMobileNumber: "",
          currentAddress: ContactAddressEntity(
              addressLine1: "", addressLine2: "", city: "", state: ""),
          permanentAddress: ContactAddressEntity(
              addressLine1: "", addressLine2: "", city: "", state: ""),
          officeAddress: ContactAddressEntity(
              addressLine1: "", addressLine2: "", city: "", state: ""),
          segment: "",
          segmentSubType: "");
    } else {
      borrowerEntity = BorrowerDetailsEntity(
        borrowerTitle: "Basic Profile",
        clusterId: "",
        entityName: "",
        constitution: "",
        registeredAddress: ContactAddressEntity(
            addressLine1: "", addressLine2: "", city: "", state: ""),
        businessAddress: ContactAddressEntity(
            addressLine1: "", addressLine2: "", city: "", state: ""),
        officePhoneNo: "",
        representativeName: "",
        representativeDesignation: "",
        representativeMobileNo: "",
        representativeEmailId: "",
      );
    }

    AccountDetailsEntity entity = AccountDetailsEntity(
        borrowerDetailsEntity: borrowerEntity,
        coBorrowerEntity: coBorrowerDetails(title: "CoBorrower"),
        guarantorEntity: guarantorDetails(title: "Guarantor"));
    CustomerDetailsEntity customerDetailsEntity = CustomerDetailsEntity();
    customerDetailsEntity = customerDetailsEntity.copyWith(
        contactActionItemModelList:
            customerDetailsEntity.getContactActionItems());
    entity = entity.copyWith(
        isOffline: false,
        customerDetailsEntity: customerDetailsEntity,
        borrowerCoBorrowerTabs: entity.getBorrowerCoBorrowerTabs(),
        accordionsEntity: entity.getAccordions(),
        paymentHistoryEntity: paymentHistoryEntity);
    return entity;
  }

  setUp(() {
    mockAccountDetailsRepository = MockAccountDetailsRepository();
    mockPaymentHistoryRepository = MockPaymentHistoryRepository();
    mockOnlineCallRepository = MockOnlineCallRepository();
    mockCallStatusRepository = MockCallStatusRepository();
    mockResendReceiptRepository = MockResendReceiptRepository();
    mockUserInfoRepository = MockUserInfoRepository();
    mockAllocatedAccountsRepository = MockAllocatedAccountsRepository();

    accountDetailsBloc = AccountDetailsBloc(
        accountDetailsRepo: mockAccountDetailsRepository,
        onlineCallRepo: mockOnlineCallRepository,
        paymentHistoryRepo: mockPaymentHistoryRepository,
        callStatusRepository: mockCallStatusRepository,
        resendReceiptRepo: mockResendReceiptRepository,
        userInfoRepo: mockUserInfoRepository,
        allocatedAccountsRepository: mockAllocatedAccountsRepository);
    accountDetailsEntity = getAccountDetails();
    accountDetailsEntity = accountDetailsEntity.copyWith(
        accordionsEntity: accountDetailsEntity.getAccordions());
  });

  tearDown(() {
    accountDetailsBloc.close();
  });

  group("AccountDetailsBloc", () {
    test("Verify when GetAccountDetailsEvent is added", () async {
      when(() => mockAccountDetailsRepository.fetchAccountDetails(
              accountDetailsRequestModel: accountDetailsRequestModel))
          .thenAnswer((_) => Future.value(
                Success(accountDetailsEntity),
              ));
      accountDetailsBloc.add(GetAccountDetailsEvent(
          accountDetailsRequestModel: accountDetailsRequestModel));
      await untilCalled(() => mockAccountDetailsRepository.fetchAccountDetails(
          accountDetailsRequestModel: accountDetailsRequestModel));
      verify(() => mockAccountDetailsRepository.fetchAccountDetails(
          accountDetailsRequestModel: accountDetailsRequestModel));
    });

    test("emits AccountDetailsDataState when GetAccountDetailsEvent is added",
        () async {
      when(() => mockAccountDetailsRepository.fetchAccountDetails(
              accountDetailsRequestModel: accountDetailsRequestModel))
          .thenAnswer((_) => Future.value(
                Success(accountDetailsEntity),
              ));
      accountDetailsBloc.add(GetAccountDetailsEvent(
          accountDetailsRequestModel: accountDetailsRequestModel));
      final expectedStates = [
        AccountDetailsDataState(
          status: AccountDetailStatus.loading,
        ),
        AccountDetailsDataState(
            status: AccountDetailStatus.accountDetailsSuccess,
            accountDetailsEntity: accountDetailsEntity),
      ];
      expectLater(accountDetailsBloc.stream, emitsInOrder(expectedStates));
    });

    test("emits AccountDetailsDataState when GetAccountDetailsEvent is added",
        () async {
      when(() => mockAccountDetailsRepository.fetchAccountDetails(
              accountDetailsRequestModel: accountDetailsRequestModel))
          .thenAnswer((_) => Future.value(
                Fail(ErrorResponse("failure", [""])),
              ));

      accountDetailsBloc.add(GetAccountDetailsEvent(
          accountDetailsRequestModel: accountDetailsRequestModel));
      final expectedStates = [
        AccountDetailsDataState(
          status: AccountDetailStatus.loading,
        ),
        AccountDetailsDataState(
            errorMessage: "",
            status: AccountDetailStatus.accountDetailsFailure),
      ];
      expectLater(accountDetailsBloc.stream, emitsInOrder(expectedStates));
    });

    test(
        "emits AccountDetailsDataState when AccountAccordionExpandEvent "
        " with is Expanded true is added", () async {
      accountDetailsEntity.accordionsEntity![0] =
          accountDetailsEntity.accordionsEntity![0].copyWith(isExpanded: true);
      accountDetailsBloc.accountDetailsEntity = accountDetailsEntity;
      accountDetailsBloc.add(const AccountAccordionExpandEvent(
          isExpanded: true,
          accordionIndex: 0,
          accordionType: AccAccordionType.borrowerDetails));

      final expectedStates = [
        AccountDetailsDataState(
            status: AccountDetailStatus.accountDetailsSuccess,
            accountDetailsEntity: accountDetailsEntity),
      ];
      expectLater(accountDetailsBloc.stream, emitsInOrder(expectedStates));
    });

    test(
        "emits AccountDetailsDataState when AccountAccordionExpandEvent "
        " with is Expanded false is added", () {
      accountDetailsEntity.accordionsEntity![0] =
          accountDetailsEntity.accordionsEntity![0].copyWith(isExpanded: false);
      accountDetailsBloc.accountDetailsEntity = accountDetailsEntity;
      accountDetailsBloc.add(const AccountAccordionExpandEvent(
          isExpanded: false,
          accordionIndex: 0,
          accordionType: AccAccordionType.borrowerDetails));
      final expectedStates = [
        AccountDetailsDataState(
            status: AccountDetailStatus.accountDetailsSuccess,
            accountDetailsEntity: accountDetailsEntity),
      ];
      expectLater(accountDetailsBloc.stream, emitsInOrder(expectedStates));
    });

    test(
        "emits AccountDetailsDataState when AccountAccordionExpandEvent "
        "with is Expanded true and AccAccordionType paymentHistory is added "
        "with fetchPaymentHistory success response", () async {
      accountDetailsEntity.accordionsEntity![5] =
          accountDetailsEntity.accordionsEntity![5].copyWith(isExpanded: true);
      accountDetailsBloc.accountDetailsEntity = accountDetailsEntity;
      accountDetailsBloc.hpaNumber = hpaNo;
      accountDetailsBloc.add(const AccountAccordionExpandEvent(
          isExpanded: true,
          accordionIndex: 5,
          accordionType: AccAccordionType.paymentHistory));
      accountDetailsBloc.accountDetailsEntity?.paymentHistoryEntity = null;
      var paymentHistoryEnty = paymentHistoryEntity.copyWith(isLoading: false);
      when(() => mockPaymentHistoryRepository
              .fetchPaymentHistory(hpaNumber: hpaNo))
          .thenAnswer((_) => Future.value(
                Success(paymentHistoryEnty),
              ));
      accountDetailsEntity = accountDetailsEntity.copyWith(
          paymentHistoryEntity: PaymentHistoryEntity(isLoading: true));
      when(() => mockUserInfoRepository.getUserInfo())
          .thenAnswer((_) => Future.value(UserInfoEntity()));
      final expectedStates = [
        AccountDetailsDataState(
            status: AccountDetailStatus.accountDetailsSuccess,
            accountDetailsEntity: accountDetailsEntity),
      ];
      expectLater(accountDetailsBloc.stream, emitsInOrder(expectedStates));
    });

    test(
        "emits AccountDetailsDataState when AccountAccordionExpandEvent "
        "with is Expanded true and AccAccordionType paymentHistory is added "
        "with fetchPaymentHistory failure response", () async {
      accountDetailsEntity.accordionsEntity![5] =
          accountDetailsEntity.accordionsEntity![5].copyWith(isExpanded: true);
      accountDetailsBloc.accountDetailsEntity = accountDetailsEntity;
      accountDetailsBloc.hpaNumber = hpaNo;
      accountDetailsBloc.add(const AccountAccordionExpandEvent(
          isExpanded: true,
          accordionIndex: 5,
          accordionType: AccAccordionType.paymentHistory));
      accountDetailsBloc.accountDetailsEntity?.paymentHistoryEntity = null;
      when(() => mockPaymentHistoryRepository
              .fetchPaymentHistory(hpaNumber: hpaNo))
          .thenAnswer((_) => Future.value(
                Fail(ErrorResponse("", [""])),
              ));
      when(() => mockUserInfoRepository.getUserInfo())
          .thenAnswer((_) => Future.value(UserInfoEntity()));
      accountDetailsEntity = accountDetailsEntity.copyWith(
          paymentHistoryEntity: PaymentHistoryEntity(isLoading: true));
      var failureEntity = PaymentHistoryEntity(status: kFail);
      var accDetailsEntity =
          accountDetailsEntity.copyWith(paymentHistoryEntity: failureEntity);
      final expectedStates = [
        AccountDetailsDataState(
            status: AccountDetailStatus.accountDetailsSuccess,
            accountDetailsEntity: accountDetailsEntity),
        AccountDetailsDataState(
            status: AccountDetailStatus.accountDetailsSuccess,
            accountDetailsEntity: accDetailsEntity),
      ];
      expectLater(accountDetailsBloc.stream, emitsInOrder(expectedStates));
    });

    test(
        "emits AccountDetailsDataState when ResendReceiptEvent is added"
        "with resend receipt success response", () async {
      accountDetailsBloc.accountDetailsEntity = accountDetailsEntity;
      accountDetailsBloc.hpaNumber = hpaNo;
      accountDetailsBloc.customerEmail = "test@testmail.com";
      var paymentItemEntity = PaymentHistoryItemEntity(
          mobileNo: "9845634567",
          paymentMode: "Cash",
          receiptNo: "1004260261",
          amount: 15000.00,
          paymentDate: "2024-01-09");
      when(() => mockResendReceiptRepository.resendReceipt(
              hpaNumber: hpaNo,
              receiptEmail: accountDetailsBloc.customerEmail,
              paymentItemEntity: paymentItemEntity))
          .thenAnswer((_) => Future.value(Success(true)));
      accountDetailsBloc
          .add(ResendReceiptEvent(paymentHistoryItemEntity: paymentItemEntity));
      final expectedStates = [
        AccountDetailsDataState(
            accountDetailsEntity: accountDetailsEntity,
            status: AccountDetailStatus.resendReceiptLoading),
        AccountDetailsDataState(
            accountDetailsEntity: accountDetailsEntity,
            status: AccountDetailStatus.resendReceiptSuccess,
            accountDetailsAlert: AccountDetailsAlert(
                image: AppAsset.document_success,
                title: kResendReceiptSuccess,
                description: kResendReceiptSuccessMsg ?? "")),
      ];
      expectLater(accountDetailsBloc.stream, emitsInOrder(expectedStates));
    });

    test(
        "emits AccountDetailsDataState when ResendReceiptEvent is added"
        "with resend receipt success response", () async {
      accountDetailsBloc.accountDetailsEntity = accountDetailsEntity;
      accountDetailsBloc.hpaNumber = hpaNo;
      accountDetailsBloc.customerEmail = "test@testmail.com";
      var paymentItemEntity = PaymentHistoryItemEntity(
          mobileNo: "9845634567",
          paymentMode: "Cash",
          receiptNo: "1004260261",
          amount: 15000.00,
          paymentDate: "2024-01-09");
      when(() => mockResendReceiptRepository.resendReceipt(
              hpaNumber: hpaNo,
              receiptEmail: accountDetailsBloc.customerEmail,
              paymentItemEntity: paymentItemEntity))
          .thenAnswer((_) => Future.value(Fail(ErrorResponse("", []))));
      accountDetailsBloc
          .add(ResendReceiptEvent(paymentHistoryItemEntity: paymentItemEntity));
      final expectedStates = [
        AccountDetailsDataState(
            accountDetailsEntity: accountDetailsEntity,
            status: AccountDetailStatus.resendReceiptLoading),
        AccountDetailsDataState(
            accountDetailsEntity: accountDetailsEntity,
            status: AccountDetailStatus.resendReceiptFailure,
            accountDetailsAlert: AccountDetailsAlert(
                image: AppAsset.document_failed,
                title: kResendReceiptFailed,
                description: "")),
      ];
      expectLater(accountDetailsBloc.stream, emitsInOrder(expectedStates));
    });
  });
}

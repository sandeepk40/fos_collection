import "dart:convert";
import "dart:io";
import "package:database/master/tables/bank_master.dart";
import "package:flutter/cupertino.dart";
import "package:flutter_bloc/flutter_bloc.dart";
import "package:network/repository/models/result.dart";
import "package:network/utils/connectivity_info.dart";
import "package:path_provider/path_provider.dart";
import "../../../common/user/user_info_imports.dart";
import "../../../nach/presentation/bloc/select_bank_account_event.dart";
import "../../../nach/presentation/bloc/select_bank_account_state.dart";
import "../../data/data_source/penny_drop_api.dart";
import "../../data/repository_impl/add_bank_account_repository_impl.dart";
import "../../data/repository_impl/bank_accounts_repository_impl.dart";
import "../../data/repository_impl/participating_bank_list_repository_impl.dart";
import "../../data/repository_impl/penny_drop_repository_impl.dart";
import "../../domain/entities/add_bank_account_entity.dart";
import "../../domain/entities/participating_banks_entity.dart";
import "../../domain/entities/select_bank_account_entity.dart";
import "../../domain/entities/verify_account_status_request_entity.dart";
import "../../domain/entities/verify_account_status_response_entity.dart";
import "../../domain/repository/add_bank_account_repository.dart";
import "../../domain/repository/bank_accounts_repository.dart";
import "../../domain/repository/participating_bank_list_repository.dart";
import "../../domain/repository/penny_drop_repository.dart";
import "../../nach_constants.dart";
import "package:collection/collection.dart";

class SelectBankAccountBloc
    extends Bloc<SelectBankAccountEvent, SelectBankAccountState> {
  late BankAccountsRepository bankAccountsRepository;
  late AddBankAccountRepository addBankAccountRepository;
  late ParticipatingBankListRepository participatingBankListRepository;
  AddBankAccountEntity? addBankAccountEntity;
  late PennyDropRepository pennyDropRepository;
  int counter = 0;

  SelectBankAccountBloc(
      {BankAccountsRepository? bankAccountsRepository,
      AddBankAccountRepository? addBankAccountRepository,
      PennyDropRepository? pennyDropRepository,
      ParticipatingBankListRepository? participatingBankListRepository})
      : super(SelectBankAccountState(status: SelectBankAccountStatus.initial)) {
    this.bankAccountsRepository = bankAccountsRepository ??
        BankDetailsRepositoryImpl(networkInfo: NetworkConnectivityInfo());
    this.addBankAccountRepository = addBankAccountRepository ??
        AddBankAccountRepositoryImpl(networkInfo: NetworkConnectivityInfo());
    this.participatingBankListRepository = participatingBankListRepository ??
        ParticipatingBankListRepositoryImpl(
          networkInfo: NetworkConnectivityInfo(),
        );
    this.pennyDropRepository = pennyDropRepository ??
        PennyDropRepositoryImpl(
            networkInfo: NetworkConnectivityInfo(),
            pennyDropApi: PennyDropApi(CollectionNetworkClient().dio));
    addBankAccountEntity = AddBankAccountEntity();
    on<SelectBankAccountInitialEvent>(_getBankAccountsList);
    on<OnChangeSelectBankAccountEvent>(_getSelectedAccount);
    on<SelectTypeOfCustomerEvent>(_getAccountHolderName);
    on<ClearDropDownValuesEvent>(_clearDropDownValues);
    on<ValidateAccountNumberEvent>(_validateAccountNumber);
    on<SelectTypeOfAccountEvent>(_onAccountTypeChange);
    on<ValidateIFSCCodeEvent>(_validateIFSCCode);
    on<OnChangeIFSCCodeEvent>(_onIFSCCodeChange);
    on<SaveBankAccountEvent>(_saveBankAccount);
    on<GetParticipatingBankListEvent>(_getParticipatingBankList);
    on<ProceedButtonEvent>(_proceedButtonAction);
    on<EditBankAccountEvent>(_editBankAccount);
  }

  void handleFailure(Emitter<SelectBankAccountState> emit, Fail failure,
      SelectBankAccountStatus status) {
    emit(state.copyWith(
        errorMessage: failure.errorMessage ?? "", status: status));
  }

  Future<void> _getSelectedAccount(OnChangeSelectBankAccountEvent event,
      Emitter<SelectBankAccountState> emit) async {
    emit(state.copyWith(
        selectedAccount: event.selectedAccount,
        selectAccountIndex: event.selectAccountIndex,
        selectBankAccountListEntity: state.selectBankAccountListEntity,
        status: SelectBankAccountStatus.success));
  }

  Future<void> _getAccountHolderName(SelectTypeOfCustomerEvent event,
      Emitter<SelectBankAccountState> emit) async {
    addBankAccountEntity?.accountHolderName =
        event.borrowerCoBorrowersMap?[event.customerType];
    addBankAccountEntity?.customerType = event.customerType;
    emit(state.copyWith(
        isSubmittable: addBankAccountEntity?.isAllInputValid(),
        customerType: event.customerType,
        accountName: event.borrowerCoBorrowersMap?[event.customerType],
        status: SelectBankAccountStatus.showAddAccountBottomSheet));
  }

  Future<void> _proceedButtonAction(
      ProceedButtonEvent event, Emitter<SelectBankAccountState> emit) async {
    if (event.isPennyDropCompleted) {
      VerifyBankAccountStatusResponseEntity responseEntity =
          VerifyBankAccountStatusResponseEntity();
      responseEntity.accountName =
          event.selectBankAccountEntity.accountHolderName;
      responseEntity.accountNumber =
          event.selectBankAccountEntity.accountNumber;
      responseEntity.statusAsPerSource = NACHConstants.kValid;
      responseEntity.score = NACHConstants.kPennyDropSuccessScore;
      responseEntity.result = true;
      emit(state.copyWith(
          key: ValueKey(counter++),
          nameMatchResponseEntity: responseEntity,
          status: SelectBankAccountStatus.pennyDropAlreadyCompleted));
    } else {
      emit(state.copyWith(
          status: SelectBankAccountStatus.pennyDropDialogLoading));

      VerifyAccountStatusRequestEntity requestEntity =
          VerifyAccountStatusRequestEntity(
        accountNumber: event.selectBankAccountEntity.accountNumber,
        accountHolderName: event.selectBankAccountEntity.accountHolderName,
        ifscCode: event.selectBankAccountEntity.ifscCode,
        type: state.isIndividual
            ? NACHConstants.kIndividualValue
            : NACHConstants.kNonIndividualValue,
        loanAccountNumber: state.hpaNumber,
      );

      final Result<VerifyBankAccountStatusResponseEntity> result =
          await pennyDropRepository.verifyBankAccountStatus(
              requestEntity: requestEntity);
      if (result is Success<VerifyBankAccountStatusResponseEntity>) {
        emit(state.copyWith(
            nameMatchResponseEntity: result.data,
            status: SelectBankAccountStatus.pennyDropNameMatchSuccess));
      } else if (result is Fail) {
        int count = state.tryAgainButtonCount;
        if (event.isTryAgain) {
          count += 1;
        }
        emit(state.copyWith(
            status: SelectBankAccountStatus.pennyDropFailure,
            tryAgainButtonCount: count));
      }
    }
  }

  Future<void> _getBankAccountsList(SelectBankAccountInitialEvent event,
      Emitter<SelectBankAccountState> emit) async {
    emit(state.copyWith(status: SelectBankAccountStatus.loading));
    addBankAccountEntity?.hpaNo = event.hpaNumber;
    final Result<SelectBankAccountListEntity> result =
        await bankAccountsRepository.fetchBankAccountsData(event.hpaNumber);
    if (result is Success<SelectBankAccountListEntity>) {
      var list = result.data.accountList
          .firstWhereOrNull((element) => element.isRegistered == true);
      list?.customerType = "${list.customerType}${NACHConstants.kDefaultText}";
      emit(state.copyWith(
          hpaNumber: event.hpaNumber,
          isIndividual: event.isIndividual,
          borrowerCoBorrowersMap: event.borrowerCoBorrowersMap,
          selectedAccount: result.data.accountList.isNotEmpty &&
                  result.data.accountList.first.isRegistered == true
              ? result.data.accountList.first.accountNumber
              : "",
          selectBankAccountListEntity: result.data,
          selectAccountIndex: result.data.accountList.isNotEmpty &&
                  result.data.accountList.first.isRegistered == true
              ? 0
              : -1,
          status: SelectBankAccountStatus.success));
    } else if (result is Fail) {
      handleFailure(emit, result as Fail, SelectBankAccountStatus.failure);
    }
  }

  Future<void> _getParticipatingBankList(GetParticipatingBankListEvent event,
      Emitter<SelectBankAccountState> emit) async {
    emit(state.copyWith(
        status: SelectBankAccountStatus.participateBankListLoading));
    final Result<ParticipatingBankListsEntity> result =
        await participatingBankListRepository.getParticipatingBankList();
    if (result is Success<ParticipatingBankListsEntity>) {
      List<int> bytes = base64Decode(result.data.data);
      await saveBytesToFile(
          bytes, NACHConstants.kParticipateBankListFileName, emit);
    } else {
      handleFailure(emit, result as Fail,
          SelectBankAccountStatus.participateBankListFailure);
    }
  }

  Future<void> saveBytesToFile(List<int> bytes, String fileName,
      Emitter<SelectBankAccountState> emit) async {
    try {
      Directory? directory;
      if (Platform.isAndroid) {
        directory = await getDownloadsDirectory();
      } else {
        directory = await getApplicationDocumentsDirectory();
      }
      if (directory != null) {
        String filePath = "${directory.path}/$fileName";
        // Write the bytes to the file
        await File(filePath).writeAsBytes(bytes);
        debugPrint("File saved successfully at: $filePath");
        emit(state.copyWith(
            errorMessage: NACHConstants.kBankListSaved,
            status: SelectBankAccountStatus.participateBankListSuccess));
      } else {
        emit(state.copyWith(
            errorMessage: NACHConstants.kBankListFailed,
            status: SelectBankAccountStatus.participateBankListFailure));
      }
    } catch (e) {
      emit(state.copyWith(
          errorMessage: NACHConstants.kBankListFailed,
          status: SelectBankAccountStatus.participateBankListFailure));
    }
  }

  Future<void> _clearDropDownValues(ClearDropDownValuesEvent event,
      Emitter<SelectBankAccountState> emit) async {
    addBankAccountEntity =
        AddBankAccountEntity(hpaNo: addBankAccountEntity?.hpaNo);
    emit(state.copyWith(
        isSubmittable: false,
        accountName: "",
        bankName: "",
        customerType: "",
        accountType: "",
        ifscCodeErrMessage: "",
        accountNumberErrMessage: "",
        confirmAccountNumberErrMessage: "",
        showIFSCConfirmButton: false,
        status: SelectBankAccountStatus.showAddAccountBottomSheet));
  }

  Future<void> _validateAccountNumber(ValidateAccountNumberEvent event,
      Emitter<SelectBankAccountState> emit) async {
    if (event.confirmAccountNumber != null &&
        (event.confirmAccountNumber?.isNotEmpty ?? false) &&
        event.confirmAccountNumber != event.accountNumber) {
      addBankAccountEntity?.accountNumber = null;
      String accountNumberError = "";
      if (event.accountNumber.length > NACHConstants.kAccountNumberMaxLength) {
        accountNumberError = NACHConstants.kInvalidAccountNumber;
      } else if (state.selectBankAccountListEntity?.accountList
              .any((e) => "${e.accountNumber}" == event.accountNumber) ??
          false) {
        accountNumberError = NACHConstants.kAccountAlreadyExist;
      }
      emit(state.copyWith(
          isSubmittable: addBankAccountEntity?.isAllInputValid(),
          accountNumberErrMessage: accountNumberError,
          confirmAccountNumberErrMessage:
              NACHConstants.kAccountNumberDoesNotMatch,
          status: SelectBankAccountStatus.showAddAccountBottomSheet));
    } else if (state.selectBankAccountListEntity?.accountList
            .any((e) => "${e.accountNumber}" == event.accountNumber) ??
        false) {
      addBankAccountEntity?.accountNumber = null;
      emit(state.copyWith(
          isSubmittable: addBankAccountEntity?.isAllInputValid(),
          accountNumberErrMessage: NACHConstants.kAccountAlreadyExist,
          status: SelectBankAccountStatus.showAddAccountBottomSheet));
      if(event.confirmAccountNumber == event.accountNumber){
        emit(state.copyWith(
            isSubmittable: addBankAccountEntity?.isAllInputValid(),
            confirmAccountNumberErrMessage:
            NACHConstants.kAccountAlreadyExist,
            status: SelectBankAccountStatus.showAddAccountBottomSheet));
      }
    } else if (event.accountNumber.length >
        NACHConstants.kAccountNumberMaxLength) {
      addBankAccountEntity?.accountNumber = null;
      emit(state.copyWith(
          isSubmittable: addBankAccountEntity?.isAllInputValid(),
          accountNumberErrMessage: NACHConstants.kInvalidAccountNumber,
          status: SelectBankAccountStatus.showAddAccountBottomSheet));
    } else {
      addBankAccountEntity?.accountNumber = event.confirmAccountNumber;
      emit(state.copyWith(
          confirmAccountNumberErrMessage: "",
          accountNumberErrMessage: "",
          isSubmittable: addBankAccountEntity?.isAllInputValid(),
          status: SelectBankAccountStatus.showAddAccountBottomSheet));
    }
  }

  Future<void> _validateIFSCCode(
      ValidateIFSCCodeEvent event, Emitter<SelectBankAccountState> emit) async {
    if (event.ifscCode.isNotEmpty &&
        event.ifscCode.length < NACHConstants.kIfscCodeMaxLength) {
      addBankAccountEntity?.ifscCode = null;
      emit(state.copyWith(
          ifscCodeErrMessage: NACHConstants.kInvalidIfscCode,
          bankName: "",
          isSubmittable: false,
          status: SelectBankAccountStatus.showAddAccountBottomSheet));
    } else {
      final BankMasterDB? bankMasterDB =
          await addBankAccountRepository.getBankInBankMasterDb(event.ifscCode);
      if (bankMasterDB != null) {
        addBankAccountEntity?.ifscCode = event.ifscCode;
        addBankAccountEntity?.bankName = bankMasterDB.bankName;
        emit(state.copyWith(
            ifscCodeErrMessage: "",
            isSubmittable: addBankAccountEntity?.isAllInputValid(),
            bankName: bankMasterDB.bankName,
            status: SelectBankAccountStatus.showAddAccountBottomSheet));
      } else {
        addBankAccountEntity?.ifscCode = null;
        addBankAccountEntity?.bankName = null;
        emit(state.copyWith(
            ifscCodeErrMessage: NACHConstants.kInvalidIfscCode,
            bankName: "",
            isSubmittable: addBankAccountEntity?.isAllInputValid(),
            status: SelectBankAccountStatus.showAddAccountBottomSheet));
      }
    }
  }

  Future<void> _onIFSCCodeChange(
      OnChangeIFSCCodeEvent event, Emitter<SelectBankAccountState> emit) async {
    if (event.ifscCode?.trim().isNotEmpty ?? false) {
      if ((event.ifscCode?.length ?? 0) < NACHConstants.kIfscCodeMaxLength) {
        addBankAccountEntity?.ifscCode = null;
        addBankAccountEntity?.bankName = null;
      }
      emit(state.copyWith(
          showIFSCConfirmButton: true,
          isSubmittable: addBankAccountEntity?.isAllInputValid(),
          status: SelectBankAccountStatus.showAddAccountBottomSheet));
    } else {
      addBankAccountEntity?.ifscCode = null;
      addBankAccountEntity?.bankName = null;
      emit(state.copyWith(
          showIFSCConfirmButton: false,
          ifscCodeErrMessage: "",
          isSubmittable: addBankAccountEntity?.isAllInputValid(),
          status: SelectBankAccountStatus.showAddAccountBottomSheet));
    }
  }

  Future<void> _onAccountTypeChange(SelectTypeOfAccountEvent event,
      Emitter<SelectBankAccountState> emit) async {
    addBankAccountEntity?.accountType = event.accountType;
    emit(state.copyWith(
        isSubmittable: addBankAccountEntity?.isAllInputValid(),
        status: SelectBankAccountStatus.showAddAccountBottomSheet));
  }

  Future<void> _editBankAccount(
      EditBankAccountEvent event, Emitter<SelectBankAccountState> emit) async {
    addBankAccountEntity?.customerType =
        event.selectBankAccountEntity?.customerType;
    addBankAccountEntity?.ifscCode = event.selectBankAccountEntity?.ifscCode;
    addBankAccountEntity?.bankName = event.selectBankAccountEntity?.bankName;
    addBankAccountEntity?.accountNumber =
        event.selectBankAccountEntity?.accountNumber;
    addBankAccountEntity?.accountHolderName =
        event.selectBankAccountEntity?.accountHolderName;
    addBankAccountEntity?.accountType =
        event.selectBankAccountEntity?.accountType;
    addBankAccountEntity?.bankAccountDetailsId =
        event.selectBankAccountEntity?.bankAccountDetailsId;

    emit(state.copyWith(
        accountName: event.selectBankAccountEntity?.accountHolderName,
        bankName: event.selectBankAccountEntity?.bankName,
        customerType: event.selectBankAccountEntity?.customerType,
        accountType: event.selectBankAccountEntity?.accountType,
        showIFSCConfirmButton: true,
        isSubmittable: addBankAccountEntity?.isAllInputValid(),
        status: SelectBankAccountStatus.editBankAccount));
  }

  Future<void> _saveBankAccount(
      SaveBankAccountEvent event, Emitter<SelectBankAccountState> emit) async {
    emit(state.copyWith(
        showLoader: true,
        status: SelectBankAccountStatus.showAddAccountBottomSheet));
    if (addBankAccountEntity != null) {
      final Result<dynamic> result = await addBankAccountRepository
          .submitAddAccount(addBankAccountEntity: addBankAccountEntity!);
      if (result is Success<dynamic>) {
        emit(state.copyWith(
            showLoader: false,
            status: SelectBankAccountStatus.addBankAccountSuccess));
      } else if (result is Fail) {
        emit(state.copyWith(
            showLoader: false,
            errorMessage: result.errorMessage ?? "",
            status: SelectBankAccountStatus.addBankAccountFailure));
      }
    }
  }
}

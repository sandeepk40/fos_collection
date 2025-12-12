import "dart:async";
import "dart:developer";
import "dart:ffi";
import "package:database/collection/non_customer_visit/non_customer_visit_db_datasource.dart";
import "package:database/master/master_database_connector_impl.dart";
import "package:database/master/tables/branch_master.dart";
import "package:flutter/foundation.dart";
import "package:flutter_bloc/flutter_bloc.dart";
import 'package:equatable/equatable.dart';
import "package:network/repository/models/result.dart";
import "package:network/utils/connectivity_info.dart";
import "../../../../../core/constants/app_constants.dart";
import "../../../../../core/utils/common_utils.dart";
import "../../../../../network/network_service.dart";
import "../../../data/data_source/non_customer_visit_api.dart";
import "../../../data/repository_impl/non_customer_visit_repository_impl.dart";
import "../../../domain/entities/non_customer_visit_entity.dart";
import "../../../domain/repository/non_customer_visit_repository.dart";
import "../../../non_customer_visit_constants.dart";
part 'non_customer_visit_event.dart';
part 'non_customer_visit_state.dart';

class NonCustomerVisitBloc
    extends Bloc<NonCustomerVisitEvent, NonCustomerVisitDataState> {
  late NonCustomerVisitRepository nonCustomerVisitRepository;

  NonCustomerVisitEntity? entity;

  bool _isOnline = true;
  final NetworkConnectivityInfo _networkInfo = NetworkConnectivityInfo();

  NonCustomerVisitBloc({NonCustomerVisitRepository? nonCustomerVisitRepository})
      : super(NonCustomerVisitDataState()) {
    on<InitialNonCustomerVisitEvent>(_initial);
    on<NonCustomerVisitFieldChangedEvent>(_onFieldChanged);
    on<SubmitNonCustomerVisitEvent>(_submit);
    on<ResetNonCustomerVisitFieldsEvent>(_resetFields);
    this.nonCustomerVisitRepository = nonCustomerVisitRepository ??
        NonCustomerVisitRepositoryImpl(
          nonCustomerVisitDbDataSource: NonCustomerVisitDbDataSourceImpl(
            buildNumber: databaseSchemaVersion,
          ),
          networkInfo: NetworkConnectivityInfo(),
          nonCustomerVisitApi: NonCustomerVisitApi(
            CollectionNetworkClient().dio,
          ),
        );
  }

  FutureOr<void> _initial(
    InitialNonCustomerVisitEvent event,
    Emitter<NonCustomerVisitDataState> emit,
  ) async {
    emit(state.copyWith(key: UniqueKey(), showLoader: true));
    entity = event.entity ??
        NonCustomerVisitEntity(
          visitType: "",
          visitLocationName: "",
          address: "",
          loanAccountNumber: "",
          latitude: 0.0,
          longitude: 0.0,
          visitDate: DateTime.now(),
        );

    _isOnline = await _networkInfo.isInternetAvailable();

    CommonUtils.getCurrentPosition().then((position) {
      if (position != null) {
        entity?.latitude = position.latitude;
        entity?.longitude = position.longitude;
      }
    });

    emit(
      state.copyWith(
        key: UniqueKey(),
        entity: entity,
        isSubmitEnabled: _validate(),
        showLoader: false,
      ),
    );
  }

  FutureOr<void> _onFieldChanged(
    NonCustomerVisitFieldChangedEvent event,
    Emitter<NonCustomerVisitDataState> emit,
  ) {
    if (event.visitType != null) {
      entity?.visitType = event.visitType!;
    }

    if (event.loanAccountNumber != null) {
      entity?.loanAccountNumber = event.loanAccountNumber!;
    }

    if (event.visitLocationName != null) {
      entity?.visitLocationName = event.visitLocationName!;
    }

    if (event.address != null) {
      entity?.address = event.address!;
    }
    if (event.latitude != null) {
      entity?.latitude = event.latitude!;
    }
    if (event.longitude != null) {
      entity?.longitude = event.longitude!;
    }

    emit(
      state.copyWith(
        key: UniqueKey(),
        entity: entity,
        isSubmitEnabled: _validate(),
      ),
    );
  }

  FutureOr<void> _submit(
    SubmitNonCustomerVisitEvent event,
    Emitter<NonCustomerVisitDataState> emit,
  ) async {
    emit(state.copyWith(showLoader: true));

    final Result result = await nonCustomerVisitRepository.getNonCustomerVisit(
      visitType: entity?.visitType ?? "",
      visitLocationName: entity?.visitLocationName ?? "",
      address: entity?.address ?? "",
      loanAccountNumber: entity?.loanAccountNumber ?? "",
      latitude: entity?.latitude ?? 0.0,
      longitude: entity?.longitude ?? 0.0,
      visitDate: DateTime.now(),
    );

    if (result is Success) {
      emit(state.copyWith(showLoader: false, success: true, key: UniqueKey()));
    } else if (result is Fail) {
      emit(
        state.copyWith(
          showLoader: false,
          success: false,
          errorMessage: result.errorMessage,
          key: UniqueKey(),
        ),
      );
    }
  }

  FutureOr<void> _resetFields(
    ResetNonCustomerVisitFieldsEvent event,
    Emitter<NonCustomerVisitDataState> emit,
  ) {
    entity = NonCustomerVisitEntity(
      visitType: entity?.visitType ?? "", // keep selected type
      visitLocationName: "",
      address: "",
      loanAccountNumber: "",
      latitude: entity?.latitude ?? 0.0,
      longitude: entity?.longitude ?? 0.0,
      visitDate: DateTime.now(),
    );

    emit(
      state.copyWith(
        key: UniqueKey(),
        entity: entity,
        isSubmitEnabled: _validate(),
      ),
    );
  }

  bool _validate() {
    if (entity == null) return false;

    final bool isBranch =
        entity!.visitType == NonCustomerVisitConstants.kBranch;

    if (!_isOnline) {
      return entity!.visitType.isNotEmpty &&
          entity!.visitLocationName.isNotEmpty &&
          entity!.loanAccountNumber.isNotEmpty;
    }

    return entity!.visitType.isNotEmpty &&
        entity!.visitLocationName.isNotEmpty &&
        (isBranch || entity!.address.isNotEmpty) &&
        entity!.loanAccountNumber.isNotEmpty &&
        entity!.latitude != 0.0 &&
        entity!.longitude != 0.0;
  }

  Future<List<String>?> searchBranches({required String searchString}) async {
    return nonCustomerVisitRepository.searchBranches(searchString);
  }
}

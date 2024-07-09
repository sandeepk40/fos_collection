import 'dart:async';
import 'package:bloc/bloc.dart';
import "package:equatable/equatable.dart";
import 'package:meta/meta.dart';
import "package:network/repository/models/result.dart";
import "package:network/utils/connectivity_info.dart";

import "../../../../../network/network_service.dart";
import "../../data/datasource/add_claims_api.dart";
import "../../data/repository_impl/add_claims_repository_impl.dart";
import "../../domain/repositories/add_claims_repository.dart";

part "add_claims_event.dart";

part "add_claims_state.dart";

class AddClaimsBloc extends Bloc<AddClaimsEvent, AddClaimsPageState> {
  late AddClaimsRepository repository;

  AddClaimsBloc({AddClaimsRepository? addClaimsRepository})
      : super(AddClaimsPageState()) {
    repository = addClaimsRepository ??
        AddClaimsRepositoryImpl(
            networkInfo: NetworkConnectivityInfo(),
            addClaimsApi:
                AddClaimsApi(CollectionNetworkClient().dio));

    // on<HpaNumberSearchEvent>(_onSearchHpaNumber);
  }
}

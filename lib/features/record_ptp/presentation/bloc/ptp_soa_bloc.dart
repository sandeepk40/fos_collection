// import "dart:async";
//
// import "package:flutter_bloc/flutter_bloc.dart";
// import "package:network/repository/models/result.dart";
// import "package:network/utils/connectivity_info.dart";
// import "../../../../network/network_service.dart";
// import "../../data/datasource/remote/ptp_soa_api.dart";
// import "../../data/model/ptp_soa_res_model.dart";
// import "../../data/repository_impl/ptp_soa_respository_impl.dart";
// import "../../domain/repositories/ptp_soa_repository.dart";
// import "package:equatable/equatable.dart";
//
// part 'ptp_soa_event.dart';
// part 'ptp_soa_state.dart';
//
// class PtpSOABloc extends Bloc<PtpSOAEvent, PtpSOAState> {
//   late PtpSOARepository? soaRepository;
//   PtpSOABloc({PtpSOARepository? soaRepository}) : super(SoaInitial()) {
//     this.soaRepository = soaRepository ??
//         PtpSOARepositoryImpl(
//           networkInfo: NetworkConnectivityInfo(),
//           ptpSOADataApi: PtpSOADataApi(CollectionNetworkClient().dio),
//         );
//     on<GetSOADetailsEvent>(_getSOADetails);
//   }
//
//   FutureOr<void> _getSOADetails(
//       GetSOADetailsEvent event, Emitter<PtpSOAState> emit) async {
//     emit(SoaLoading());
//     final result = await soaRepository?.fetchSOADetails(
//         event.contractNo, event.empCode, event.date);
//     if (result is Success<PtpSOAResponseModel>) {
//       handleSuccess(emit, result.data);
//     } else if (result is Fail) {
//       handleFailure(emit, result as Fail);
//     }
//   }
//
//   void handleSuccess(
//       Emitter<PtpSOAState> emit, PtpSOAResponseModel responseModel) {
//     emit(SoaLoaded(responseModel));
//   }
//
//   void handleFailure(Emitter<PtpSOAState> emit, Fail failure) {}
// }

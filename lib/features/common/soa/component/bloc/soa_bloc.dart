import "dart:async";
import "package:flutter_bloc/flutter_bloc.dart";
import "package:fos_collection/features/common/soa/component/bloc/soa_state.dart";
import "package:network/repository/models/result.dart";
import "package:network/utils/connectivity_info.dart";
import "../../../../../network/network_service.dart";
import "../../data/datasource/remote/soa_api.dart";
import "../../data/model/soa_res_model.dart";
import "../../data/repository_impl/soa_respository_impl.dart";
import "../../domain/repositories/soa_repository.dart";
import "soa_event.dart";

class SOABloc extends Bloc<SOAEvent, SOADataState> {
  late SOARepository? soaRepository;
  SOABloc({SOARepository? soaRepository})
      : super(SOADataState(status: SOAStatus.initial)) {
    this.soaRepository = soaRepository ??
        SOARepositoryImpl(
          networkInfo: NetworkConnectivityInfo(),
          soaDataApi: SOADataApi(CollectionNetworkClient().dio),
        );
    on<GetSOADetailsEvent>(_getSOADetails);
  }

  FutureOr<void> _getSOADetails(
      GetSOADetailsEvent event, Emitter<SOADataState> emit) async {
    emit(state.copyWith(status: SOAStatus.initial));
    final result = await soaRepository?.fetchSOADetails(
        event.contractNo, event.empCode, event.date);
    if (result is Success<SOAResponseModel>) {
      handleSuccess(emit, result.data);
    } else if (result is Fail) {
      handleFailure(emit, result as Fail);
    }
  }

  void handleSuccess(
      Emitter<SOADataState> emit, SOAResponseModel responseModel) {
    emit(state.copyWith(status: SOAStatus.success));
  }

  void handleFailure(Emitter<SOADataState> emit, Fail failure) {
    emit(state.copyWith(status: SOAStatus.failure));
  }

  Future<void> _loadPdf(String imageData) async {
    /*var bytes = base64Decode(imageData);
    final output = await getTemporaryDirectory();
    final file = File("${output.path}/example.pdf");
    await file.writeAsBytes(bytes.buffer.asUint8List());
    await webViewController.loadFile(
        assetFilePath: "${output.path}/example.pdf");*/
  }
}

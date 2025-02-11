import "dart:async";
import "dart:convert";
import "dart:io";
import "package:flutter_bloc/flutter_bloc.dart";
import "../../../../../core/constants/app_strings.dart";
import "soa_state.dart";
import "package:network/repository/models/result.dart";
import "package:network/utils/connectivity_info.dart";
import "../../../../../core/utils/date_time_helper.dart";
import "../../../../../network/network_service.dart";
import "../../data/datasource/remote/soa_api.dart";
import "../../data/repository_impl/soa_repository_impl.dart";
import "../../domain/entities/soa_entity.dart";
import "../../domain/repositories/soa_repository.dart";
import "../soa_constants.dart";
import "soa_event.dart";
import "package:path_provider/path_provider.dart";

class SOABloc extends Bloc<SOAEvent, SOADataState> {
  late SOARepository soaRepository;

  SOABloc({SOARepository? soaRepository})
      : super(SOADataState(status: SOAStatus.loading)) {
    this.soaRepository = soaRepository ??
        SOARepositoryImpl(
          networkInfo: NetworkConnectivityInfo(),
          soaDataApi: SOADataApi(CollectionNetworkClient().dio),
        );
    on<SetUpSOAEvent>(_setUpSOADetails);
    on<GetSOADetailsEvent>(_getSOADetails);
    on<NoContractExitEvent>(_noContractExit);
  }

  FutureOr<void> _setUpSOADetails(
      SetUpSOAEvent event, Emitter<SOADataState> emit) async {
    emit(state.copyWith(status: SOAStatus.loading));
    if (event.contractType == kAutofin) {
      emit(state.copyWith(status: SOAStatus.autofinInitial));
    } else {
      emit(state.copyWith(status: SOAStatus.loading));
      final Result<SOAEntity> result = await soaRepository.fetchSOADetails(
          event.contractNo,
          event.empCode,
          DateTimeHelper.getDateddMMMyyyyFormat(DateTime.now()));
      if (result is Success<SOAEntity>) {
        if (result.data.imageurl == "") {
          emit(state.copyWith(status: SOAStatus.success, filePath: ""));
        } else {
          await _handleSuccess(emit, result.data);
        }
      } else if (result is Fail) {
        _handleFailure(emit, result as Fail);
      }
    }
  }

  FutureOr<void> _getSOADetails(
      GetSOADetailsEvent event, Emitter<SOADataState> emit) async {
    emit(state.copyWith(status: SOAStatus.initial));
    emit(state.copyWith(status: SOAStatus.loading));
    final Result<SOAEntity> result = await soaRepository.fetchSOADetails(
        event.contractNo,
        event.empCode,
        DateTimeHelper.getDateddMMMyyyyFormat(DateTime.now()));
    if (result is Success<SOAEntity>) {
      await _handleSuccess(emit, result.data);
    } else if (result is Fail) {
      _handleFailure(emit, result as Fail);
    }
  }

  FutureOr<void> _noContractExit(
      NoContractExitEvent event, Emitter<SOADataState> emit) async {
    emit(state.copyWith(status: SOAStatus.failure));
  }

  Future<void> _handleSuccess(
      Emitter<SOADataState> emit, SOAEntity soaEntity) async {
    await _generatePDFFromBase64String(soaEntity.imageurl ?? "")
        .then((pdfFile) {
      emit(state.copyWith(status: SOAStatus.success, filePath: pdfFile.path));
    });
  }

  void _handleFailure(Emitter<SOADataState> emit, Fail failure) {
    emit(state.copyWith(status: SOAStatus.failure));
  }

  Future<File> _generatePDFFromBase64String(String base64Data) async {
    return _createPDFFile(base64Data);
  }

  Future<File> _createPDFFile(String base64Data) async {
    try {
      String prefixString = "base64,";
      int prefixIndex = base64Data.indexOf(prefixString);
      String base64String = prefixIndex != -1
          ? base64Data.substring(prefixIndex + prefixString.length)
          : base64Data;
      var decodeData = base64Decode(base64String);
      final directoryPath = await getTemporaryDirectory();
      final filePath =
          File("${directoryPath.path}/${SOAConstants.kSOAPdfName}");
      await filePath.writeAsBytes(decodeData.buffer.asUint8List());
      return filePath;
    } catch (e) {
      throw Exception("Error parsing asset file!");
    }
  }
}

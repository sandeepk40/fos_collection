import "dart:async";
import "dart:convert";
import "dart:io";
import "package:flutter/foundation.dart";
import "package:flutter_bloc/flutter_bloc.dart";
import "package:fos_collection/features/common/soa/component/bloc/soa_state.dart";
import "package:network/repository/models/result.dart";
import "package:network/utils/connectivity_info.dart";
import "../../../../../core/utils/date_time_helper.dart";
import "../../../../../network/network_service.dart";
import "../../data/datasource/remote/soa_api.dart";
import "../../data/model/soa_res_model.dart";
import "../../data/repository_impl/soa_respository_impl.dart";
import "../../domain/entities/soa_entity.dart";
import "../../domain/repositories/soa_repository.dart";
import "../soa_constants.dart";
import "soa_event.dart";
import 'package:path_provider/path_provider.dart';

class SOABloc extends Bloc<SOAEvent, SOADataState> {
  late SOARepository soaRepository;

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
    final Result<SOAEntity> result = await soaRepository.fetchSOADetails(
        event.contractNo,
        event.empCode,
        DateTimeHelper.getDateFormatForViewSOA(DateTime.now()));
    if (result is Success<SOAEntity>) {
      await handleSuccess(emit, result.data);
    } else if (result is Fail) {
      handleFailure(emit, result as Fail);
    }
  }

  Future<void> handleSuccess(
      Emitter<SOADataState> emit, SOAEntity soaEntity) async {
    await generatePDFFromBase64String(soaEntity.imageurl ?? "").then((pdfFile) {
      emit(state.copyWith(status: SOAStatus.success, filePath: pdfFile.path));
    });
  }

  void handleFailure(Emitter<SOADataState> emit, Fail failure) {
    emit(state.copyWith(status: SOAStatus.failure));
  }

  Future<File> generatePDFFromBase64String(String imageUrl) async {
    try {
      String prefixString = "base64,";
      int prefixIndex = imageUrl.indexOf(prefixString);
      String base64String = prefixIndex != -1
          ? imageUrl.substring(prefixIndex + prefixString.length)
          : imageUrl;
      var decodeData = base64Decode(base64String);
      final directoryPath = await getTemporaryDirectory();
      final filePath =
          File("${directoryPath.path}/${SOAConstants.kSOAPdfName}");
      await filePath.writeAsBytes(decodeData.buffer.asUint8List());
      return filePath;
    } catch (e) {
      throw Exception('Error parsing asset file!');
    }
  }
}

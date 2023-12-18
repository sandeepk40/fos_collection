import "package:flutter_bloc/flutter_bloc.dart";
import "package:network/utils/connectivity_info.dart";
import "../../data/model/ptp_soa_res_model.dart";
import "../../data/repository_impl/ptp_soa_respository_impl.dart";
import "../../domain/repositories/ptp_soa_repository.dart";
import "package:equatable/equatable.dart";


part 'ptp_soa_event.dart';
part 'ptp_soa_state.dart';

class PtpSOABloc extends Bloc<PtpSOAEvent, PtpSOAState> {
  late PtpSOARepository? soaRepository;
  PtpSOABloc({PtpSOARepository? soaRepository}) : super(SoaInitial ()) {

    soaRepository = soaRepository ?? PtpSOARepositoryImpl(networkInfo: NetworkConnectivityInfo());
    on<GetSOADetailsEvent>((event, emit) async {
        emit(SoaLoading());
        final soaData = await soaRepository?.fetchSOADetails(event.contractNo,event.empCode,event.date);
        emit(SoaLoaded(soaData as PtpSOAResponseModel));
    });
  }
}
import "package:get_it/get_it.dart";
import "features/common/cloud_telephony/bloc/cloud_telephony_bloc.dart";
final sl = GetIt.instance;
void init() {
  sl.registerFactory<CloudTelephonyBloc>(() => CloudTelephonyBloc());


}

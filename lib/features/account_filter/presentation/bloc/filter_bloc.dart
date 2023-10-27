import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:fos_collection/features/account_filter/data/datasource/remote/filters_remote_datasource.dart';
import 'package:meta/meta.dart';
import '../../domain/entities/mainfiltercategory.dart';
import '../../domain/repositories/filter_repository.dart';
import '../../data/repository_imp/filter_repository_impl.dart';

part 'filter_event.dart';
part 'filter_state.dart';

class FilterBloc extends Bloc<FilterEvent, FilterState> {

  late FilterRepository? filterRepository;

  FilterBloc([this.filterRepository]) : super(FilterInitial()) {
    filterRepository ??= FilterRepositoryImpl(FiltersDataSourceImpl());

    on<FilterEvent>((event, emit) async {
      emit(FilterLoadingState());
      List<MainFilterCategory>? result = await filterRepository?.fetchFilterData();
      emit(FetchedFilterDataState(result!));
    });
  }
}
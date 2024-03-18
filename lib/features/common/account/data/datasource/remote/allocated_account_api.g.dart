// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'allocated_account_api.dart';

// **************************************************************************
// RetrofitGenerator
// **************************************************************************

// ignore_for_file: unnecessary_brace_in_string_interps,no_leading_underscores_for_local_identifiers

class _AllocatedAccountApi implements AllocatedAccountApi {
  _AllocatedAccountApi(
    this._dio, {
    this.baseUrl,
  });

  final Dio _dio;

  String? baseUrl;

  @override
  Future<AllocatedAccountRespModel> fetchAllocatedAccounts({
    DateTime? lastSyncDate,
    int? pageNumber,
    int? pageSize,
    String? collectionStatus,
    String? ageing,
    String? rollRate,
    String? actions,
    String? frequencyOfPayments,
    String? riskRating,
    String? sortBy,
    String? sortOrder,
    String? calendarDate,
    String? searchText,
    bool? globalSearch,
    bool? isStage3contract,
    bool? isAgeing1FF,
    bool? isAgeing2FF,
    bool? isAgeing3FF,
    bool? isAgeing412FF,
    bool? isSettlementRequest,
    bool? isVisitRequests,
    bool? isRepoSuggested,
    bool? isLegalSuggested,
    bool? isLastCurrentMonthUnpaid,
    String? repoStock,
  }) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{
      r'lastSynchDate': lastSyncDate?.toIso8601String(),
      r'pageNumber': pageNumber,
      r'pageSize': pageSize,
      r'collectionStatus': collectionStatus,
      r'ageing': ageing,
      r'rollRate': rollRate,
      r'actions': actions,
      r'frequencyOfPayments': frequencyOfPayments,
      r'riskRating': riskRating,
      r'sortBy': sortBy,
      r'sortOrder': sortOrder,
      r'calendarDate': calendarDate,
      r'searchText': searchText,
      r'globalSearch': globalSearch,
      r'isStage3contract': isStage3contract,
      r'isAgeing1FF': isAgeing1FF,
      r'isAgeing2FF': isAgeing2FF,
      r'isAgeing3FF': isAgeing3FF,
      r'isAgeing412FF': isAgeing412FF,
      r'isSettlementRequest': isSettlementRequest,
      r'isVisitRequests': isVisitRequests,
      r'isRepoSuggested': isRepoSuggested,
      r'isLegalSuggested': isLegalSuggested,
      r'isLastCurrentMonthUnpaid': isLastCurrentMonthUnpaid,
      r'status': repoStock,
    };
    queryParameters.removeWhere((k, v) => v == null);
    final _headers = <String, dynamic>{};
    final Map<String, dynamic>? _data = null;
    final _result = await _dio.fetch<Map<String, dynamic>>(
        _setStreamType<AllocatedAccountRespModel>(Options(
      method: 'GET',
      headers: _headers,
      extra: _extra,
    )
            .compose(
              _dio.options,
              'account/allocatedaccounts',
              queryParameters: queryParameters,
              data: _data,
            )
            .copyWith(
                baseUrl: _combineBaseUrls(
              _dio.options.baseUrl,
              baseUrl,
            ))));
    final value = AllocatedAccountRespModel.fromJson(_result.data!);
    return value;
  }

  RequestOptions _setStreamType<T>(RequestOptions requestOptions) {
    if (T != dynamic &&
        !(requestOptions.responseType == ResponseType.bytes ||
            requestOptions.responseType == ResponseType.stream)) {
      if (T == String) {
        requestOptions.responseType = ResponseType.plain;
      } else {
        requestOptions.responseType = ResponseType.json;
      }
    }
    return requestOptions;
  }

  String _combineBaseUrls(
    String dioBaseUrl,
    String? baseUrl,
  ) {
    if (baseUrl == null || baseUrl.trim().isEmpty) {
      return dioBaseUrl;
    }

    final url = Uri.parse(baseUrl);

    if (url.isAbsolute) {
      return url.toString();
    }

    return Uri.parse(dioBaseUrl).resolveUri(url).toString();
  }
}

import "package:dio/dio.dart";
import "package:network/endpoints/common/error_response.dart";
import "package:network/repository/models/result.dart";
import "package:network/utils/connectivity_info.dart";

import "../../../../../core/constants/app_strings.dart";
import "../../../../../network/lms_network_service.dart";
import "../../domain/entities/receipt_pdf_entity.dart";
import "../../domain/repositories/receipt_pdf_repository.dart";
import "../datasource/remote/receipt_pdf_api.dart";
import "../model/receipt_pdf_response_model.dart";

class ReceiptPDFRepositoryImpl extends ReceiptPDFRepository {
  final NetworkConnectivityInfo networkInfo;
  final ReceiptPDFApi _receiptPDFApi;
  late Dio _dio;

  ReceiptPDFRepositoryImpl(
      {ReceiptPDFApi? receiptPDFApi, required this.networkInfo})
      : _receiptPDFApi = receiptPDFApi ?? ReceiptPDFApi(LMSNetworkClient().dio),
        _dio = Dio();

  @override
  Future<Result<ReceiptPDFEntity>> getReceiptPDF({String? receiptNo}) async {
    if (await networkInfo.isInternetAvailable() == false) {
      return Result.failure(ErrorResponse("", [noInternetConnection]));
    }
    try {
      ReceiptPDFResponseModel response =
          await _receiptPDFApi.fetchReceiptPDFData(receiptNo: receiptNo ?? "");
      switch (checkResponseStatus(response.status.toLowerCase())) {
        case APIStatus.success:
          Response pdfList = await _dio.get(
              response.receiptPDFData?.preSignedUrl ?? "",
              options: Options(responseType: ResponseType.bytes));
          return Result.success(
            ReceiptPDFEntity(
              pdfData: pdfList.data,
            ),
          );
        case APIStatus.failure:
          return Result.failure(response.errorResponse);
      }
    } catch (e) {
      return Result.apiFailure(e);
    }
  }
}

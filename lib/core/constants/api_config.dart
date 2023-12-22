const baseUrl = "http://localhost:3000/";
const getAllotedAccountsUrl = baseUrl + "account/allocatedAccounts";
const getMasterFiltersUrl = "collections/v1/account/masterDataForFilter";
//const kGetAccountDetailsUrl = "${baseUrl}customer/customerDetails";
const kGetAccountDetailsUrl =
    "https://api-dev.mmfsl.com/collections/v1/account/allocatedetails";


class CollectionAppConfig{
  static const String kPaymentDynamicQrCodePageUrl = "https://vehicleloanuat.mahindrafs.com/ui/QR_CAMS_SCAN.aspx";
  static const String getMethod = "GET";
  static const String postMethod = "POST";
  static const String contentType = "Content-Type";
  static const String contractParam = "contract";
  static const String mobviParam = "mobvi";
  static const String amountParam = "amount";
  static const String sucessPayemntDynamicQRUrl = "Sucess.aspx";
  static const String failurePayemntDynamicQRUrl = "Falil.aspx";
  static const String requestHeaderValue =
      "application/x-www-form-urlencoded";
}
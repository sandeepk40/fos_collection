const baseUrl = "http://localhost:3000/";
const getAllotedAccountsUrl = baseUrl + "account/allocatedAccounts";
const getMasterFiltersUrl = "collections/v1/account/masterDataForFilter";
//const kGetAccountDetailsUrl = "${baseUrl}customer/customerDetails";
const kGetAccountDetailsUrl =
    "https://api-dev.mmfsl.com/collections/v1/account/allocatedetails";


class CollectionAppConfig{
  static String kPaymentDynamicQrCodePageUrl = "https://vehicleloanuat.mahindrafs.com/ui/QR_CAMS_SCAN.aspx";
  static String getMethod = "GET";
}
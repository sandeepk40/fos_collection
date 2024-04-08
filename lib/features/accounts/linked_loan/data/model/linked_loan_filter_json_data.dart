
import "dart:convert";

final getLinkedLoanFilterAPIResponse =
json.decode('''{
  "status": "success",
  "data": [
    {
      "type": "contractStatus",
      "values": [
        "Disposal Loss",
        "Bad Debt",
        "NPA",
        "Probable NPA",
        "Standard"
      ],
      "displayName": "Contract Status",
      "displayOrder": 1,
      "multiSelect": true
    },
    {
      "type": "Executive",
      "values": [
        "Bala",
        "Gopi",
        "Sanjay",
        "Dinesh"
      ],
      "displayName": "Executive",
      "displayOrder": 2,
      "multiSelect": true
    },
    {
      "type": "businessLine",
      "values": [
        "BAU",
        "BCV",
        "BFE",
        "BLM",
        "BRE",
        "BSO"
      ],
      "displayName": "Business line",
      "displayOrder": 3,
      "multiSelect": true
    }
  ]
}''');
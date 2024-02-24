import "package:fos_collection/features/data_sync/inbound/data/models/config_response_model.dart";

final jsonString ='''{
  "status": "success",
  "data": [
    {
      "configName": "Autofin transaction types",
      "configValues": [
        {
          "value": "Cheque return charges",
          "isChildPresent": false
        },
        {
          "value": "Legal charges",
          "isChildPresent": false
        },
        {
          "value": "Vehicle release charges",
          "isChildPresent": false
        },
        {
          "value": "Installment amount",
          "isChildPresent": false
        },
        {
          "value": "AIC",
          "isChildPresent": false
        },
        {
          "value": "Cash handling charges",
          "isChildPresent": false
        },
        {
          "value": "Travel debt",
          "isChildPresent": false
        },
        {
          "children": [
            {
              "value": "MLS",
              "isChildPresent": false
            },
            {
              "value": "MAS",
              "isChildPresent": false
            },
            {
              "value": "Motor",
              "isChildPresent": false
            }
          ],
          "value": "Insurance",
          "isChildPresent": true
        }
      ]
    },
    {
      "configName": "finOne transaction types",
      "configValues": [
        {
          "value": "Travel debt",
          "isChildPresent": false
        },
        {
          "value": "Total overdue amount",
          "isChildPresent": false
        },
        {
          "children": [
            {
              "value": "MLS",
              "isChildPresent": false
            },
            {
              "value": "MAS",
              "isChildPresent": false
            },
            {
              "value": "Motor",
              "isChildPresent": false
            }
          ],
          "value": "Insurance",
          "isChildPresent": true
        }
      ]
    },
    {
      "configName": "kTravelDebtExceedLimit",
      "configValues": [
        {
          "value": "500",
          "isChildPresent": false
        }
      ]
    },
    {
      "configName": "Performance-field-BFE",
      "configValues": [
        {
          "value": "collectionEfficiency~Collection efficiency~percent",
          "isChildPresent": false
        },
        {
          "value": "cdEfficiency~CD efficiency~percent",
          "isChildPresent": false
        },
        {
          "value": "is30Plus6MOB~30+6 MOB~percent",
          "isChildPresent": false
        },
        {
          "value": "nilOdPercent~Nil OD to Live cases~percent",
          "isChildPresent": false
        }
      ]
    },
    {
      "configName": "AutoFin transactions codes",
      "configValues": [
        {
          "value": "CHEQUE RETURN CHARGES ~ 150 ",
          "isChildPresent": false
        },
        {
          "value": "LEGAL CHARGES ~ 211 ",
          "isChildPresent": false
        },
        {
          "value": "VEHICLE RELEASE CHARGES ~ 258 ",
          "isChildPresent": false
        },
        {
          "value": "INSTALLMENT AMOUNT ~ 27 ",
          "isChildPresent": false
        },
        {
          "value": "AIC ~ 5 ",
          "isChildPresent": false
        },
        {
          "value": "CASH HANDLING CHARGES ~ 0 ",
          "isChildPresent": false
        },
        {
          "value": "TRAVEL DEBT ~ 123 ",
          "isChildPresent": false
        },
        {
          "children": [
            {
              "value": "MLS ~ 39",
              "isChildPresent": false
            },
            {
              "value": "MAS ~ 0",
              "isChildPresent": false
            },
            {
              "value": "MOTOR ~ 0",
              "isChildPresent": false
            }
          ],
          "value": "INSURANCE",
          "isChildPresent": true
        }
      ]
    },
    {
      "configName": "kFEsOfflineNoOfRecipeCollectionLimit",
      "configValues": [
        {
          "value": "7",
          "isChildPresent": false
        }
      ]
    },
    {
      "configName": "Performance-field-BLM",
      "configValues": [
        {
          "value": "collectionEfficiency~Collection efficiency~percent",
          "isChildPresent": false
        },
        {
          "value": "cdEfficiency~CD efficiency~percent",
          "isChildPresent": false
        },
        {
          "value": "forwardFlowCases~Forward Flow~percent",
          "isChildPresent": false
        },
        {
          "value": "is30Plus6MOB~30+6 MOB~percent",
          "isChildPresent": false
        }
      ]
    },
    {
      "configName": "Performance-field-CNP",
      "configValues": [
        {
          "value": "collectionEfficiency~Collection efficiency~percent",
          "isChildPresent": false
        },
        {
          "value": "pnpaCount~PNPA count resolution~percent",
          "isChildPresent": false
        },
        {
          "value": "ageing3FF~Ageing 3 FF~percent",
          "isChildPresent": false
        },
        {
          "value": "npaResolution~NPA Resolution~percent",
          "isChildPresent": false
        }
      ]
    },
    {
      "configName": "Performance-field-CBD",
      "configValues": [
        {
          "value": "collected~Collected~amount",
          "isChildPresent": false
        },
        {
          "value": "bdBook~BD book~amount",
          "isChildPresent": false
        }
      ]
    },
    {
      "configName": "MyTasks-field-BSO",
      "configValues": [
        {
          "value": "casesToday~Cases Today",
          "isChildPresent": false
        },
        {
          "value": "cashTobeDepositied~Cash to be Deposited ",
          "isChildPresent": false
        },
        {
          "value": "ageing1FF~Ageing 1 FF",
          "isChildPresent": false
        },
        {
          "value": "ageing3FF~Ageing 3 FF",
          "isChildPresent": false
        },
        {
          "value": "is3PlusBrokenPTP~3 Broken PTPs",
          "isChildPresent": false
        }
      ]
    },
    {
      "configName": "kAddCommentsMaxLength",
      "configValues": [
        {
          "value": "500",
          "isChildPresent": false
        }
      ]
    },
    {
      "configName": "FinOne transactions codes",
      "configValues": [
        {
          "value": "TRAVEL DEBT ~ 20123",
          "isChildPresent": false
        },
        {
          "value": "TOTAL OVERDUE AMOUNT ~ 9",
          "isChildPresent": false
        }
      ]
    },
    {
      "configName": "viewSOASuccessFileName",
      "configValues": [
        {
          "value": "Success.html",
          "isChildPresent": false
        }
      ]
    },
    {
      "configName": "denomination",
      "configValues": [
        {
          "value": "1",
          "isChildPresent": false
        },
        {
          "value": "2",
          "isChildPresent": false
        },
        {
          "value": "5",
          "isChildPresent": false
        },
        {
          "value": "10",
          "isChildPresent": false
        },
        {
          "value": "20",
          "isChildPresent": false
        },
        {
          "value": "50",
          "isChildPresent": false
        },
        {
          "value": "100",
          "isChildPresent": false
        },
        {
          "value": "200",
          "isChildPresent": false
        },
        {
          "value": "500",
          "isChildPresent": false
        }
      ]
    },
    {
      "configName": "MyTasks-field-BAU",
      "configValues": [
        {
          "value": "casesToday~Cases Today",
          "isChildPresent": false
        },
        {
          "value": "cashTobeDepositied~Cash to be Deposited ",
          "isChildPresent": false
        },
        {
          "value": "ffContracts~FF Contracts",
          "isChildPresent": false
        },
        {
          "value": "is30Plus6MOBContracts~30+6 MOB Contracts",
          "isChildPresent": false
        },
        {
          "value": "is3PlusBrokenPTP~3 Broken PTPs",
          "isChildPresent": false
        }
      ]
    },
    {
      "configName": "Performance-field-BRE",
      "configValues": [
        {
          "value": "collectionEfficiency~Collection efficiency~percent",
          "isChildPresent": false
        },
        {
          "value": "cdEfficiency~CD efficiency~percent",
          "isChildPresent": false
        },
        {
          "value": "forwardFlowCases~Forward Flow~percent",
          "isChildPresent": false
        },
        {
          "value": "is30Plus6MOB~30+6 MOB~percent",
          "isChildPresent": false
        }
      ]
    },
    {
      "configName": "Performance-field-BCV",
      "configValues": [
        {
          "value": "collectionEfficiency~Collection efficiency~percent",
          "isChildPresent": false
        },
        {
          "value": "is30Plus6MOB~30+6 MOB~percent",
          "isChildPresent": false
        },
        {
          "value": "nilOdPercent~Nil OD to Live cases~percent",
          "isChildPresent": false
        },
        {
          "value": "earlyDelinquency~Early delinquency~percent",
          "isChildPresent": false
        }
      ]
    },
    {
      "configName": "MyTasks-field-CHB",
      "configValues": [
        {
          "value": "casesToday~Cases Today",
          "isChildPresent": false
        },
        {
          "value": "cashTobeDepositied~Cash to be Deposited",
          "isChildPresent": false
        },
        {
          "value": "ageing3FF~Ageing 3 FF",
          "isChildPresent": false
        },
        {
          "value": "is3PlusBrokenPTP~3 Broken PTPs",
          "isChildPresent": false
        },
        {
          "value": "ageing2FF~Ageing 2 FF",
          "isChildPresent": false
        }
      ]
    },
    {
      "configName": "Helpdesk issue Types",
      "configValues": [
        {
          "children": [
            {
              "value": "Login and Authentication Problems",
              "isChildPresent": false
            },
            {
              "value": "App Crashes and Freezes",
              "isChildPresent": false
            },
            {
              "value": "Device deregisteration required",
              "isChildPresent": false
            },
            {
              "value": "Other issue, specify",
              "isChildPresent": false
            }
          ],
          "value": "Technical issues",
          "isChildPresent": true
        },
        {
          "children": [
            {
              "value": "Payment done but receipt message or link not received to customer, specify",
              "isChildPresent": false
            },
            {
              "value": "QR code not generated",
              "isChildPresent": false
            },
            {
              "value": "Payment received but not reflecting in SOA",
              "isChildPresent": false
            },
            {
              "value": "Payment link not triggered to customer",
              "isChildPresent": false
            }
          ],
          "value": "Collections issues",
          "isChildPresent": true
        }
      ]
    },
    {
      "configName": "kDailyCashCollectionLimit",
      "configValues": [
        {
          "value": "199999",
          "isChildPresent": false
        }
      ]
    },
    {
      "configName": "Performance-field-BAU",
      "configValues": [
        {
          "value": "collectionEfficiency~Collection efficiency~percent",
          "isChildPresent": false
        },
        {
          "value": "cdEfficiency~CD efficiency~percent",
          "isChildPresent": false
        },
        {
          "value": "forwardFlowCases~Forward Flow~percent",
          "isChildPresent": false
        },
        {
          "value": "is30Plus6MOB~30+6 MOB~percent",
          "isChildPresent": false
        }
      ]
    },
    {
      "configName": "Performance-field-CHB",
      "configValues": [
        {
          "value": "collectionEfficiency~Collection efficiency~percent",
          "isChildPresent": false
        },
        {
          "value": "pnpaCount~PNPA count resolution~percent",
          "isChildPresent": false
        },
        {
          "value": "ageing2FF~NPA Resolution~percent",
          "isChildPresent": false
        },
        {
          "value": "ageing3FF~Ageing 3 FF~percent",
          "isChildPresent": false
        }
      ]
    },
    {
      "configName": "MyTasks-field-BRE",
      "configValues": [
        {
          "value": "casesToday~Cases Today",
          "isChildPresent": false
        },
        {
          "value": "cashTobeDepositied~Cash to be Deposited ",
          "isChildPresent": false
        },
        {
          "value": "ffContracts~FF Contracts",
          "isChildPresent": false
        },
        {
          "value": "is30Plus6MOBContracts~30+6 MOB Contracts",
          "isChildPresent": false
        },
        {
          "value": "lastPlusCurrentMonthUnpaid~Last + Current Month Unpaid",
          "isChildPresent": false
        },
        {
          "value": "is3PlusBrokenPTP~3 Broken PTPs",
          "isChildPresent": false
        }
      ]
    },
    {
      "configName": "MyTasks-field-BCV",
      "configValues": [
        {
          "value": "casesToday~Cases Today",
          "isChildPresent": false
        },
        {
          "value": "cashTobeDepositied~Cash to be Deposited ",
          "isChildPresent": false
        },
        {
          "value": "ageing3FF~Ageing 3 FF",
          "isChildPresent": false
        },
        {
          "value": "is3PlusBrokenPTP~3 Broken PTPs",
          "isChildPresent": false
        },
        {
          "value": "ageing2FF~Ageing 2 FF",
          "isChildPresent": false
        }
      ]
    },
    {
      "configName": "kFEsOfflineAmountCollectionLimit",
      "configValues": [
        {
          "value": "300000",
          "isChildPresent": false
        }
      ]
    },
    {
      "configName": "supportedFormat",
      "configValues": [
        {
          "value": ".pdf",
          "isChildPresent": false
        },
        {
          "value": ".jpg",
          "isChildPresent": false
        },
        {
          "value": ".jpeg",
          "isChildPresent": false
        },
        {
          "value": ".png",
          "isChildPresent": false
        },
        {
          "value": ".tiff",
          "isChildPresent": false
        }
      ]
    },
    {
      "configName": "cashDueDayMaxLimit",
      "configValues": [
        {
          "value": "2",
          "isChildPresent": false
        }
      ]
    },
    {
      "configName": "MyTasks-field-BFE",
      "configValues": [
        {
          "value": "casesToday~Cases Today",
          "isChildPresent": false
        },
        {
          "value": "cashTobeDepositied~Cash to be Deposited ",
          "isChildPresent": false
        },
        {
          "value": "ffContracts~FF Contracts",
          "isChildPresent": false
        },
        {
          "value": "is30Plus6MOBContracts~30+6 MOB Contracts",
          "isChildPresent": false
        },
        {
          "value": "stage3Contracts~Stage 3 contracts",
          "isChildPresent": false
        },
        {
          "value": "is3PlusBrokenPTP~3 Broken PTPs",
          "isChildPresent": false
        }
      ]
    },
    {
      "configName": "PersonContacted",
      "configValues": [
        {
          "value": "Customer",
          "isChildPresent": false
        },
        {
          "value": "Customer Relative / Friend/ Other",
          "isChildPresent": false
        },
        {
          "value": "Office Staff",
          "isChildPresent": false
        },
        {
          "value": "Neighbour",
          "isChildPresent": false
        },
        {
          "value": "Co- Borrower",
          "isChildPresent": false
        },
        {
          "value": "Guarantor",
          "isChildPresent": false
        },
        {
          "value": "No Contact",
          "isChildPresent": false
        }
      ]
    },
    {
      "configName": "viewSOAContractNotExist",
      "configValues": [
        {
          "value": "ContractNotExist.html",
          "isChildPresent": false
        }
      ]
    },
    {
      "configName": "MyTasks-field-CNP",
      "configValues": [
        {
          "value": "casesToday~Cases Today",
          "isChildPresent": false
        },
        {
          "value": "cashTobeDepositied~Cash to be Deposited",
          "isChildPresent": false
        },
        {
          "value": "ageing3FF~Ageing 3 FF",
          "isChildPresent": false
        },
        {
          "value": "is3PlusBrokenPTP~3 Broken PTPs",
          "isChildPresent": false
        },
        {
          "value": "ageing4to12FF~Ageing 4-12 FF",
          "isChildPresent": false
        }
      ]
    },
    {
      "configName": "MyTasks-field-CBD",
      "configValues": [
        {
          "value": "casesToday~Cases Today",
          "isChildPresent": false
        },
        {
          "value": "cashTobeDepositied~Cash to be Deposited ",
          "isChildPresent": false
        },
        {
          "value": "is3PlusBrokenPTP~3 Broken PTPs",
          "isChildPresent": false
        },
        {
          "value": "repoStockCount~Repo Stock ",
          "isChildPresent": false
        }
      ]
    },
    {
      "configName": "ProofOfVisit",
      "configValues": [
        {
          "value": "Factory photo",
          "isChildPresent": false
        },
        {
          "value": "House photo",
          "isChildPresent": false
        },
        {
          "value": "Shop photo",
          "isChildPresent": false
        },
        {
          "value": "Warehouse photo",
          "isChildPresent": false
        },
        {
          "value": "Other",
          "isChildPresent": false
        }
      ]
    },
    {
      "configName": "MyTasks-field-BLM",
      "configValues": [
        {
          "value": "casesToday~Cases Today",
          "isChildPresent": false
        },
        {
          "value": "cashTobeDepositied~Cash to be Deposited ",
          "isChildPresent": false
        },
        {
          "value": "ffContracts~FF Contracts",
          "isChildPresent": false
        },
        {
          "value": "is30Plus6MOBContracts~30+6 MOB Contracts",
          "isChildPresent": false
        },
        {
          "value": "is3PlusBrokenPTP~3 Broken PTPs",
          "isChildPresent": false
        }
      ]
    },
    {
      "configName": "VehicleWith",
      "configValues": [
        {
          "value": "Customer",
          "isChildPresent": false
        },
        {
          "value": "Customer Family/ Relative/ Friend/Other",
          "isChildPresent": false
        },
        {
          "value": "RTO/ Police",
          "isChildPresent": false
        },
        {
          "value": "Forest Department",
          "isChildPresent": false
        },
        {
          "value": "Dealership/ Workshop",
          "isChildPresent": false
        },
        {
          "value": "Co borrower",
          "isChildPresent": false
        },
        {
          "value": "Guarantor",
          "isChildPresent": false
        },
        {
          "value": "Abandon/ Road Side",
          "isChildPresent": false
        }
      ]
    },
    {
      "configName": "kMaxFileLengthForAttactment",
      "configValues": [
        {
          "value": "4",
          "isChildPresent": false
        }
      ]
    },
    {
      "configName": "Performance-field-CSB",
      "configValues": [
        {
          "value": "cdEfficiency~CD efficiency~percent",
          "isChildPresent": false
        },
        {
          "value": "cdDueCount~CD due count~percent",
          "isChildPresent": false
        },
        {
          "value": "ageing0PerfPercent~Ageing  0 FF~percent",
          "isChildPresent": false
        },
        {
          "value": "ageing1plusFFPercnet~Ageing  1+ FF~percent",
          "isChildPresent": false
        }
      ]
    },
    {
      "configName": "chequeDdDueDayMaxLimit",
      "configValues": [
        {
          "value": "4",
          "isChildPresent": false
        }
      ]
    },
    {
      "configName": "MyTasks-field-CSB",
      "configValues": [
        {
          "value": "casesToday~Cases Today",
          "isChildPresent": false
        },
        {
          "value": "cashTobeDepositied~Cash to be Deposited ",
          "isChildPresent": false
        },
        {
          "value": "is3PlusBrokenPTP~3 Broken PTPs",
          "isChildPresent": false
        },
        {
          "value": "ageing2FF~Ageing 2 FF",
          "isChildPresent": false
        },
        {
          "value": "unpaidCCcases~Unpaid CC cases",
          "isChildPresent": false
        },
        {
          "value": "fiAssigned~FI Assigned",
          "isChildPresent": false
        }
      ]
    },
    {
      "configName": "Performance-field-BSO",
      "configValues": [
        {
          "value": "collectionEfficiency~Collection efficiency~percent",
          "isChildPresent": false
        },
        {
          "value": "cdEfficiency~CD efficiency~percent",
          "isChildPresent": false
        },
        {
          "value": "ageing1FFPercnet~Ageing 1 FF~percent",
          "isChildPresent": false
        },
        {
          "value": "pnpaCount~PNPA count resolution~percent",
          "isChildPresent": false
        }
      ]
    }
  ]
}''';

final successResponse = ConfigResponseModel(
  status: "success",
  data: [
    ConfigResponseData(
      configName: "Autofin transaction types",
      configValues: [
        ConfigResponseDataValue(
          value: "Cheque return charges",
          isChildPresent: false,
        ),
        ConfigResponseDataValue(
          value: "Legal charges",
          isChildPresent: false,
        ),
        ConfigResponseDataValue(
          value: "Vehicle release charges",
          isChildPresent: false,
        ),
        ConfigResponseDataValue(
          value: "Installment amount",
          isChildPresent: false,
        ),
        ConfigResponseDataValue(
          value: "AIC",
          isChildPresent: false,
        ),
        ConfigResponseDataValue(
          value: "Cash handling charges",
          isChildPresent: false,
        ),
        ConfigResponseDataValue(
          value: "Travel debt",
          isChildPresent: false,
        ),
        ConfigResponseDataValue(
          value: "Insurance",
          isChildPresent: true,
          children: [
            ConfigResponseDataValue(
              value: "MLS",
              isChildPresent: false,
            ),
            ConfigResponseDataValue(
              value: "MAS",
              isChildPresent: false,
            ),
            ConfigResponseDataValue(
              value: "Motor",
              isChildPresent: false,
            ),
          ],
        ),
      ],
    ),
    ConfigResponseData(
      configName: "finOne transaction types",
      configValues: [
        ConfigResponseDataValue(
          value: "Travel debt",
          isChildPresent: false,
        ),
        ConfigResponseDataValue(
          value: "Total overdue amount",
          isChildPresent: false,
        ),
        ConfigResponseDataValue(
          value: "Insurance",
          isChildPresent: true,
          children: [
            ConfigResponseDataValue(
              value: "MLS",
              isChildPresent: false,
            ),
            ConfigResponseDataValue(
              value: "MAS",
              isChildPresent: false,
            ),
            ConfigResponseDataValue(
              value: "Motor",
              isChildPresent: false,
            ),
          ],
        ),
      ],
    ),
    ConfigResponseData(
      configName: "kTravelDebtExceedLimit",
      configValues: [
        ConfigResponseDataValue(
          value: "500",
          isChildPresent: false,
        ),
      ],
    ),
    ConfigResponseData(
      configName: "Performance-field-BFE",
      configValues: [
        ConfigResponseDataValue(
          value: "collectionEfficiency~Collection efficiency~percent",
          isChildPresent: false,
        ),
        ConfigResponseDataValue(
          value: "cdEfficiency~CD efficiency~percent",
          isChildPresent: false,
        ),
        ConfigResponseDataValue(
          value: "is30Plus6MOB~30+6 MOB~percent",
          isChildPresent: false,
        ),
        ConfigResponseDataValue(
          value: "nilOdPercent~Nil OD to Live cases~percent",
          isChildPresent: false,
        ),
      ],
    ),
    ConfigResponseData(
      configName: "AutoFin transactions codes",
      configValues: [
        ConfigResponseDataValue(
          value: "CHEQUE RETURN CHARGES ~ 150 ",
          isChildPresent: false,
        ),
        ConfigResponseDataValue(
          value: "LEGAL CHARGES ~ 211 ",
          isChildPresent: false,
        ),
        ConfigResponseDataValue(
          value: "VEHICLE RELEASE CHARGES ~ 258 ",
          isChildPresent: false,
        ),
        ConfigResponseDataValue(
          value: "INSTALLMENT AMOUNT ~ 27 ",
          isChildPresent: false,
        ),
        ConfigResponseDataValue(
          value: "AIC ~ 5 ",
          isChildPresent: false,
        ),
        ConfigResponseDataValue(
          value: "CASH HANDLING CHARGES ~ 0 ",
          isChildPresent: false,
        ),
        ConfigResponseDataValue(
          value: "TRAVEL DEBT ~ 123 ",
          isChildPresent: false,
        ),
        ConfigResponseDataValue(
          value: "INSURANCE",
          isChildPresent: true,
          children: [
            ConfigResponseDataValue(
              value: "MLS ~ 39",
              isChildPresent: false,
            ),
            ConfigResponseDataValue(
              value: "MAS ~ 0",
              isChildPresent: false,
            ),
            ConfigResponseDataValue(
              value: "MOTOR ~ 0",
              isChildPresent: false,
            ),
          ],
        ),
      ],
    ),
    ConfigResponseData(
      configName: "kFEsOfflineNoOfRecipeCollectionLimit",
      configValues: [
        ConfigResponseDataValue(
          value: "7",
          isChildPresent: false,
        ),
      ],
    ),
    ConfigResponseData(
      configName: "Performance-field-BLM",
      configValues: [
        ConfigResponseDataValue(
          value: "collectionEfficiency~Collection efficiency~percent",
          isChildPresent: false,
        ),
        ConfigResponseDataValue(
          value: "cdEfficiency~CD efficiency~percent",
          isChildPresent: false,
        ),
        ConfigResponseDataValue(
          value: "forwardFlowCases~Forward Flow~percent",
          isChildPresent: false,
        ),
        ConfigResponseDataValue(
          value: "is30Plus6MOB~30+6 MOB~percent",
          isChildPresent: false,
        ),
      ],
    ),
    ConfigResponseData(
      configName: "Performance-field-CNP",
      configValues: [
        ConfigResponseDataValue(
          value: "collectionEfficiency~Collection efficiency~percent",
          isChildPresent: false,
        ),
        ConfigResponseDataValue(
          value: "pnpaCount~PNPA count resolution~percent",
          isChildPresent: false,
        ),
        ConfigResponseDataValue(
          value: "ageing3FF~Ageing 3 FF~percent",
          isChildPresent: false,
        ),
        ConfigResponseDataValue(
          value: "npaResolution~NPA Resolution~percent",
          isChildPresent: false,
        ),
      ],
    ),
    ConfigResponseData(
      configName: "Performance-field-CBD",
      configValues: [
        ConfigResponseDataValue(
          value: "collected~Collected~amount",
          isChildPresent: false,
        ),
        ConfigResponseDataValue(
          value: "bdBook~BD book~amount",
          isChildPresent: false,
        ),
      ],
    ),
    ConfigResponseData(
      configName: "MyTasks-field-BSO",
      configValues: [
        ConfigResponseDataValue(
          value: "casesToday~Cases Today",
          isChildPresent: false,
        ),
        ConfigResponseDataValue(
          value: "cashTobeDepositied~Cash to be Deposited ",
          isChildPresent: false,
        ),
        ConfigResponseDataValue(
          value: "ageing1FF~Ageing 1 FF",
          isChildPresent: false,
        ),
      ],
    ),
    ConfigResponseData(
      configName: "kAddCommentsMaxLength",
      configValues: [
        ConfigResponseDataValue(
          value: "500",
          isChildPresent: false,
        ),
      ],
    ),
    ConfigResponseData(
      configName: "FinOne transactions codes",
      configValues: [
        ConfigResponseDataValue(
          value: "TRAVEL DEBT ~ 20123",
          isChildPresent: false,
        ),
        ConfigResponseDataValue(
          value: "TOTAL OVERDUE AMOUNT ~ 9",
          isChildPresent: false,
        ),
      ],
    ),
    ConfigResponseData(
      configName: "viewSOASuccessFileName",
      configValues: [
        ConfigResponseDataValue(
          value: "Success.html",
          isChildPresent: false,
        ),
      ],
    ),
    ConfigResponseData(
      configName: "denomination",
      configValues: [
        ConfigResponseDataValue(
          value: "Success.html",
          isChildPresent: false,
        ),
      ],
    ),
    ConfigResponseData(
      configName: "MyTasks-field-BAU",
      configValues: [
        ConfigResponseDataValue(
          value: "Success.html",
          isChildPresent: false,
        ),
      ],
    ),
    ConfigResponseData(
      configName: "Performance-field-BRE",
      configValues: [
        ConfigResponseDataValue(
          value: "Success.html",
          isChildPresent: false,
        ),
      ],
    ),
    ConfigResponseData(
      configName: "Performance-field-BCV",
      configValues: [
        ConfigResponseDataValue(
          value: "Success.html",
          isChildPresent: false,
        ),
      ],
    ),
    ConfigResponseData(
      configName: "MyTasks-field-CHB",
      configValues: [
        ConfigResponseDataValue(
          value: "Success.html",
          isChildPresent: false,
        ),
      ],
    ),
    ConfigResponseData(
      configName: "Helpdesk issue Types",
      configValues: [
        ConfigResponseDataValue(
          value: "Insurance",
          isChildPresent: true,
          children: [
            ConfigResponseDataValue(
              value: "MLS",
              isChildPresent: false,
            ),
            ConfigResponseDataValue(
              value: "MAS",
              isChildPresent: false,
            ),
            ConfigResponseDataValue(
              value: "Motor",
              isChildPresent: false,
            ),
          ],
        ),
      ],
    ),
    ConfigResponseData(
      configName: "kDailyCashCollectionLimit",
      configValues: [
        ConfigResponseDataValue(
          value: "Success.html",
          isChildPresent: false,
        ),
      ],
    ),
    ConfigResponseData(
      configName: "Performance-field-BAU",
      configValues: [
        ConfigResponseDataValue(
          value: "Success.html",
          isChildPresent: false,
        ),
      ],
    ),
    ConfigResponseData(
      configName: "Performance-field-CHB",
      configValues: [
        ConfigResponseDataValue(
          value: "Success.html",
          isChildPresent: false,
        ),
      ],
    ),
    ConfigResponseData(
      configName: "MyTasks-field-BRE",
      configValues: [
        ConfigResponseDataValue(
          value: "collectionEfficiency~Collection efficiency~percent",
          isChildPresent: false,
        ),
        ConfigResponseDataValue(
          value: "cdEfficiency~CD efficiency~percent",
          isChildPresent: false,
        ),
        ConfigResponseDataValue(
          value: "ageing1FFPercnet~Ageing 1 FF~percent",
          isChildPresent: false,
        ),
        ConfigResponseDataValue(
          value: "pnpaCount~PNPA count resolution~percent",
          isChildPresent: false,
        ),
      ],
    ),
    ConfigResponseData(
      configName: "MyTasks-field-BCV",
      configValues: [
        ConfigResponseDataValue(
          value: "collectionEfficiency~Collection efficiency~percent",
          isChildPresent: false,
        ),
        ConfigResponseDataValue(
          value: "cdEfficiency~CD efficiency~percent",
          isChildPresent: false,
        ),
        ConfigResponseDataValue(
          value: "ageing1FFPercnet~Ageing 1 FF~percent",
          isChildPresent: false,
        ),
        ConfigResponseDataValue(
          value: "pnpaCount~PNPA count resolution~percent",
          isChildPresent: false,
        ),
      ],
    ),
    ConfigResponseData(
      configName: "kFEsOfflineAmountCollectionLimit",
      configValues: [
        ConfigResponseDataValue(
          value: "collectionEfficiency~Collection efficiency~percent",
          isChildPresent: false,
        ),
        ConfigResponseDataValue(
          value: "cdEfficiency~CD efficiency~percent",
          isChildPresent: false,
        ),
        ConfigResponseDataValue(
          value: "ageing1FFPercnet~Ageing 1 FF~percent",
          isChildPresent: false,
        ),
        ConfigResponseDataValue(
          value: "pnpaCount~PNPA count resolution~percent",
          isChildPresent: false,
        ),
      ],
    ),
    ConfigResponseData(
      configName: "supportedFormat",
      configValues: [
        ConfigResponseDataValue(
          value: "collectionEfficiency~Collection efficiency~percent",
          isChildPresent: false,
        ),
        ConfigResponseDataValue(
          value: "cdEfficiency~CD efficiency~percent",
          isChildPresent: false,
        ),
        ConfigResponseDataValue(
          value: "ageing1FFPercnet~Ageing 1 FF~percent",
          isChildPresent: false,
        ),
        ConfigResponseDataValue(
          value: "pnpaCount~PNPA count resolution~percent",
          isChildPresent: false,
        ),
      ],
    ),
    ConfigResponseData(
      configName: "cashDueDayMaxLimit",
      configValues: [
        ConfigResponseDataValue(
          value: "collectionEfficiency~Collection efficiency~percent",
          isChildPresent: false,
        ),
        ConfigResponseDataValue(
          value: "cdEfficiency~CD efficiency~percent",
          isChildPresent: false,
        ),
        ConfigResponseDataValue(
          value: "ageing1FFPercnet~Ageing 1 FF~percent",
          isChildPresent: false,
        ),
        ConfigResponseDataValue(
          value: "pnpaCount~PNPA count resolution~percent",
          isChildPresent: false,
        ),
      ],
    ),
    ConfigResponseData(
      configName: "MyTasks-field-BFE",
      configValues: [
        ConfigResponseDataValue(
          value: "collectionEfficiency~Collection efficiency~percent",
          isChildPresent: false,
        ),
        ConfigResponseDataValue(
          value: "cdEfficiency~CD efficiency~percent",
          isChildPresent: false,
        ),
        ConfigResponseDataValue(
          value: "ageing1FFPercnet~Ageing 1 FF~percent",
          isChildPresent: false,
        ),
        ConfigResponseDataValue(
          value: "pnpaCount~PNPA count resolution~percent",
          isChildPresent: false,
        ),
      ],
    ),
    ConfigResponseData(
      configName: "PersonContacted",
      configValues: [
        ConfigResponseDataValue(
          value: "collectionEfficiency~Collection efficiency~percent",
          isChildPresent: false,
        ),
        ConfigResponseDataValue(
          value: "cdEfficiency~CD efficiency~percent",
          isChildPresent: false,
        ),
        ConfigResponseDataValue(
          value: "ageing1FFPercnet~Ageing 1 FF~percent",
          isChildPresent: false,
        ),
        ConfigResponseDataValue(
          value: "pnpaCount~PNPA count resolution~percent",
          isChildPresent: false,
        ),
      ],
    ),
    ConfigResponseData(
      configName: "viewSOAContractNotExist",
      configValues: [
        ConfigResponseDataValue(
          value: "collectionEfficiency~Collection efficiency~percent",
          isChildPresent: false,
        ),
        ConfigResponseDataValue(
          value: "cdEfficiency~CD efficiency~percent",
          isChildPresent: false,
        ),
        ConfigResponseDataValue(
          value: "ageing1FFPercnet~Ageing 1 FF~percent",
          isChildPresent: false,
        ),
        ConfigResponseDataValue(
          value: "pnpaCount~PNPA count resolution~percent",
          isChildPresent: false,
        ),
      ],
    ),
    ConfigResponseData(
      configName: "MyTasks-field-CNP",
      configValues: [
        ConfigResponseDataValue(
          value: "collectionEfficiency~Collection efficiency~percent",
          isChildPresent: false,
        ),
        ConfigResponseDataValue(
          value: "cdEfficiency~CD efficiency~percent",
          isChildPresent: false,
        ),
        ConfigResponseDataValue(
          value: "ageing1FFPercnet~Ageing 1 FF~percent",
          isChildPresent: false,
        ),
        ConfigResponseDataValue(
          value: "pnpaCount~PNPA count resolution~percent",
          isChildPresent: false,
        ),
      ],
    ),
    ConfigResponseData(
      configName: "MyTasks-field-CBD",
      configValues: [
        ConfigResponseDataValue(
          value: "collectionEfficiency~Collection efficiency~percent",
          isChildPresent: false,
        ),
        ConfigResponseDataValue(
          value: "cdEfficiency~CD efficiency~percent",
          isChildPresent: false,
        ),
        ConfigResponseDataValue(
          value: "ageing1FFPercnet~Ageing 1 FF~percent",
          isChildPresent: false,
        ),
        ConfigResponseDataValue(
          value: "pnpaCount~PNPA count resolution~percent",
          isChildPresent: false,
        ),
      ],
    ),
    ConfigResponseData(
      configName: "ProofOfVisit",
      configValues: [
        ConfigResponseDataValue(
          value: "collectionEfficiency~Collection efficiency~percent",
          isChildPresent: false,
        ),
        ConfigResponseDataValue(
          value: "cdEfficiency~CD efficiency~percent",
          isChildPresent: false,
        ),
        ConfigResponseDataValue(
          value: "ageing1FFPercnet~Ageing 1 FF~percent",
          isChildPresent: false,
        ),
        ConfigResponseDataValue(
          value: "pnpaCount~PNPA count resolution~percent",
          isChildPresent: false,
        ),
      ],
    ),
    ConfigResponseData(
      configName: "MyTasks-field-BLM",
      configValues: [
        ConfigResponseDataValue(
          value: "collectionEfficiency~Collection efficiency~percent",
          isChildPresent: false,
        ),
        ConfigResponseDataValue(
          value: "cdEfficiency~CD efficiency~percent",
          isChildPresent: false,
        ),
        ConfigResponseDataValue(
          value: "ageing1FFPercnet~Ageing 1 FF~percent",
          isChildPresent: false,
        ),
        ConfigResponseDataValue(
          value: "pnpaCount~PNPA count resolution~percent",
          isChildPresent: false,
        ),
      ],
    ),
    ConfigResponseData(
      configName: "VehicleWith",
      configValues: [
        ConfigResponseDataValue(
          value: "collectionEfficiency~Collection efficiency~percent",
          isChildPresent: false,
        ),
        ConfigResponseDataValue(
          value: "cdEfficiency~CD efficiency~percent",
          isChildPresent: false,
        ),
        ConfigResponseDataValue(
          value: "ageing1FFPercnet~Ageing 1 FF~percent",
          isChildPresent: false,
        ),
        ConfigResponseDataValue(
          value: "pnpaCount~PNPA count resolution~percent",
          isChildPresent: false,
        ),
      ],
    ),
    ConfigResponseData(
      configName: "kMaxFileLengthForAttactment",
      configValues: [
        ConfigResponseDataValue(
          value: "collectionEfficiency~Collection efficiency~percent",
          isChildPresent: false,
        ),
        ConfigResponseDataValue(
          value: "cdEfficiency~CD efficiency~percent",
          isChildPresent: false,
        ),
        ConfigResponseDataValue(
          value: "ageing1FFPercnet~Ageing 1 FF~percent",
          isChildPresent: false,
        ),
        ConfigResponseDataValue(
          value: "pnpaCount~PNPA count resolution~percent",
          isChildPresent: false,
        ),
      ],
    ),
    ConfigResponseData(
      configName: "Performance-field-CSB",
      configValues: [
        ConfigResponseDataValue(
          value: "collectionEfficiency~Collection efficiency~percent",
          isChildPresent: false,
        ),
        ConfigResponseDataValue(
          value: "cdEfficiency~CD efficiency~percent",
          isChildPresent: false,
        ),
        ConfigResponseDataValue(
          value: "ageing1FFPercnet~Ageing 1 FF~percent",
          isChildPresent: false,
        ),
        ConfigResponseDataValue(
          value: "pnpaCount~PNPA count resolution~percent",
          isChildPresent: false,
        ),
      ],
    ),
    ConfigResponseData(
      configName: "chequeDdDueDayMaxLimit",
      configValues: [
        ConfigResponseDataValue(
          value: "collectionEfficiency~Collection efficiency~percent",
          isChildPresent: false,
        ),

      ],
    ),
    ConfigResponseData(
      configName: "MyTasks-field-CSB",
      configValues: [
        ConfigResponseDataValue(
          value: "collectionEfficiency~Collection efficiency~percent",
          isChildPresent: false,
        ),
        ConfigResponseDataValue(
          value: "cdEfficiency~CD efficiency~percent",
          isChildPresent: false,
        ),
        ConfigResponseDataValue(
          value: "ageing1FFPercnet~Ageing 1 FF~percent",
          isChildPresent: false,
        ),
        ConfigResponseDataValue(
          value: "pnpaCount~PNPA count resolution~percent",
          isChildPresent: false,
        ),
      ],
    ),
    ConfigResponseData(
      configName: "Performance-field-BSO",
      configValues: [
        ConfigResponseDataValue(
          value: "collectionEfficiency~Collection efficiency~percent",
          isChildPresent: false,
        ),
        ConfigResponseDataValue(
          value: "cdEfficiency~CD efficiency~percent",
          isChildPresent: false,
        ),
        ConfigResponseDataValue(
          value: "ageing1FFPercnet~Ageing 1 FF~percent",
          isChildPresent: false,
        ),
        ConfigResponseDataValue(
          value: "pnpaCount~PNPA count resolution~percent",
          isChildPresent: false,
        ),
      ],
    ),

  ],
);


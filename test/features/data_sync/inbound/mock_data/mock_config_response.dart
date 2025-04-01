import "dart:convert";

import "package:fos_collection/features/data_sync/inbound/data/models/config_response_model.dart";

final configRespJsonStringSuccess = '''{
  "status": "success",
  "data": [
    {
      "configName": "MyTasks-field-BFE-ABM",
      "configValues": [
        {
          "value": "settlementRequest~Settlement request",
          "isChildPresent": false
        },
        {
          "value": "visitRequests~Visit requests",
          "isChildPresent": false
        },
        {
          "value": "legalSuggested~Legal suggested",
          "isChildPresent": false
        },
        {
          "value": "repoSuggested~Repo suggested",
          "isChildPresent": false
        }
      ]
    },
    {
      "configName": "Performance-field-BSO-ABM",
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
    },
    {
      "configName": "FinOne transactions codes",
      "configValues": [
        {
          "value": "CHEQUE RETURN CHARGES ~ 8 ",
          "isChildPresent": false
        },
        {
          "value": "LEGAL CHARGES ~ 586 ",
          "isChildPresent": false
        },
        {
          "value": "VEHICLE RELEASE CHARGES ~ 20258 ",
          "isChildPresent": false
        },
        {
          "value": "INSTALLMENT AMOUNT ~ 9 ",
          "isChildPresent": false
        },
        {
          "value": "AIC ~ 7 ",
          "isChildPresent": false
        },
        {
          "value": "SETTLEMENT PRECLOSURE AMOUNT ~ 12 ",
          "isChildPresent": false
        },
        {
          "value": "OTHER CHARGES RECEIVED-NON IHM ~ 20079 ",
          "isChildPresent": false
        },
        {
          "value": "TRAVEL DEBT ~ 20123",
          "isChildPresent": false
        },
        {
          "children": [
            {
              "value": "MLS-KOTAK LIFE INSURANCE ~ 232",
              "isChildPresent": false
            },
            {
              "value": "MOTOR INSURANCE ~ 238",
              "isChildPresent": false
            },
            {
              "value": "MAS-CARE INSURANCE ~ 289",
              "isChildPresent": false
            },
            {
              "value": "MAS-NIVBUPA INSURANCE ~ 296",
              "isChildPresent": false
            },
            {
              "value": "MLS-MAXLIFE INSURANCE ~ 3051",
              "isChildPresent": false
            }
          ],
          "value": "FINNONE_CODES ~ Insurance",
          "isChildPresent": true
        }
      ]
    },
    {
      "configName": "Performance-field-CBD-ABM-Dashboard",
      "configValues": [
        {
          "value": "incentive~Incentive~amount",
          "isChildPresent": false
        },
        {
          "value": "amountCollected~Collected~amount",
          "isChildPresent": false
        },
        {
          "value": "bdBook~BD book~amount",
          "isChildPresent": false
        },
        {
          "value": "employeesOnZeroCollection~Employees on zero collection~yesOrNo",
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
      "configName": "MyTasks-field-CHB",
      "configValues": [
        {
          "value": "is3PlusBrokenPTP~3+ Broken PTPs",
          "isChildPresent": false
        },
        {
          "value": "casesToday~Cases Today",
          "isChildPresent": false
        },
        {
          "value": "cashTobeDepositied~Cash to be Deposited~amount",
          "isChildPresent": false
        },
        {
          "value": "ageing3FF~Ageing 3 FF",
          "isChildPresent": false
        },
        {
          "value": "ageing2FF~Ageing 2 FF",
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
      "configName": "Performance-field-CHB-ABM-Dashboard",
      "configValues": [
        {
          "value": "incentive~Incentive~amount",
          "isChildPresent": false
        },
        {
          "value": "collectionEfficiencyPercent~Collection efficiency~percent",
          "isChildPresent": false
        },
        {
          "value": "pnpaCount~PNPA count resolution~percent",
          "isChildPresent": false
        },
        {
          "value": "ageing2FFPercent~Ageing 2 FF~percent",
          "isChildPresent": false
        },
        {
          "value": "ageing3FFPercent~Ageing 3 FF~percent",
          "isChildPresent": false
        }
      ]
    },
    {
      "configName": "MyTasks-field-CSB-ABM",
      "configValues": [
        {
          "value": "settlementRequest~Settlement request",
          "isChildPresent": false
        },
        {
          "value": "visitRequests~Visit requests",
          "isChildPresent": false
        },
        {
          "value": "legalSuggested~Legal suggested",
          "isChildPresent": false
        },
        {
          "value": "repoSuggested~Repo suggested",
          "isChildPresent": false
        }
      ]
    },
    {
      "configName": "MyTasks-field-RTL",
      "configValues": [
        {
          "value": "ageing1FF~Ageing 1 FF",
          "isChildPresent": false
        },
        {
          "value": "casesToday~Cases Today",
          "isChildPresent": false
        },
        {
          "value": "cashTobeDepositied~Cash to be Deposited~amount",
          "isChildPresent": false
        },
        {
          "value": "ageing2FF~Ageing 2 FF",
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
      "configName": "AddressMaxLength",
      "configValues": [
        {
          "value": "500",
          "isChildPresent": false
        }
      ]
    },
    {
      "configName": "Performance-field-BRE-ABM-Dashboard",
      "configValues": [
        {
          "value": "incentive~Incentive~amount",
          "isChildPresent": false
        },
        {
          "value": "collectionEfficiencyPercent~Collection efficiency~percent",
          "isChildPresent": false
        },
        {
          "value": "cdEfficiencyPercent~CD efficiency~percent",
          "isChildPresent": false
        },
        {
          "value": "fwdFlowPercent~Forward Flow~percent",
          "isChildPresent": false
        },
        {
          "value": "is30Plus6Mob~30+6 MOB~percent",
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
          "value": "Co-borrower",
          "isChildPresent": false
        },
        {
          "value": "Customer Family/Relative/ Friend/Other",
          "isChildPresent": false
        },
        {
          "value": "Guarantor",
          "isChildPresent": false
        },
        {
          "value": "Neighbour",
          "isChildPresent": false
        },
        {
          "value": "Office staff",
          "isChildPresent": false
        },
        {
          "value": "No contact",
          "isChildPresent": false
        }
      ]
    },
    {
      "configName": "MyTasks-field-CNP",
      "configValues": [
        {
          "value": "is3PlusBrokenPTP~3+ Broken PTPs",
          "isChildPresent": false
        },
        {
          "value": "casesToday~Cases Today",
          "isChildPresent": false
        },
        {
          "value": "cashTobeDepositied~Cash to be Deposited~amount",
          "isChildPresent": false
        },
        {
          "value": "ageing3FF~Ageing 3 FF",
          "isChildPresent": false
        },
        {
          "value": "ageing4to12FF~Ageing 4-12 FF",
          "isChildPresent": false
        }
      ]
    },
    {
      "configName": "MyTasks-field-RCV",
      "configValues": [
        {
          "value": "casesToday~Cases Today",
          "isChildPresent": false
        },
        {
          "value": "cashTobeDepositied~Cash to be Deposited~amount",
          "isChildPresent": false
        },
        {
          "value": "ageing1FF~Ageing 1 FF",
          "isChildPresent": false
        },
        {
          "value": "ageing2FF~Ageing 2 FF",
          "isChildPresent": false
        },
        {
          "value": "ageing2FF~Ageing 2 FF",
          "isChildPresent": false
        },
        {
          "value": "is3PlusBrokenPTP~3 Broken PTPs",
          "isChildPresent": false
        }
      ]
    },
    {
      "configName": "MyTasks-field-BLM",
      "configValues": [
        {
          "value": "is3PlusBrokenPTP~3+ Broken PTPs",
          "isChildPresent": false
        },
        {
          "value": "casesToday~Cases Today",
          "isChildPresent": false
        },
        {
          "value": "cashTobeDepositied~Cash to be Deposited~amount",
          "isChildPresent": false
        },
        {
          "value": "ffContracts~FF Contracts",
          "isChildPresent": false
        },
        {
          "value": "is30Plus6MOBContracts~30+6 MOB Contracts",
          "isChildPresent": false
        }
      ]
    },
    {
      "configName": "Performance-field-BSO-ABM-Dashboard",
      "configValues": [
        {
          "value": "incentive~Incentive~amount",
          "isChildPresent": false
        },
        {
          "value": "collectionEfficiencyPercent~Collection efficiency~percent",
          "isChildPresent": false
        },
        {
          "value": "cdEfficiencyPercent~CD efficiency~percent",
          "isChildPresent": false
        },
        {
          "value": "ageing1FFPercent~Ageing 1 FF~percent",
          "isChildPresent": false
        },
        {
          "value": "pnpaCount~PNPA count resolution~percent",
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
      "configName": "Performance-field-LDL",
      "configValues": [
        {
          "value": "bdBook~BD book~amount",
          "isChildPresent": false
        },
        {
          "value": "collected~Collected~amount",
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
      "configName": "Performance-field-RPV",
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
          "value": "pnpaCount~PNPA count resolution~percent",
          "isChildPresent": false
        },
        {
          "value": "ageing1FFPercnet~Ageing 1 FF~percent",
          "isChildPresent": false
        },
        {
          "value": "ageing2FF~Ageing 2 FF~percent",
          "isChildPresent": false
        },
        {
          "value": "ageing3FF~Ageing 3 FF~percent",
          "isChildPresent": false
        }
      ]
    },
    {
      "configName": "PhoneNumberMaxLength",
      "configValues": [
        {
          "value": "10",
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
      "configName": "Performance-field-RTL-ABM-Dashboard",
      "configValues": [
        {
          "value": "incentive~Incentive~amount",
          "isChildPresent": false
        },
        {
          "value": "collectionEfficiencyPercent~Collection efficiency~percent",
          "isChildPresent": false
        },
        {
          "value": "pnpaCount~PNPA count resolution~percent",
          "isChildPresent": false
        },
        {
          "value": "cdEfficiencyPercent~CD efficiency~percent",
          "isChildPresent": false
        },
        {
          "value": "ageing1FFPercent~Ageing 1 FF~percent",
          "isChildPresent": false
        },
        {
          "value": "ageing2FFPercent~Ageing 2 FF~percent",
          "isChildPresent": false
        },
        {
          "value": "ageing3FFPercent~Ageing 3 FF~percent",
          "isChildPresent": false
        }
      ]
    },
    {
      "configName": "Performance-field-RCV",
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
          "value": "pnpaCount~PNPA count resolution~percent",
          "isChildPresent": false
        },
        {
          "value": "ageing1FFPercnet~Ageing 1 FF~percent",
          "isChildPresent": false
        },
        {
          "value": "ageing2FFPercnet~Ageing 2 FF~percent",
          "isChildPresent": false
        },
        {
          "value": "ageing3FFPercnet~Ageing 3 FF~percent",
          "isChildPresent": false
        }
      ]
    },
    {
      "configName": "Performance-field-RTL",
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
          "value": "pnpaCount~PNPA count resolution~percent",
          "isChildPresent": false
        },
        {
          "value": "ageing1FFPercnet~Ageing 1 FF~percent",
          "isChildPresent": false
        },
        {
          "value": "ageing2FF~Ageing 2 FF~percent",
          "isChildPresent": false
        },
        {
          "value": "ageing3FF~Ageing 3 FF~percent",
          "isChildPresent": false
        }
      ]
    },
    {
      "configName": "Performance-field-RTL-ABM",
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
          "value": "pnpaCount~PNPA count resolution~percent",
          "isChildPresent": false
        },
        {
          "value": "ageing1FFPercnet~Ageing 1 FF~percent",
          "isChildPresent": false
        },
        {
          "value": "ageing2FF~Ageing 2 FF~percent",
          "isChildPresent": false
        },
        {
          "value": "ageing3FF~Ageing 3 FF~percent",
          "isChildPresent": false
        }
      ]
    },
    {
      "configName": "Performance-field-BLM-ABM-Dashboard",
      "configValues": [
        {
          "value": "incentive~Incentive~amount",
          "isChildPresent": false
        },
        {
          "value": "collectionEfficiencyPercent~Collection efficiency~percent",
          "isChildPresent": false
        },
        {
          "value": "cdEfficiencyPercent~CD efficiency~percent",
          "isChildPresent": false
        },
        {
          "value": "fwdFlowPercent~Forward Flow~percent",
          "isChildPresent": false
        },
        {
          "value": "is30Plus6Mob~30+6 MOB~percent",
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
      "configName": "Autofin transactions types - DL",
      "configValues": [
        {
          "children": [
            {
              "value": "Closed Contract Balance",
              "isChildPresent": false
            }
          ],
          "value": "Cheque - DL",
          "isChildPresent": true
        },
        {
          "children": [
            {
              "value": "Closed Contract Balance",
              "isChildPresent": false
            }
          ],
          "value": "DD - DL",
          "isChildPresent": true
        }
      ]
    },
    {
      "configName": "MyTasks-field-CHB-ABM",
      "configValues": [
        {
          "value": "settlementRequest~Settlement request",
          "isChildPresent": false
        },
        {
          "value": "visitRequests~Visit requests",
          "isChildPresent": false
        },
        {
          "value": "legalSuggested~Legal suggested",
          "isChildPresent": false
        },
        {
          "value": "repoSuggested~Repo suggested",
          "isChildPresent": false
        }
      ]
    },
    {
      "configName": "Performance-field-RCV-ABM",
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
          "value": "pnpaCount~PNPA count resolution~percent",
          "isChildPresent": false
        },
        {
          "value": "ageing1FFPercnet~Ageing 1 FF~percent",
          "isChildPresent": false
        },
        {
          "value": "ageing2FFPercnet~Ageing 2 FF~percent",
          "isChildPresent": false
        },
        {
          "value": "ageing3FFPercnet~Ageing 3 FF~percent",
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
          "value": "earlyDelinquency~Early delinquency~percent",
          "isChildPresent": false
        },
        {
          "value": "nilOdPercent~Nil OD to Live cases~percent",
          "isChildPresent": false
        },
        {
          "value": "is30Plus6MOB~30+6 MOB~percent",
          "isChildPresent": false
        }
      ]
    },
    {
      "configName": "offlineUsageLockDays",
      "configValues": [
        {
          "value": "2",
          "isChildPresent": false
        }
      ]
    },
    {
      "configName": "claim-config",
      "configValues": [
        {
          "value": "modeOfTravel~2 Wheeler",
          "isChildPresent": false
        },
        {
          "value": "modeOfTravel~4 Wheeler",
          "isChildPresent": false
        },
        {
          "value": "visitPurpose~Customer",
          "isChildPresent": false
        },
        {
          "value": "visitPurpose~Others",
          "isChildPresent": false
        },
        {
          "children": [
            {
              "value": "subPurpose~RC~137",
              "isChildPresent": false
            },
            {
              "value": "subPurpose~Insurance~136",
              "isChildPresent": false
            },
            {
              "value": "subPurpose~Invoice~135",
              "isChildPresent": false
            },
            {
              "value": "subPurpose~RC ins~141",
              "isChildPresent": false
            },
            {
              "value": "subPurpose~RC, inv~140",
              "isChildPresent": false
            },
            {
              "value": "subPurpose~ins,inv~139",
              "isChildPresent": false
            },
            {
              "value": "subPurpose~All~138",
              "isChildPresent": false
            }
          ],
          "value": "purpose~PDD Collection~1",
          "isChildPresent": true
        },
        {
          "children": [
            {
              "value": "subPurpose~Legal doc colln~134",
              "isChildPresent": false
            }
          ],
          "value": "purpose~Legal Document Collection~3",
          "isChildPresent": true
        },
        {
          "children": [
            {
              "value": "subPurpose~Plesant~18",
              "isChildPresent": false
            },
            {
              "value": "subPurpose~Snow fall~17",
              "isChildPresent": false
            },
            {
              "value": "subPurpose~Rains Fear of~16",
              "isChildPresent": false
            },
            {
              "value": "subPurpose~Excess Rains Fear of  Floods~15",
              "isChildPresent": false
            },
            {
              "value": "subPurpose~Low Rains fear of drought~14",
              "isChildPresent": false
            },
            {
              "value": "subPurpose~Rains delayed crop postponed~13",
              "isChildPresent": false
            },
            {
              "value": "subPurpose~Rain in time good for sowing~12",
              "isChildPresent": false
            },
            {
              "value": "subPurpose~Humid~20",
              "isChildPresent": false
            },
            {
              "value": "subPurpose~No Rains Drought ~11",
              "isChildPresent": false
            },
            {
              "value": "subPurpose~Stormy~19",
              "isChildPresent": false
            }
          ],
          "value": "purpose~MONSOON UPDATE~6",
          "isChildPresent": true
        },
        {
          "children": [
            {
              "value": "subPurpose~Return to Home~22",
              "isChildPresent": false
            },
            {
              "value": "subPurpose~Return to office~21",
              "isChildPresent": false
            }
          ],
          "value": "purpose~Return to base~7",
          "isChildPresent": true
        },
        {
          "children": [
            {
              "value": "subPurpose~VIST TO BANK~26",
              "isChildPresent": false
            }
          ],
          "value": "purpose~VISIT TO BANK~8",
          "isChildPresent": true
        },
        {
          "children": [
            {
              "value": "subPurpose~VISIT TO STOCKYARD~24",
              "isChildPresent": false
            }
          ],
          "value": "purpose~VISIT TO STOCKYARD~9",
          "isChildPresent": true
        },
        {
          "children": [
            {
              "value": "subPurpose~DMT GO DIRECT~84",
              "isChildPresent": false
            },
            {
              "value": "subPurpose~DMT Loan Mela~92",
              "isChildPresent": false
            },
            {
              "value": "subPurpose~DMT GRAMSABHA~83",
              "isChildPresent": false
            },
            {
              "value": "subPurpose~DMT Advertisement~91",
              "isChildPresent": false
            },
            {
              "value": "subPurpose~DMT Customer meets~90",
              "isChildPresent": false
            },
            {
              "value": "subPurpose~DMT OTHERS~89",
              "isChildPresent": false
            },
            {
              "value": "subPurpose~DMT EMPLOYEE~88",
              "isChildPresent": false
            },
            {
              "value": "subPurpose~DMT SPARSH~87",
              "isChildPresent": false
            },
            {
              "value": "subPurpose~DMT SHIKAR SAMMELLAN~86",
              "isChildPresent": false
            },
            {
              "value": "subPurpose~DMT MANDI DIVAS~85",
              "isChildPresent": false
            }
          ],
          "value": "purpose~Enquiry about Housing Finance~18",
          "isChildPresent": true
        },
        {
          "children": [
            {
              "value": "subPurpose~DMT Customer meets~100",
              "isChildPresent": false
            },
            {
              "value": "subPurpose~DMT OTHERS~99",
              "isChildPresent": false
            },
            {
              "value": "subPurpose~DMT EMPLOYEE~98",
              "isChildPresent": false
            },
            {
              "value": "subPurpose~DMT SPARSH~97",
              "isChildPresent": false
            },
            {
              "value": "subPurpose~DMT SHIKAR SAMMELLAN~96",
              "isChildPresent": false
            },
            {
              "value": "subPurpose~DMT MANDI DIVAS~95",
              "isChildPresent": false
            },
            {
              "value": "subPurpose~DMT GO DIRECT~94",
              "isChildPresent": false
            },
            {
              "value": "subPurpose~DMT Loan Mela~102",
              "isChildPresent": false
            },
            {
              "value": "subPurpose~DMT GRAMSABHA~93",
              "isChildPresent": false
            },
            {
              "value": "subPurpose~DMT Advertisement~101",
              "isChildPresent": false
            }
          ],
          "value": "purpose~Enquiry about FD~19",
          "isChildPresent": true
        },
        {
          "children": [
            {
              "value": "subPurpose~DMT EMPLOYEE~108",
              "isChildPresent": false
            },
            {
              "value": "subPurpose~DMT SPARSH~107",
              "isChildPresent": false
            },
            {
              "value": "subPurpose~DMT SHIKAR SAMMELLAN~106",
              "isChildPresent": false
            },
            {
              "value": "subPurpose~DMT MANDI DIVAS~105",
              "isChildPresent": false
            },
            {
              "value": "subPurpose~DMT GO DIRECT~104",
              "isChildPresent": false
            },
            {
              "value": "subPurpose~DMT Loan Mela~112",
              "isChildPresent": false
            },
            {
              "value": "subPurpose~DMT GRAMSABHA~103",
              "isChildPresent": false
            },
            {
              "value": "subPurpose~DMT Advertisement~111",
              "isChildPresent": false
            },
            {
              "value": "subPurpose~DMT Customer meets~110",
              "isChildPresent": false
            },
            {
              "value": "subPurpose~DMT OTHERS~109",
              "isChildPresent": false
            }
          ],
          "value": "purpose~Enquiry about mutual fund SIP~20",
          "isChildPresent": true
        },
        {
          "children": [
            {
              "value": "subPurpose~DMT SHIKAR SAMMELLAN~116",
              "isChildPresent": false
            },
            {
              "value": "subPurpose~DMT MANDI DIVAS~115",
              "isChildPresent": false
            },
            {
              "value": "subPurpose~DMT GO DIRECT~114",
              "isChildPresent": false
            },
            {
              "value": "subPurpose~DMT Loan Mela~122",
              "isChildPresent": false
            },
            {
              "value": "subPurpose~DMT GRAMSABHA~113",
              "isChildPresent": false
            },
            {
              "value": "subPurpose~DMT Advertisement~121",
              "isChildPresent": false
            },
            {
              "value": "subPurpose~DMT Customer meets~120",
              "isChildPresent": false
            },
            {
              "value": "subPurpose~DMT OTHERS~119",
              "isChildPresent": false
            },
            {
              "value": "subPurpose~DMT EMPLOYEE~118",
              "isChildPresent": false
            },
            {
              "value": "subPurpose~DMT SPARSH~117",
              "isChildPresent": false
            }
          ],
          "value": "purpose~Enquiry about Insurance Renewal~21",
          "isChildPresent": true
        },
        {
          "children": [
            {
              "value": "subPurpose~2  sub purpose of pdd colln~4",
              "isChildPresent": false
            },
            {
              "value": "subPurpose~1  sub purpose of pdc colln~3",
              "isChildPresent": false
            }
          ],
          "value": "purpose~PDC Collection~2",
          "isChildPresent": true
        },
        {
          "children": [
            {
              "value": "subPurpose~FI   Co Applicant~131",
              "isChildPresent": false
            },
            {
              "value": "subPurpose~FI   Applicant~130",
              "isChildPresent": false
            },
            {
              "value": "subPurpose~FI   Reference Check~133",
              "isChildPresent": false
            },
            {
              "value": "subPurpose~FI   Guarator~132",
              "isChildPresent": false
            }
          ],
          "value": "purpose~Field Investigation~4",
          "isChildPresent": true
        },
        {
          "children": [
            {
              "value": "subPurpose~2  sub purpose of ENQ~10",
              "isChildPresent": false
            },
            {
              "value": "subPurpose~1  sub purpose of ENQ~9",
              "isChildPresent": false
            }
          ],
          "value": "purpose~Enquiry~5",
          "isChildPresent": true
        },
        {
          "children": [
            {
              "value": "subPurpose~Ins   Demise / Death~22",
              "isChildPresent": false
            }
          ],
          "value": "purpose~Ins   Demise / Death~22",
          "isChildPresent": true
        },
        {
          "children": [
            {
              "value": "subPurpose~Ins   Hospitalization~23",
              "isChildPresent": false
            }
          ],
          "value": "purpose~Ins   Hospitalization~23",
          "isChildPresent": true
        },
        {
          "children": [
            {
              "value": "subPurpose~LT Gen Ins Co Ltd~150",
              "isChildPresent": false
            },
            {
              "value": "subPurpose~Cholamandalam Gen Ins Co Ltd~145",
              "isChildPresent": false
            },
            {
              "value": "subPurpose~Shriram Gen Ins Co Ltd~161",
              "isChildPresent": false
            },
            {
              "value": "subPurpose~Bharti AXA Gen Ins Co Ltd~144",
              "isChildPresent": false
            },
            {
              "value": "subPurpose~Magma HDI Gen Ins Co Ltd~152",
              "isChildPresent": false
            },
            {
              "value": "subPurpose~SBI Gen Ins Co Ltd~160",
              "isChildPresent": false
            },
            {
              "value": "subPurpose~Bajaj Allianz Gen Ins Co Ltd~143",
              "isChildPresent": false
            },
            {
              "value": "subPurpose~Liberty Videocon Gen Ins Co Ltd~151",
              "isChildPresent": false
            },
            {
              "value": "subPurpose~Royal Sundaram Alliance Ins Co Ltd~159",
              "isChildPresent": false
            },
            {
              "value": "subPurpose~Apollo DKV Ins Co Ltd~142",
              "isChildPresent": false
            },
            {
              "value": "subPurpose~L&T Gen Ins Co Ltd~150",
              "isChildPresent": false
            },
            {
              "value": "subPurpose~Religare Health Ins Co Ltd~158",
              "isChildPresent": false
            },
            {
              "value": "subPurpose~Universal Sompo Gen Ins Co Ltd~166",
              "isChildPresent": false
            },
            {
              "value": "subPurpose~IFFCO Tokio Gen Ins Co Ltd~149",
              "isChildPresent": false
            },
            {
              "value": "subPurpose~Reliance Gen Ins Co Ltd~157",
              "isChildPresent": false
            },
            {
              "value": "subPurpose~United India Ins Co Ltd~165",
              "isChildPresent": false
            },
            {
              "value": "subPurpose~ICICI Lombard Gen Ins Co Ltd~148",
              "isChildPresent": false
            },
            {
              "value": "subPurpose~Raheja QBE Gen Ins Co Ltd~156",
              "isChildPresent": false
            },
            {
              "value": "subPurpose~The Oriental Ins Co Ltd~164",
              "isChildPresent": false
            },
            {
              "value": "subPurpose~HDFC ERGO Gen Ins Co Ltd~147",
              "isChildPresent": false
            },
            {
              "value": "subPurpose~New India Assurance Co Ltd~155",
              "isChildPresent": false
            },
            {
              "value": "subPurpose~TATA AIG Gen Ins Co Ltd~163",
              "isChildPresent": false
            },
            {
              "value": "subPurpose~Future Geni India Ins Co Ltd~146",
              "isChildPresent": false
            },
            {
              "value": "subPurpose~National Ins Co Ltd~154",
              "isChildPresent": false
            },
            {
              "value": "subPurpose~Star Health Allied Ins Co Ltd~162",
              "isChildPresent": false
            },
            {
              "value": "subPurpose~Max Bupa Health Ins Co Ltd~153",
              "isChildPresent": false
            }
          ],
          "value": "purpose~Ins    Vehicle Accident~24",
          "isChildPresent": true
        },
        {
          "children": [
            {
              "value": "subPurpose~Bharti AXA Gen Ins Co Ltd~144",
              "isChildPresent": false
            },
            {
              "value": "subPurpose~Magma HDI Gen Ins Co Ltd~152",
              "isChildPresent": false
            },
            {
              "value": "subPurpose~SBI Gen Ins Co Ltd~160",
              "isChildPresent": false
            },
            {
              "value": "subPurpose~Bajaj Allianz Gen Ins Co Ltd~143",
              "isChildPresent": false
            },
            {
              "value": "subPurpose~Liberty Videocon Gen Ins Co Ltd~151",
              "isChildPresent": false
            },
            {
              "value": "subPurpose~Royal Sundaram Alliance Ins Co Ltd~159",
              "isChildPresent": false
            },
            {
              "value": "subPurpose~Apollo DKV Ins Co Ltd~142",
              "isChildPresent": false
            },
            {
              "value": "subPurpose~L&T Gen Ins Co Ltd~150",
              "isChildPresent": false
            },
            {
              "value": "subPurpose~Religare Health Ins Co Ltd~158",
              "isChildPresent": false
            },
            {
              "value": "subPurpose~Universal Sompo Gen Ins Co Ltd~166",
              "isChildPresent": false
            },
            {
              "value": "subPurpose~IFFCO Tokio Gen Ins Co Ltd~149",
              "isChildPresent": false
            },
            {
              "value": "subPurpose~Reliance Gen Ins Co Ltd~157",
              "isChildPresent": false
            },
            {
              "value": "subPurpose~United India Ins Co Ltd~165",
              "isChildPresent": false
            },
            {
              "value": "subPurpose~ICICI Lombard Gen Ins Co Ltd~148",
              "isChildPresent": false
            },
            {
              "value": "subPurpose~Raheja QBE Gen Ins Co Ltd~156",
              "isChildPresent": false
            },
            {
              "value": "subPurpose~The Oriental Ins Co Ltd~164",
              "isChildPresent": false
            },
            {
              "value": "subPurpose~HDFC ERGO Gen Ins Co Ltd~147",
              "isChildPresent": false
            },
            {
              "value": "subPurpose~New India Assurance Co Ltd~155",
              "isChildPresent": false
            },
            {
              "value": "subPurpose~TATA AIG Gen Ins Co Ltd~163",
              "isChildPresent": false
            },
            {
              "value": "subPurpose~Future Geni India Ins Co Ltd~146",
              "isChildPresent": false
            },
            {
              "value": "subPurpose~National Ins Co Ltd~154",
              "isChildPresent": false
            },
            {
              "value": "subPurpose~Star Health Allied Ins Co Ltd~162",
              "isChildPresent": false
            },
            {
              "value": "subPurpose~LT Gen Ins Co Ltd~150",
              "isChildPresent": false
            },
            {
              "value": "subPurpose~Cholamandalam Gen Ins Co Ltd~145",
              "isChildPresent": false
            },
            {
              "value": "subPurpose~Max Bupa Health Ins Co Ltd~153",
              "isChildPresent": false
            },
            {
              "value": "subPurpose~Shriram Gen Ins Co Ltd~161",
              "isChildPresent": false
            }
          ],
          "value": "purpose~Ins    Vehicle Theft~25",
          "isChildPresent": true
        },
        {
          "children": [
            {
              "value": "subPurpose~DMT SHIKAR SAMMELLAN~76",
              "isChildPresent": false
            },
            {
              "value": "subPurpose~DMT MANDI DIVAS~75",
              "isChildPresent": false
            },
            {
              "value": "subPurpose~DMT GO DIRECT~74",
              "isChildPresent": false
            },
            {
              "value": "subPurpose~DMT Loan Mela~82",
              "isChildPresent": false
            },
            {
              "value": "subPurpose~DMT GRAMSABHA~73",
              "isChildPresent": false
            },
            {
              "value": "subPurpose~DMT Advertisement~81",
              "isChildPresent": false
            },
            {
              "value": "subPurpose~DMT Customer meets~80",
              "isChildPresent": false
            },
            {
              "value": "subPurpose~DMT OTHERSE~79",
              "isChildPresent": false
            },
            {
              "value": "subPurpose~DMT EMPLOYEE~78",
              "isChildPresent": false
            },
            {
              "value": "subPurpose~DMT SPARSH~77",
              "isChildPresent": false
            }
          ],
          "value": "purpose~Enquiry for Top up Loan~17",
          "isChildPresent": true
        },
        {
          "children": [
            {
              "value": "subPurpose~Ins   Demise / Death~29",
              "isChildPresent": false
            }
          ],
          "value": "purpose~Ins   Demise / Death~29",
          "isChildPresent": true
        },
        {
          "children": [
            {
              "value": "subPurpose~DEALER MEET~25",
              "isChildPresent": false
            }
          ],
          "value": "purpose~DEALER MEET~10",
          "isChildPresent": true
        },
        {
          "children": [
            {
              "value": "subPurpose~Vehicles with 3rd party~45",
              "isChildPresent": false
            },
            {
              "value": "subPurpose~Vehicles Seized by police~44",
              "isChildPresent": false
            },
            {
              "value": "subPurpose~Vehicles accident~43",
              "isChildPresent": false
            },
            {
              "value": "subPurpose~Vehicle to Repo~42",
              "isChildPresent": false
            },
            {
              "value": "subPurpose~Vehicle Theft~41",
              "isChildPresent": false
            },
            {
              "value": "subPurpose~Cus Veh Absconding~40",
              "isChildPresent": false
            },
            {
              "value": "subPurpose~Vehicle not delivered~39",
              "isChildPresent": false
            },
            {
              "value": "subPurpose~To Proceed Legally~38",
              "isChildPresent": false
            }
          ],
          "value": "purpose~Followup~13",
          "isChildPresent": true
        },
        {
          "children": [
            {
              "value": "subPurpose~DMT Customer meets~60",
              "isChildPresent": false
            },
            {
              "value": "subPurpose~DMT OTHERS~59",
              "isChildPresent": false
            },
            {
              "value": "subPurpose~DMT EMPLOYEE~58",
              "isChildPresent": false
            },
            {
              "value": "subPurpose~DMT SPARSH~57",
              "isChildPresent": false
            },
            {
              "value": "subPurpose~DMT SHIKAR SAMMELLAN~56",
              "isChildPresent": false
            },
            {
              "value": "subPurpose~DMT MANDI DIVAS~55",
              "isChildPresent": false
            },
            {
              "value": "subPurpose~DMT GO DIRECT~54",
              "isChildPresent": false
            },
            {
              "value": "subPurpose~DMT Loan Mela~62",
              "isChildPresent": false
            },
            {
              "value": "subPurpose~DMT GRAMSABHA~53",
              "isChildPresent": false
            },
            {
              "value": "subPurpose~DMT Advertisement~61",
              "isChildPresent": false
            }
          ],
          "value": "purpose~Enquiry for New Asset~15",
          "isChildPresent": true
        },
        {
          "children": [
            {
              "value": "subPurpose~DMT EMPLOYEE~68",
              "isChildPresent": false
            },
            {
              "value": "subPurpose~DMT SPARSH~67",
              "isChildPresent": false
            },
            {
              "value": "subPurpose~DMT SHIKAR SAMMELLAN~66",
              "isChildPresent": false
            },
            {
              "value": "subPurpose~DMT MANDI DIVAS~65",
              "isChildPresent": false
            },
            {
              "value": "subPurpose~DMT DMT GO DIRECT~64",
              "isChildPresent": false
            },
            {
              "value": "subPurpose~DMT Loan Mela~72",
              "isChildPresent": false
            },
            {
              "value": "subPurpose~DMT GRAMSABHA~63",
              "isChildPresent": false
            },
            {
              "value": "subPurpose~DMT Advertisement~71",
              "isChildPresent": false
            },
            {
              "value": "subPurpose~DMT Customer meets~70",
              "isChildPresent": false
            },
            {
              "value": "subPurpose~DMT OTHERS~69",
              "isChildPresent": false
            }
          ],
          "value": "purpose~Enquiry for Used Asset~16",
          "isChildPresent": true
        }
      ]
    },
    {
      "configName": "Performance-field-LRM-ABM",
      "configValues": [
        {
          "value": "collected~Collected~amount",
          "isChildPresent": false
        },
        {
          "value": "bdBook~BD book~amount",
          "isChildPresent": false
        },
        {
          "value": "productivityPerEmployee~Productivity per employee~amount",
          "isChildPresent": false
        },
        {
          "value": "employeesOnZeroCollection~Employees on zero collection",
          "isChildPresent": false
        }
      ]
    },
    {
      "configName": "MyTasks-field-BSO-ABM",
      "configValues": [
        {
          "value": "settlementRequest~Settlement request",
          "isChildPresent": false
        },
        {
          "value": "visitRequests~Visit requests",
          "isChildPresent": false
        },
        {
          "value": "legalSuggested~Legal suggested",
          "isChildPresent": false
        },
        {
          "value": "repoSuggested~Repo suggested",
          "isChildPresent": false
        }
      ]
    },
    {
      "configName": "Performance-field-CNP-ABM",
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
      "configName": "Performance-field-BCV-ABM-Dashboard",
      "configValues": [
        {
          "value": "incentive~Incentive~amount",
          "isChildPresent": false
        },
        {
          "value": "collectionEfficiencyPercent~Collection efficiency~percent",
          "isChildPresent": false
        },
        {
          "value": "earlyDeliqPercent~Early delinquency~percent",
          "isChildPresent": false
        },
        {
          "value": "nilOdPercent~Nil OD to Live cases~percent",
          "isChildPresent": false
        },
        {
          "value": "is30Plus6Mob~30+6 MOB~percent",
          "isChildPresent": false
        }
      ]
    },
    {
      "configName": "MyTasks-field-LRM",
      "configValues": [
        {
          "value": "casesToday~Cases Today",
          "isChildPresent": false
        },
        {
          "value": "cashTobeDepositied~Cash to be Deposited~amount",
          "isChildPresent": false
        },
        {
          "value": "repoStockCount~Repo Stock",
          "isChildPresent": false
        },
        {
          "value": "is3PlusBrokenPTP~3 Broken PTPs",
          "isChildPresent": false
        }
      ]
    },
    {
      "configName": "Performance-field-LDL-ABM-Dashboard",
      "configValues": [
        {
          "value": "employeesOnZeroCollection~Employees on zero collection~yesOrNo",
          "isChildPresent": false
        },
        {
          "value": "bdBook~BD book~amount",
          "isChildPresent": false
        },
        {
          "value": "incentive~Incentive~amount",
          "isChildPresent": false
        },
        {
          "value": "amountCollected~Collected~amount",
          "isChildPresent": false
        }
      ]
    },
    {
      "configName": "Performance-field-BAU-ABM-Dashboard",
      "configValues": [
        {
          "value": "incentive~Incentive~amount",
          "isChildPresent": false
        },
        {
          "value": "collectionEfficiencyPercent~Collection efficiency~percent",
          "isChildPresent": false
        },
        {
          "value": "cdEfficiencyPercent~CD efficiency~percent",
          "isChildPresent": false
        },
        {
          "value": "fwdFlowPercent~Forward Flow~percent",
          "isChildPresent": false
        },
        {
          "value": "is30Plus6Mob~30+6 MOB~percent",
          "isChildPresent": false
        }
      ]
    },
    {
      "configName": "MyTasks-field-BFE",
      "configValues": [
        {
          "value": "is3PlusBrokenPTP~3+ Broken PTPs",
          "isChildPresent": false
        },
        {
          "value": "casesToday~Cases Today",
          "isChildPresent": false
        },
        {
          "value": "cashTobeDepositied~Cash to be Deposited~amount",
          "isChildPresent": false
        },
        {
          "value": "stage3Contracts~Stage 3 contracts",
          "isChildPresent": false
        },
        {
          "value": "is30Plus6MOBContracts~30+6 MOB Contracts",
          "isChildPresent": false
        },
        {
          "value": "ffContracts~FF Contracts",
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
      "configName": "Performance-field-CSB-ABM",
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
      "configName": "Penny Drop Name Percentage",
      "configValues": [
        {
          "value": "80 ~ 100 ~ above80",
          "isChildPresent": false
        },
        {
          "value": "60 ~ 80 ~ between60To80",
          "isChildPresent": false
        },
        {
          "value": "0 ~ 60 ~ below60",
          "isChildPresent": false
        }
      ]
    },
    {
      "configName": "MyTasks-field-BRE-ABM",
      "configValues": [
        {
          "value": "legalSuggested~Legal suggested",
          "isChildPresent": false
        },
        {
          "value": "repoSuggested~Repo suggested",
          "isChildPresent": false
        },
        {
          "value": "settlementRequest~Settlement request",
          "isChildPresent": false
        },
        {
          "value": "visitRequests~Visit requests",
          "isChildPresent": false
        }
      ]
    },
    {
      "configName": "finOne transactions types - v2",
      "configValues": [
        {
          "children": [
            {
              "children": [
                {
                  "value": "Travel debt",
                  "isChildPresent": false
                },
                {
                  "value": "Legal charges",
                  "isChildPresent": false
                },
                {
                  "children": [
                    {
                      "value": "MLS-KOTAK LIFE INSURANCE",
                      "isChildPresent": false
                    },
                    {
                      "value": "MLS-KOTAK LIFE INSURANCE",
                      "isChildPresent": false
                    },
                    {
                      "value": "MLS-MAXLIFE INSURANCE",
                      "isChildPresent": false
                    },
                    {
                      "value": "MLS-MAXLIFE INSURANCE",
                      "isChildPresent": false
                    },
                    {
                      "value": "MAS-NIVBUPA INSURANCE",
                      "isChildPresent": false
                    },
                    {
                      "value": "MAS-NIVBUPA INSURANCE",
                      "isChildPresent": false
                    },
                    {
                      "value": "MAS-CARE INSURANCE",
                      "isChildPresent": false
                    },
                    {
                      "value": "MAS-CARE INSURANCE",
                      "isChildPresent": false
                    },
                    {
                      "value": "MOTOR INSURANCE",
                      "isChildPresent": false
                    },
                    {
                      "value": "MOTOR INSURANCE",
                      "isChildPresent": false
                    }
                  ],
                  "value": "FINNONE_TYPE - DD ~ Insurance",
                  "isChildPresent": true
                },
                {
                  "value": "Other Charges Received-Non IHM",
                  "isChildPresent": false
                }
              ],
              "value": "FIN - NONDUE - DD",
              "isChildPresent": true
            },
            {
              "children": [
                {
                  "value": "Installment amount",
                  "isChildPresent": false
                },
                {
                  "value": "AIC",
                  "isChildPresent": false
                },
                {
                  "value": "Cheque return charges",
                  "isChildPresent": false
                },
                {
                  "value": "Vehicle release charges",
                  "isChildPresent": false
                },
                {
                  "value": "Settlement Preclosure Amount",
                  "isChildPresent": false
                }
              ],
              "value": "FIN - DUE - DD",
              "isChildPresent": true
            }
          ],
          "value": "FIN - DD",
          "isChildPresent": true
        },
        {
          "children": [
            {
              "children": [
                {
                  "value": "Installment amount",
                  "isChildPresent": false
                }
              ],
              "value": "FIN - DUE - Dynamic QR",
              "isChildPresent": true
            }
          ],
          "value": "FIN - Dynamic QR",
          "isChildPresent": true
        },
        {
          "children": [
            {
              "children": [
                {
                  "value": "Travel debt",
                  "isChildPresent": false
                },
                {
                  "value": "Legal charges",
                  "isChildPresent": false
                },
                {
                  "children": [
                    {
                      "value": "MLS-KOTAK LIFE INSURANCE",
                      "isChildPresent": false
                    },
                    {
                      "value": "MLS-KOTAK LIFE INSURANCE",
                      "isChildPresent": false
                    },
                    {
                      "value": "MLS-MAXLIFE INSURANCE",
                      "isChildPresent": false
                    },
                    {
                      "value": "MLS-MAXLIFE INSURANCE",
                      "isChildPresent": false
                    },
                    {
                      "value": "MAS-NIVBUPA INSURANCE",
                      "isChildPresent": false
                    },
                    {
                      "value": "MAS-NIVBUPA INSURANCE",
                      "isChildPresent": false
                    },
                    {
                      "value": "MAS-CARE INSURANCE",
                      "isChildPresent": false
                    },
                    {
                      "value": "MAS-CARE INSURANCE",
                      "isChildPresent": false
                    },
                    {
                      "value": "MOTOR INSURANCE",
                      "isChildPresent": false
                    },
                    {
                      "value": "MOTOR INSURANCE",
                      "isChildPresent": false
                    }
                  ],
                  "value": "FINNONE_TYPE - CASH ~ Insurance",
                  "isChildPresent": true
                },
                {
                  "value": "Other Charges Received-Non IHM",
                  "isChildPresent": false
                }
              ],
              "value": "FIN - NONDUE - CASH",
              "isChildPresent": true
            },
            {
              "children": [
                {
                  "value": "Installment amount",
                  "isChildPresent": false
                },
                {
                  "value": "AIC",
                  "isChildPresent": false
                },
                {
                  "value": "Cheque return charges",
                  "isChildPresent": false
                },
                {
                  "value": "Vehicle release charges",
                  "isChildPresent": false
                }
              ],
              "value": "FIN - DUE - CASH",
              "isChildPresent": true
            }
          ],
          "value": "FIN - CASH",
          "isChildPresent": true
        },
        {
          "children": [
            {
              "children": [
                {
                  "value": "Travel debt",
                  "isChildPresent": false
                },
                {
                  "value": "Legal charges",
                  "isChildPresent": false
                },
                {
                  "children": [
                    {
                      "value": "MLS-KOTAK LIFE INSURANCE",
                      "isChildPresent": false
                    },
                    {
                      "value": "MLS-KOTAK LIFE INSURANCE",
                      "isChildPresent": false
                    },
                    {
                      "value": "MLS-MAXLIFE INSURANCE",
                      "isChildPresent": false
                    },
                    {
                      "value": "MLS-MAXLIFE INSURANCE",
                      "isChildPresent": false
                    },
                    {
                      "value": "MAS-NIVBUPA INSURANCE",
                      "isChildPresent": false
                    },
                    {
                      "value": "MAS-NIVBUPA INSURANCE",
                      "isChildPresent": false
                    },
                    {
                      "value": "MAS-CARE INSURANCE",
                      "isChildPresent": false
                    },
                    {
                      "value": "MAS-CARE INSURANCE",
                      "isChildPresent": false
                    },
                    {
                      "value": "MOTOR INSURANCE",
                      "isChildPresent": false
                    },
                    {
                      "value": "MOTOR INSURANCE",
                      "isChildPresent": false
                    }
                  ],
                  "value": "FINNONE_TYPE - CHEQUE ~ Insurance",
                  "isChildPresent": true
                },
                {
                  "value": "Other Charges Received-Non IHM",
                  "isChildPresent": false
                }
              ],
              "value": "FIN - NONDUE - CHEQUE",
              "isChildPresent": true
            },
            {
              "children": [
                {
                  "value": "Installment amount",
                  "isChildPresent": false
                },
                {
                  "value": "AIC",
                  "isChildPresent": false
                },
                {
                  "value": "Cheque return charges",
                  "isChildPresent": false
                },
                {
                  "value": "Vehicle release charges",
                  "isChildPresent": false
                },
                {
                  "value": "Settlement Preclosure Amount",
                  "isChildPresent": false
                }
              ],
              "value": "FIN - DUE - CHEQUE",
              "isChildPresent": true
            }
          ],
          "value": "FIN - CHEQUE",
          "isChildPresent": true
        }
      ]
    },
    {
      "configName": "MyTasks-field-CNP-ABM",
      "configValues": [
        {
          "value": "settlementRequest~Settlement request",
          "isChildPresent": false
        },
        {
          "value": "visitRequests~Visit requests",
          "isChildPresent": false
        },
        {
          "value": "legalSuggested~Legal suggested",
          "isChildPresent": false
        },
        {
          "value": "repoSuggested~Repo suggested",
          "isChildPresent": false
        }
      ]
    },
    {
      "configName": "MyTasks-field-RCV-ABM",
      "configValues": [
        {
          "value": "settlementRequest~Settlement request",
          "isChildPresent": false
        },
        {
          "value": "visitRequests~Visit requests",
          "isChildPresent": false
        },
        {
          "value": "legalSuggested~Legal suggested",
          "isChildPresent": false
        },
        {
          "value": "repoSuggested~Repo suggested",
          "isChildPresent": false
        }
      ]
    },
    {
      "configName": "Performance-field-LDL-ABM",
      "configValues": [
        {
          "value": "employeesOnZeroCollection~Employees on zero collection",
          "isChildPresent": false
        },
        {
          "value": "bdBook~BD book~amount",
          "isChildPresent": false
        },
        {
          "value": "collected~Collected~amount",
          "isChildPresent": false
        },
        {
          "value": "productivityPerEmployee~Productivity per employee~amount",
          "isChildPresent": false
        }
      ]
    },
    {
      "configName": "MyTasks-field-RTL-ABM",
      "configValues": [
        {
          "value": "settlementRequest~Settlement request",
          "isChildPresent": false
        },
        {
          "value": "visitRequests~Visit requests",
          "isChildPresent": false
        },
        {
          "value": "legalSuggested~Legal suggested",
          "isChildPresent": false
        },
        {
          "value": "repoSuggested~Repo suggested",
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
    },
    {
      "configName": "nextPTPFollowDaysValue",
      "configValues": [
        {
          "value": "8",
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
          "value": "nilOdPercent~Nil OD to Live cases~percent",
          "isChildPresent": false
        },
        {
          "value": "is30Plus6MOB~30+6 MOB~percent",
          "isChildPresent": false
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
      "configName": "Performance-field-LRM",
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
      "configName": "Autofin transactions types - BD",
      "configValues": [
        {
          "children": [
            {
              "value": "Installment amount",
              "isChildPresent": false
            }
          ],
          "value": "Dynamic QR",
          "isChildPresent": true
        },
        {
          "children": [
            {
              "value": "Closed Contract Balance",
              "isChildPresent": false
            }
          ],
          "value": "DD",
          "isChildPresent": true
        },
        {
          "children": [
            {
              "value": "Closed Contract Balance",
              "isChildPresent": false
            }
          ],
          "value": "Cheque",
          "isChildPresent": true
        },
        {
          "children": [
            {
              "value": "Bad Debts - Recovery",
              "isChildPresent": false
            },
            {
              "value": "Closed Contract Balance",
              "isChildPresent": false
            }
          ],
          "value": "Cash",
          "isChildPresent": true
        }
      ]
    },
    {
      "configName": "Performance-field-CHB-ABM",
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
          "value": "ageing2FF~Ageing 2 FF~percent",
          "isChildPresent": false
        },
        {
          "value": "ageing3FF~Ageing 3 FF~percent",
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
          "value": "is3PlusBrokenPTP~3+ Broken PTPs",
          "isChildPresent": false
        },
        {
          "value": "casesToday~Cases Today",
          "isChildPresent": false
        },
        {
          "value": "cashTobeDepositied~Cash to be Deposited~amount",
          "isChildPresent": false
        },
        {
          "value": "ffContracts~FF Contracts",
          "isChildPresent": false
        },
        {
          "value": "is30Plus6MOBContracts~30+6 MOB Contracts",
          "isChildPresent": false
        }
      ]
    },
    {
      "configName": "MyTasks-field-BAU-ABM",
      "configValues": [
        {
          "value": "settlementRequest~Settlement request",
          "isChildPresent": false
        },
        {
          "value": "visitRequests~Visit requests",
          "isChildPresent": false
        },
        {
          "value": "legalSuggested~Legal suggested",
          "isChildPresent": false
        },
        {
          "value": "repoSuggested~Repo suggested",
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
          "value": "ageing2FF~Ageing 2 FF~percent",
          "isChildPresent": false
        },
        {
          "value": "ageing3FF~Ageing 3 FF~percent",
          "isChildPresent": false
        }
      ]
    },
    {
      "configName": "Performance-field-RCV-ABM-Dashboard",
      "configValues": [
        {
          "value": "incentive~Incentive~amount",
          "isChildPresent": false
        },
        {
          "value": "collectionEfficiencyPercent~Collection efficiency~percent",
          "isChildPresent": false
        },
        {
          "value": "pnpaCount~PNPA count resolution~percent",
          "isChildPresent": false
        },
        {
          "value": "cdEfficiencyPercent~CD efficiency~percent",
          "isChildPresent": false
        },
        {
          "value": "ageing1FFPercent~Ageing 1 FF~percent",
          "isChildPresent": false
        },
        {
          "value": "ageing2FFPercent~Ageing 2 FF~percent",
          "isChildPresent": false
        },
        {
          "value": "ageing3FFPercent~Ageing 3 FF~percent",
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
          "value": "is3PlusBrokenPTP~3+ Broken PTPs",
          "isChildPresent": false
        },
        {
          "value": "cashTobeDepositied~Cash to be Deposited~amount",
          "isChildPresent": false
        }
      ]
    },
    {
      "configName": "Performance-field-RPV-ABM-Dashboard",
      "configValues": [
        {
          "value": "incentive~Incentive~amount",
          "isChildPresent": false
        },
        {
          "value": "collectionEfficiencyPercent~Collection efficiency~percent",
          "isChildPresent": false
        },
        {
          "value": "pnpaCount~PNPA count resolution~percent",
          "isChildPresent": false
        },
        {
          "value": "cdEfficiencyPercent~CD efficiency~percent",
          "isChildPresent": false
        },
        {
          "value": "ageing1FFPercent~Ageing 1 FF~percent",
          "isChildPresent": false
        },
        {
          "value": "ageing2FFPercent~Ageing 2 FF~percent",
          "isChildPresent": false
        },
        {
          "value": "ageing3FFPercent~Ageing 3 FF~percent",
          "isChildPresent": false
        }
      ]
    },
    {
      "configName": "Performance-field-BRE-ABM",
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
          "value": "forwardFlowCases~Forward flow~percent",
          "isChildPresent": false
        },
        {
          "value": "is30Plus6MOB~30+6 MOB~percent",
          "isChildPresent": false
        }
      ]
    },
    {
      "configName": "Performance-field-CNP-ABM-Dashboard",
      "configValues": [
        {
          "value": "incentive~Incentive~amount",
          "isChildPresent": false
        },
        {
          "value": "collectionEfficiencyPercent~Collection efficiency~percent",
          "isChildPresent": false
        },
        {
          "value": "pnpaCount~PNPA count resolution~percent",
          "isChildPresent": false
        },
        {
          "value": "ageing3FFPercent~Ageing 3 FF~percent",
          "isChildPresent": false
        },
        {
          "value": "npaResolutionPercent~NPA resolution~percent",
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
      "configName": "MyTasks-field-CBD",
      "configValues": [
        {
          "value": "is3PlusBrokenPTP~3+ Broken PTPs",
          "isChildPresent": false
        },
        {
          "value": "casesToday~Cases Today",
          "isChildPresent": false
        },
        {
          "value": "cashTobeDepositied~Cash to be Deposited~amount",
          "isChildPresent": false
        },
        {
          "value": "repoStockCount~Repo Stock",
          "isChildPresent": false
        }
      ]
    },
    {
      "configName": "MyTasks-field-RPV",
      "configValues": [
        {
          "value": "casesToday~Cases Today",
          "isChildPresent": false
        },
        {
          "value": "cashTobeDepositied~Cash to be Deposited~amount",
          "isChildPresent": false
        },
        {
          "value": "ageing1FF~Ageing 1 FF",
          "isChildPresent": false
        },
        {
          "value": "ageing2FF~Ageing 2 FF",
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
      "configName": "Performance-field-BCV-ABM",
      "configValues": [
        {
          "value": "collectionEfficiency~Collection efficiency~percent",
          "isChildPresent": false
        },
        {
          "value": "earlyDelinquency~Early Delinquency~percent",
          "isChildPresent": false
        },
        {
          "value": "nilOdPercent~Nil OD to Live cases~percent",
          "isChildPresent": false
        },
        {
          "value": "is30Plus6MOB~30+6 MOB~percent",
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
      "configName": "Performance-field-BFE-ABM",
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
          "value": "nilOdPercent~Nil OD to Live cases~percent",
          "isChildPresent": false
        },
        {
          "value": "is30Plus6MOB~30+6 MOB~percent",
          "isChildPresent": false
        }
      ]
    },
    {
      "configName": "MyTasks-field-RPV-ABM",
      "configValues": [
        {
          "value": "settlementRequest~Settlement request",
          "isChildPresent": false
        },
        {
          "value": "visitRequests~Visit requests",
          "isChildPresent": false
        },
        {
          "value": "legalSuggested~Legal suggested",
          "isChildPresent": false
        },
        {
          "value": "repoSuggested~Repo suggested",
          "isChildPresent": false
        }
      ]
    },
    {
      "configName": "Autofin transactions types - v2",
      "configValues": [
        {
          "children": [
            {
              "value": "Installment amount",
              "isChildPresent": false
            }
          ],
          "value": "AUTO - Dynamic QR",
          "isChildPresent": true
        },
        {
          "children": [
            {
              "value": "Installment amount",
              "isChildPresent": false
            },
            {
              "value": "AIC",
              "isChildPresent": false
            },
            {
              "value": "Legal charges",
              "isChildPresent": false
            },
            {
              "value": "Travel debt",
              "isChildPresent": false
            },
            {
              "value": "Cheque return charges",
              "isChildPresent": false
            },
            {
              "value": "Vehicle release charges",
              "isChildPresent": false
            },
            {
              "children": [
                {
                  "value": "MLS-KOTAK LIFE INSURANCE",
                  "isChildPresent": false
                },
                {
                  "value": "MLS-MAXLIFE INSURANCE",
                  "isChildPresent": false
                },
                {
                  "value": "MAS-NIVBUPA INSURANCE",
                  "isChildPresent": false
                },
                {
                  "value": "MAS-CARE INSURANCE",
                  "isChildPresent": false
                },
                {
                  "value": "MOTOR INSURANCE",
                  "isChildPresent": false
                }
              ],
              "value": "AUTOFIN_TYPE - CASH ~ Insurance",
              "isChildPresent": true
            },
            {
              "value": "Other Charges Received-Non IHM",
              "isChildPresent": false
            }
          ],
          "value": "AUTO - CASH",
          "isChildPresent": true
        },
        {
          "children": [
            {
              "value": "Installment amount",
              "isChildPresent": false
            },
            {
              "value": "AIC",
              "isChildPresent": false
            },
            {
              "value": "Legal charges",
              "isChildPresent": false
            },
            {
              "value": "Travel debt",
              "isChildPresent": false
            },
            {
              "value": "Cheque return charges",
              "isChildPresent": false
            },
            {
              "children": [
                {
                  "value": "MLS-KOTAK LIFE INSURANCE",
                  "isChildPresent": false
                },
                {
                  "value": "MLS-MAXLIFE INSURANCE",
                  "isChildPresent": false
                },
                {
                  "value": "MAS-NIVBUPA INSURANCE",
                  "isChildPresent": false
                },
                {
                  "value": "MAS-CARE INSURANCE",
                  "isChildPresent": false
                },
                {
                  "value": "MOTOR INSURANCE",
                  "isChildPresent": false
                }
              ],
              "value": "AUTOFIN_TYPE - CHEQUE ~ Insurance",
              "isChildPresent": true
            },
            {
              "value": "Vehicle release charges",
              "isChildPresent": false
            },
            {
              "value": "Settlement Preclosure Amount",
              "isChildPresent": false
            },
            {
              "value": "Other Charges Received-Non IHM",
              "isChildPresent": false
            }
          ],
          "value": "AUTO - CHEQUE",
          "isChildPresent": true
        },
        {
          "children": [
            {
              "value": "Installment amount",
              "isChildPresent": false
            },
            {
              "value": "AIC",
              "isChildPresent": false
            },
            {
              "value": "Travel debt",
              "isChildPresent": false
            },
            {
              "value": "Legal charges",
              "isChildPresent": false
            },
            {
              "value": "Cheque return charges",
              "isChildPresent": false
            },
            {
              "value": "Vehicle release charges",
              "isChildPresent": false
            },
            {
              "children": [
                {
                  "value": "MLS-KOTAK LIFE INSURANCE",
                  "isChildPresent": false
                },
                {
                  "value": "MLS-MAXLIFE INSURANCE",
                  "isChildPresent": false
                },
                {
                  "value": "MAS-NIVBUPA INSURANCE",
                  "isChildPresent": false
                },
                {
                  "value": "MAS-CARE INSURANCE",
                  "isChildPresent": false
                },
                {
                  "value": "MOTOR INSURANCE",
                  "isChildPresent": false
                }
              ],
              "value": "AUTOFIN_TYPE - DD ~ Insurance",
              "isChildPresent": true
            },
            {
              "value": "Settlement Preclosure Amount",
              "isChildPresent": false
            },
            {
              "value": "Other Charges Received-Non IHM",
              "isChildPresent": false
            }
          ],
          "value": "AUTO - DD",
          "isChildPresent": true
        },
        {
          "children": [
            {
              "value": "Installment amount",
              "isChildPresent": false
            }
          ],
          "value": "AUTO - Dynamic QR",
          "isChildPresent": true
        }
      ]
    },
    {
      "configName": "Performance-field-RCV-ABM",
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
          "value": "pnpaCount~PNPA count resolution~percent",
          "isChildPresent": false
        },
        {
          "value": "ageing1FFPercnet~Ageing 1 FF~percent",
          "isChildPresent": false
        },
        {
          "value": "ageing2FF~Ageing 2 FF~percent",
          "isChildPresent": false
        },
        {
          "value": "ageing3FF~Ageing 3 FF~percent",
          "isChildPresent": false
        },
        {
          "value": "collectionEfficiency~Collection efficiency~percent",
          "isChildPresent": false
        },
        {
          "value": "cdEfficiency~CD efficiency~percent",
          "isChildPresent": false
        },
        {
          "value": "pnpaCount~PNPA count resolution~percent",
          "isChildPresent": false
        },
        {
          "value": "ageing1FFPercnet~Ageing 1 FF~percent",
          "isChildPresent": false
        },
        {
          "value": "ageing2FF~Ageing 2 FF~percent",
          "isChildPresent": false
        },
        {
          "value": "ageing3FF~Ageing 3 FF~percent",
          "isChildPresent": false
        }
      ]
    },
    {
      "configName": "Performance-field-LRM-ABM-Dashboard",
      "configValues": [
        {
          "value": "incentive~Incentive~amount",
          "isChildPresent": false
        },
        {
          "value": "amountCollected~Collected~amount",
          "isChildPresent": false
        },
        {
          "value": "bdBook~BD book~amount",
          "isChildPresent": false
        },
        {
          "value": "employeesOnZeroCollection~Employees on zero collection~yesOrNo",
          "isChildPresent": false
        }
      ]
    },
    {
      "configName": "MyTasks-field-LDL",
      "configValues": [
        {
          "value": "is3PlusBrokenPTP~3 Broken PTPs",
          "isChildPresent": false
        },
        {
          "value": "repoStockCount~Repo Stock",
          "isChildPresent": false
        },
        {
          "value": "cashTobeDepositied~Cash to be Deposited~amount",
          "isChildPresent": false
        },
        {
          "value": "casesToday~Cases Today",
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
          "value": "cashTobeDepositied~Cash to be Deposited~amount",
          "isChildPresent": false
        },
        {
          "value": "unpaidCCcases~Unpaid CC cases",
          "isChildPresent": false
        },
        {
          "value": "ageing2FF~Ageing 2 FF",
          "isChildPresent": false
        },
        {
          "value": "is3PlusBrokenPTP~3+ Broken PTPs",
          "isChildPresent": false
        }
      ]
    },
    {
      "configName": "finOne transactions types",
      "configValues": [
        {
          "value": "Installment amount",
          "isChildPresent": false
        },
        {
          "value": "AIC",
          "isChildPresent": false
        },
        {
          "value": "Legal charges",
          "isChildPresent": false
        },
        {
          "value": "Travel debt",
          "isChildPresent": false
        },
        {
          "value": "Cheque return charges",
          "isChildPresent": false
        },
        {
          "value": "Vehicle release charges",
          "isChildPresent": false
        },
        {
          "value": "Settlement Preclosure Amount",
          "isChildPresent": false
        },
        {
          "value": "Other Charges Received-Non IHM",
          "isChildPresent": false
        },
        {
          "children": [
            {
              "value": "MLS-KOTAK LIFE INSURANCE",
              "isChildPresent": false
            },
            {
              "value": "MLS-MAXLIFE INSURANCE",
              "isChildPresent": false
            },
            {
              "value": "MAS-NIVBUPA INSURANCE",
              "isChildPresent": false
            },
            {
              "value": "MAS-CARE INSURANCE",
              "isChildPresent": false
            },
            {
              "value": "MOTOR INSURANCE",
              "isChildPresent": false
            }
          ],
          "value": "FINNONE_TYPE ~ Insurance",
          "isChildPresent": true
        }
      ]
    },
    {
      "configName": "AutoFin transactions codes",
      "configValues": [
        {
          "value": "CLOSED CONTRACT BALANCE ~ 21",
          "isChildPresent": false
        },
        {
          "value": "BAD DEBTS - RECOVERY ~ 14",
          "isChildPresent": false
        },
        {
          "value": "CASH HANDLING CHARGES ~ 0 ",
          "isChildPresent": false
        },
        {
          "value": "AIC ~ 5 ",
          "isChildPresent": false
        },
        {
          "value": "INSTALLMENT AMOUNT ~ 27 ",
          "isChildPresent": false
        },
        {
          "value": "VEHICLE RELEASE CHARGES ~ 258 ",
          "isChildPresent": false
        },
        {
          "value": "LEGAL CHARGES ~ 211 ",
          "isChildPresent": false
        },
        {
          "value": "SETTLEMENT PRECLOSURE AMOUNT ~ 143 ",
          "isChildPresent": false
        },
        {
          "value": "OTHER CHARGES RECEIVED-NON IHM ~ 185 ",
          "isChildPresent": false
        },
        {
          "value": "CHEQUE RETURN CHARGES ~ 150 ",
          "isChildPresent": false
        },
        {
          "value": "TRAVEL DEBT ~ 123 ",
          "isChildPresent": false
        },
        {
          "children": [
            {
              "value": "MOTOR INSURANCE ~ 47",
              "isChildPresent": false
            },
            {
              "value": "MLS-KOTAK LIFE INSURANCE ~ 232",
              "isChildPresent": false
            },
            {
              "value": "MAS-CARE INSURANCE ~ 289",
              "isChildPresent": false
            },
            {
              "value": "MLS-MAXLIFE INSURANCE ~ 305",
              "isChildPresent": false
            },
            {
              "value": "MAS-NIVBUPA INSURANCE ~ 296",
              "isChildPresent": false
            }
          ],
          "value": "AUTOFIN_CODES ~ Insurance",
          "isChildPresent": true
        }
      ]
    },
    {
      "configName": "Performance-field-BLM-ABM",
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
          "value": "forwardFlowCases~Forward flow~percent",
          "isChildPresent": false
        },
        {
          "value": "is30Plus6MOB~30+6 MOB~percent",
          "isChildPresent": false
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
          "value": "cashTobeDepositied~Cash to be Deposited~amount",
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
          "value": "is3PlusBrokenPTP~3+ Broken PTPs",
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
            "configName": "Helpdesk issue Types ~ Business",
            "configValues": [
                {
                    "children": [
                        {
                            "value": "Log in",
                            "isChildPresent": false
                        },
                        {
                            "value": "Lead Not Reflecting",
                            "isChildPresent": false
                        },
                        {
                            "value": "KYC",
                            "isChildPresent": false
                        },
                        {
                            "value": "Consent",
                            "isChildPresent": false
                        },
                        {
                            "value": "Document Upload",
                            "isChildPresent": false
                        },
                        {
                            "value": "Deviation",
                            "isChildPresent": false
                        },
                        {
                            "value": "Offer & Sanction",
                            "isChildPresent": false
                        },
                        {
                            "value": "Sendback & CPC",
                            "isChildPresent": false
                        },
                        {
                            "value": "Sync",
                            "isChildPresent": false
                        },
                        {
                            "value": "Combined Document",
                            "isChildPresent": false
                        },
                        {
                            "value": "E-Sign",
                            "isChildPresent": false
                        },
                        {
                            "value": "E-Mandate",
                            "isChildPresent": false
                        },
                        {
                            "value": "Other Issues",
                            "isChildPresent": false
                        }
                    ],
                    "value": "Technical issue",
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
      "configName": "Performance-field-BFE-ABM-Dashboard",
      "configValues": [
        {
          "value": "incentive~Incentive~amount",
          "isChildPresent": false
        },
        {
          "value": "collectionEfficiencyPercent~Collection efficiency~percent",
          "isChildPresent": false
        },
        {
          "value": "cdEfficiencyPercent~CD efficiency~percent",
          "isChildPresent": false
        },
        {
          "value": "nilOdPercent~Nil OD to Live cases~percent",
          "isChildPresent": false
        },
        {
          "value": "is30Plus6Mob~30+6 MOB~percent",
          "isChildPresent": false
        }
      ]
    },
    {
      "configName": "Autofin transactions types",
      "configValues": [
        {
          "value": "Installment amount",
          "isChildPresent": false
        },
        {
          "value": "AIC",
          "isChildPresent": false
        },
        {
          "value": "Travel debt",
          "isChildPresent": false
        },
        {
          "value": "Legal charges",
          "isChildPresent": false
        },
        {
          "value": "Cheque return charges",
          "isChildPresent": false
        },
        {
          "value": "Vehicle release charges",
          "isChildPresent": false
        },
        {
          "children": [
            {
              "value": "MLS-KOTAK LIFE INSURANCE",
              "isChildPresent": false
            },
            {
              "value": "MLS-MAXLIFE INSURANCE",
              "isChildPresent": false
            },
            {
              "value": "MAS-NIVBUPA INSURANCE",
              "isChildPresent": false
            },
            {
              "value": "MAS-CARE INSURANCE",
              "isChildPresent": false
            },
            {
              "value": "MOTOR INSURANCE",
              "isChildPresent": false
            }
          ],
          "value": "AUTOFIN_TYPE ~ Insurance",
          "isChildPresent": true
        },
        {
          "value": "Settlement Preclosure Amount",
          "isChildPresent": false
        },
        {
          "value": "Other Charges Received-Non IHM",
          "isChildPresent": false
        }
      ]
    },
    {
      "configName": "MyTasks-field-BCV",
      "configValues": [
        {
          "value": "is3PlusBrokenPTP~3+ Broken PTPs",
          "isChildPresent": false
        },
        {
          "value": "casesToday~Cases Today",
          "isChildPresent": false
        },
        {
          "value": "cashTobeDepositied~Cash to be Deposited~amount",
          "isChildPresent": false
        },
        {
          "value": "ageing3FF~Ageing 3 FF",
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
      "configName": "Performance-field-CSB-ABM-Dashboard",
      "configValues": [
        {
          "value": "incentive~Incentive~amount",
          "isChildPresent": false
        },
        {
          "value": "cdEfficiencyPercent~CD efficiency~percent",
          "isChildPresent": false
        },
        {
          "value": "cdDueCount~ CD due count~percent",
          "isChildPresent": false
        },
        {
          "value": "ageing0PerfPercent~Ageing 0 FF~percent",
          "isChildPresent": false
        },
        {
          "value": "ageing1FFPercent~Ageing 1+ FF~percent~percent",
          "isChildPresent": false
        }
      ]
    },
    {
      "configName": "MyTasks-field-BCV-ABM",
      "configValues": [
        {
          "value": "settlementRequest~Settlement request",
          "isChildPresent": false
        },
        {
          "value": "visitRequests~Visit requests",
          "isChildPresent": false
        },
        {
          "value": "legalSuggested~Legal suggested",
          "isChildPresent": false
        },
        {
          "value": "repoSuggested~Repo suggested",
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
      "configName": "Performance-field-RPV-ABM",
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
          "value": "pnpaCount~PNPA count resolution~percent",
          "isChildPresent": false
        },
        {
          "value": "ageing1FFPercnet~Ageing 1 FF~percent",
          "isChildPresent": false
        },
        {
          "value": "ageing2FF~Ageing 2 FF~percent",
          "isChildPresent": false
        },
        {
          "value": "ageing3FF~Ageing 3 FF~percent",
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
      "configName": "Performance-field-BAU-ABM",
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
          "value": "forwardFlowCases~Forward flow~percent",
          "isChildPresent": false
        },
        {
          "value": "is30Plus6MOB~30+6 MOB~percent",
          "isChildPresent": false
        }
      ]
    },
    {
      "configName": "MyTasks-field-BLM-ABM",
      "configValues": [
        {
          "value": "settlementRequest~Settlement request",
          "isChildPresent": false
        },
        {
          "value": "visitRequests~Visit requests",
          "isChildPresent": false
        },
        {
          "value": "legalSuggested~Legal suggested",
          "isChildPresent": false
        },
        {
          "value": "repoSuggested~Repo suggested",
          "isChildPresent": false
        }
      ]
    },
    {
      "configName": "Performance-field-CBD-ABM",
      "configValues": [
        {
          "value": "collected~Collected~amount",
          "isChildPresent": false
        },
        {
          "value": "bdBook~BD book~amount",
          "isChildPresent": false
        },
        {
          "value": "productivityPerEmployee~Productivity per employee~amount",
          "isChildPresent": false
        },
        {
          "value": "employeesOnZeroCollection~Employees on zero collection",
          "isChildPresent": false
        }
      ]
    },
     {
      "configName": "Source-of-Fund",
      "configValues": [
        {
          "value": "Savings from salary ~ SAVINGS_FROM_SALARY",
          "isChildPresent": false
        },
        {
          "value": "Savings from Business and profession income ~ SAVINGS_FROM_BUSINESS_PROFESSION_INCOME",
          "isChildPresent": false
        },
        {
          "value": "Savings from Agriculture income ~ SAVINGS_FROM_AGRI_INCOME",
          "isChildPresent": false
        },
        {
          "value": "Sale of assets ~ SALE_OF_ASSET",
          "isChildPresent": false
        },
        {
          "value": "Borrowing from employer/bank/FI’s ~ BORROW_FROM_EMPLOYER_BANK_FIS",
          "isChildPresent": false
        },
        {
          "value": "Borrowing from friends/relatives ~ BORROW_FROM_FRIENDS_RELATIVE",
          "isChildPresent": false
        },
        {
          "value": "Insurance claim proceeds ~ INSURANCE_CLAIM_PROCEEDS",
          "isChildPresent": false
        },
        {
          "value": "Proposal Cancellation, refund of Disbursement ~ PROPOSAL_CANCEL_REFUND_OF_DISBURSAL",
          "isChildPresent": false
        },
        {
          "value": "Borrowed Funds ~ BORROWED_FUNDS",
          "isChildPresent": false
        },
        {
          "value": "Own Funds ~ OWN_FUNDS",
          "isChildPresent": false
        },
        {
          "value": "Subsidy ~ SUBSIDY",
          "isChildPresent": false
        }
      ]
    }
  ]
}

''';

final configRespMapSuccess = json.decode(configRespJsonStringSuccess);

final configRespModelSuccess =
    ConfigResponseModel.fromJson(configRespMapSuccess);

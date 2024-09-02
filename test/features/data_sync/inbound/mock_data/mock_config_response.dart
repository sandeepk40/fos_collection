import "dart:convert";

import "package:fos_collection/features/data_sync/inbound/data/models/config_response_model.dart";

final configRespJsonStringSuccess = '''
{
    "status": "success",
    "data": [
        {
            "configName": "Performance-field-BFE",
            "configValues": [
                {
                    "value": "collectionEfficiency~Collection efficiency~percent",
                    "isChildPresent": false,
                    "children": null
                },
                {
                    "value": "cdEfficiency~CD efficiency~percent",
                    "isChildPresent": false,
                    "children": null
                },
                {
                    "value": "nilOdPercent~Nil OD to Live cases~percent",
                    "isChildPresent": false,
                    "children": null
                },
                {
                    "value": "is30Plus6MOB~30+6 MOB~percent",
                    "isChildPresent": false,
                    "children": null
                }
            ]
        },
        {
            "configName": "AutoFin transactions codes",
            "configValues": [
                {
                    "value": "CHEQUE RETURN CHARGES ~ 150 ",
                    "isChildPresent": false,
                    "children": null
                },
                {
                    "value": "LEGAL CHARGES ~ 211 ",
                    "isChildPresent": false,
                    "children": null
                },
                {
                    "value": "VEHICLE RELEASE CHARGES ~ 258 ",
                    "isChildPresent": false,
                    "children": null
                },
                {
                    "value": "INSTALLMENT AMOUNT ~ 27 ",
                    "isChildPresent": false,
                    "children": null
                },
                {
                    "value": "AIC ~ 5 ",
                    "isChildPresent": false,
                    "children": null
                },
                {
                    "value": "CASH HANDLING CHARGES ~ 0 ",
                    "isChildPresent": false,
                    "children": null
                },
                {
                    "value": "TRAVEL DEBT ~ 123 ",
                    "isChildPresent": false,
                    "children": null
                },
                {
                    "value": "AUTOFIN_CODES ~ Insurance",
                    "isChildPresent": true,
                    "children": [
                        {
                            "value": "MLS-KOTAK LIFE INSURANCE ~ 232",
                            "isChildPresent": false,
                            "children": null
                        },
                        {
                            "value": "MAS-CARE INSURANCE ~ 289",
                            "isChildPresent": false,
                            "children": null
                        },
                        {
                            "value": "MOTOR INSURANCE ~ 47",
                            "isChildPresent": false,
                            "children": null
                        },
                        {
                            "value": "MLS-MAXLIFE INSURANCE ~ 305",
                            "isChildPresent": false,
                            "children": null
                        },
                        {
                            "value": "MAS-NIVBUPA INSURANCE ~ 296",
                            "isChildPresent": false,
                            "children": null
                        }
                    ]
                }
            ]
        },
        {
            "configName": "kFEsOfflineNoOfRecipeCollectionLimit",
            "configValues": [
                {
                    "value": "7",
                    "isChildPresent": false,
                    "children": null
                }
            ]
        },
        {
            "configName": "Performance-field-BLM",
            "configValues": [
                {
                    "value": "collectionEfficiency~Collection efficiency~percent",
                    "isChildPresent": false,
                    "children": null
                },
                {
                    "value": "cdEfficiency~CD efficiency~percent",
                    "isChildPresent": false,
                    "children": null
                },
                {
                    "value": "forwardFlowCases~Forward Flow~percent",
                    "isChildPresent": false,
                    "children": null
                },
                {
                    "value": "is30Plus6MOB~30+6 MOB~percent",
                    "isChildPresent": false,
                    "children": null
                }
            ]
        },
        {
            "configName": "Performance-field-CNP",
            "configValues": [
                {
                    "value": "collectionEfficiency~Collection efficiency~percent",
                    "isChildPresent": false,
                    "children": null
                },
                {
                    "value": "pnpaCount~PNPA count resolution~percent",
                    "isChildPresent": false,
                    "children": null
                },
                {
                    "value": "ageing3FF~Ageing 3 FF~percent",
                    "isChildPresent": false,
                    "children": null
                },
                {
                    "value": "npaResolution~NPA Resolution~percent",
                    "isChildPresent": false,
                    "children": null
                }
            ]
        },
        {
            "configName": "Performance-field-CBD",
            "configValues": [
                {
                    "value": "collected~Collected~amount",
                    "isChildPresent": false,
                    "children": null
                },
                {
                    "value": "bdBook~BD book~amount",
                    "isChildPresent": false,
                    "children": null
                }
            ]
        },
        {
            "configName": "kTravelDebtExceedLimit",
            "configValues": [
                {
                    "value": "500",
                    "isChildPresent": false,
                    "children": null
                }
            ]
        },
        {
            "configName": "MyTasks-field-BSO",
            "configValues": [
                {
                    "value": "casesToday~Cases Today",
                    "isChildPresent": false,
                    "children": null
                },
                {
                    "value": "ageing1FF~Ageing 1 FF",
                    "isChildPresent": false,
                    "children": null
                },
                {
                    "value": "ageing3FF~Ageing 3 FF",
                    "isChildPresent": false,
                    "children": null
                },
                {
                    "value": "is3PlusBrokenPTP~3 Broken PTPs",
                    "isChildPresent": false,
                    "children": null
                },
                {
                    "value": "cashTobeDepositied~Cash to be Deposited~amount",
                    "isChildPresent": false,
                    "children": null
                }
            ]
        },
        {
            "configName": "kAddCommentsMaxLength",
            "configValues": [
                {
                    "value": "500",
                    "isChildPresent": false,
                    "children": null
                }
            ]
        },
        {
            "configName": "FinOne transactions codes",
            "configValues": [
                {
                    "value": "TRAVEL DEBT ~ 20123",
                    "isChildPresent": false,
                    "children": null
                },
                {
                    "value": "TOTAL OVERDUE AMOUNT ~ 9",
                    "isChildPresent": false,
                    "children": null
                },
                {
                    "value": "FINNONE_CODES ~ Insurance",
                    "isChildPresent": true,
                    "children": [
                        {
                            "value": "MLS-KOTAK LIFE INSURANCE ~ 232",
                            "isChildPresent": false,
                            "children": null
                        },
                        {
                            "value": "MOTOR INSURANCE ~ 238",
                            "isChildPresent": false,
                            "children": null
                        },
                        {
                            "value": "MAS-CARE INSURANCE ~ 289",
                            "isChildPresent": false,
                            "children": null
                        },
                        {
                            "value": "MAS-NIVBUPA INSURANCE ~ 296",
                            "isChildPresent": false,
                            "children": null
                        },
                        {
                            "value": "MLS-MAXLIFE INSURANCE ~ 3051",
                            "isChildPresent": false,
                            "children": null
                        }
                    ]
                }
            ]
        },
        {
            "configName": "viewSOASuccessFileName",
            "configValues": [
                {
                    "value": "Success.html",
                    "isChildPresent": false,
                    "children": null
                }
            ]
        },
        {
            "configName": "denomination",
            "configValues": [
                {
                    "value": "1",
                    "isChildPresent": false,
                    "children": null
                },
                {
                    "value": "2",
                    "isChildPresent": false,
                    "children": null
                },
                {
                    "value": "5",
                    "isChildPresent": false,
                    "children": null
                },
                {
                    "value": "10",
                    "isChildPresent": false,
                    "children": null
                },
                {
                    "value": "20",
                    "isChildPresent": false,
                    "children": null
                },
                {
                    "value": "50",
                    "isChildPresent": false,
                    "children": null
                },
                {
                    "value": "100",
                    "isChildPresent": false,
                    "children": null
                },
                {
                    "value": "200",
                    "isChildPresent": false,
                    "children": null
                },
                {
                    "value": "500",
                    "isChildPresent": false,
                    "children": null
                }
            ]
        },
        {
            "configName": "MyTasks-field-BAU",
            "configValues": [
                {
                    "value": "casesToday~Cases Today",
                    "isChildPresent": false,
                    "children": null
                },
                {
                    "value": "cashTobeDepositied~Cash to be Deposited~amount",
                    "isChildPresent": false,
                    "children": null
                },
                {
                    "value": "ffContracts~FF Contracts",
                    "isChildPresent": false,
                    "children": null
                },
                {
                    "value": "is30Plus6MOBContracts~30+6 MOB Contracts",
                    "isChildPresent": false,
                    "children": null
                },
                {
                    "value": "is3PlusBrokenPTP~3 Broken PTPs",
                    "isChildPresent": false,
                    "children": null
                }
            ]
        },
        {
            "configName": "Performance-field-BRE",
            "configValues": [
                {
                    "value": "collectionEfficiency~Collection efficiency~percent",
                    "isChildPresent": false,
                    "children": null
                },
                {
                    "value": "cdEfficiency~CD efficiency~percent",
                    "isChildPresent": false,
                    "children": null
                },
                {
                    "value": "forwardFlowCases~Forward Flow~percent",
                    "isChildPresent": false,
                    "children": null
                },
                {
                    "value": "is30Plus6MOB~30+6 MOB~percent",
                    "isChildPresent": false,
                    "children": null
                }
            ]
        },
        {
            "configName": "Performance-field-BCV",
            "configValues": [
                {
                    "value": "collectionEfficiency~Collection efficiency~percent",
                    "isChildPresent": false,
                    "children": null
                },
                {
                    "value": "earlyDelinquency~Early delinquency~percent",
                    "isChildPresent": false,
                    "children": null
                },
                {
                    "value": "nilOdPercent~Nil OD to Live cases~percent",
                    "isChildPresent": false,
                    "children": null
                },
                {
                    "value": "is30Plus6MOB~30+6 MOB~percent",
                    "isChildPresent": false,
                    "children": null
                }
            ]
        },
        {
            "configName": "MyTasks-field-CHB",
            "configValues": [
                {
                    "value": "casesToday~Cases Today",
                    "isChildPresent": false,
                    "children": null
                },
                {
                    "value": "cashTobeDepositied~Cash to be Deposited~amount",
                    "isChildPresent": false,
                    "children": null
                },
                {
                    "value": "ageing3FF~Ageing 3 FF",
                    "isChildPresent": false,
                    "children": null
                },
                {
                    "value": "ageing2FF~Ageing 2 FF",
                    "isChildPresent": false,
                    "children": null
                },
                {
                    "value": "is3PlusBrokenPTP~3 Broken PTPs",
                    "isChildPresent": false,
                    "children": null
                }
            ]
        },
        {
            "configName": "Helpdesk issue Types",
            "configValues": [
                {
                    "value": "Technical issues",
                    "isChildPresent": true,
                    "children": [
                        {
                            "value": "Login and Authentication Problems",
                            "isChildPresent": false,
                            "children": null
                        },
                        {
                            "value": "App Crashes and Freezes",
                            "isChildPresent": false,
                            "children": null
                        },
                        {
                            "value": "Device deregisteration required",
                            "isChildPresent": false,
                            "children": null
                        },
                        {
                            "value": "Other issue, specify",
                            "isChildPresent": false,
                            "children": null
                        }
                    ]
                },
                {
                    "value": "Collections issues",
                    "isChildPresent": true,
                    "children": [
                        {
                            "value": "Payment done but receipt message or link not received to customer, specify",
                            "isChildPresent": false,
                            "children": null
                        },
                        {
                            "value": "QR code not generated",
                            "isChildPresent": false,
                            "children": null
                        },
                        {
                            "value": "Payment received but not reflecting in SOA",
                            "isChildPresent": false,
                            "children": null
                        },
                        {
                            "value": "Payment link not triggered to customer",
                            "isChildPresent": false,
                            "children": null
                        }
                    ]
                }
            ]
        },
        {
            "configName": "kDailyCashCollectionLimit",
            "configValues": [
                {
                    "value": "199999",
                    "isChildPresent": false,
                    "children": null
                }
            ]
        },
        {
            "configName": "Performance-field-BAU",
            "configValues": [
                {
                    "value": "collectionEfficiency~Collection efficiency~percent",
                    "isChildPresent": false,
                    "children": null
                },
                {
                    "value": "cdEfficiency~CD efficiency~percent",
                    "isChildPresent": false,
                    "children": null
                },
                {
                    "value": "forwardFlowCases~Forward Flow~percent",
                    "isChildPresent": false,
                    "children": null
                },
                {
                    "value": "is30Plus6MOB~30+6 MOB~percent",
                    "isChildPresent": false,
                    "children": null
                }
            ]
        },
        {
            "configName": "Autofin transactions types",
            "configValues": [
                {
                    "value": "Installment amount",
                    "isChildPresent": false,
                    "children": null
                },
                {
                    "value": "AIC",
                    "isChildPresent": false,
                    "children": null
                },
                {
                    "value": "Legal charges",
                    "isChildPresent": false,
                    "children": null
                },
                {
                    "value": "Cheque return charges",
                    "isChildPresent": false,
                    "children": null
                },
                {
                    "value": "Vehicle release charges",
                    "isChildPresent": false,
                    "children": null
                },
                {
                    "value": "Travel debt",
                    "isChildPresent": false,
                    "children": null
                },
                {
                    "value": "AUTOFIN_TYPE ~ Insurance",
                    "isChildPresent": true,
                    "children": [
                        {
                            "value": "MLS-KOTAK LIFE INSURANCE",
                            "isChildPresent": false,
                            "children": null
                        },
                        {
                            "value": "MLS-MAXLIFE INSURANCE",
                            "isChildPresent": false,
                            "children": null
                        },
                        {
                            "value": "MAS-NIVBUPA INSURANCE",
                            "isChildPresent": false,
                            "children": null
                        },
                        {
                            "value": "MAS-CARE INSURANCE",
                            "isChildPresent": false,
                            "children": null
                        },
                        {
                            "value": "MOTOR INSURANCE",
                            "isChildPresent": false,
                            "children": null
                        }
                    ]
                }
            ]
        },
        {
            "configName": "Performance-field-CHB",
            "configValues": [
                {
                    "value": "collectionEfficiency~Collection efficiency~percent",
                    "isChildPresent": false,
                    "children": null
                },
                {
                    "value": "pnpaCount~PNPA count resolution~percent",
                    "isChildPresent": false,
                    "children": null
                },
                {
                    "value": "ageing3FF~Ageing 3 FF~percent",
                    "isChildPresent": false,
                    "children": null
                },
                {
                    "value": "ageing2FF~Ageing 2 FF~percent",
                    "isChildPresent": false,
                    "children": null
                }
            ]
        },
        {
            "configName": "MyTasks-field-BRE",
            "configValues": [
                {
                    "value": "casesToday~Cases Today",
                    "isChildPresent": false,
                    "children": null
                },
                {
                    "value": "ffContracts~FF Contracts",
                    "isChildPresent": false,
                    "children": null
                },
                {
                    "value": "is30Plus6MOBContracts~30+6 MOB Contracts",
                    "isChildPresent": false,
                    "children": null
                },
                {
                    "value": "lastPlusCurrentMonthUnpaid~Last + Current Month Unpaid",
                    "isChildPresent": false,
                    "children": null
                },
                {
                    "value": "is3PlusBrokenPTP~3 Broken PTPs",
                    "isChildPresent": false,
                    "children": null
                },
                {
                    "value": "cashTobeDepositied~Cash to be Deposited~amount",
                    "isChildPresent": false,
                    "children": null
                }
            ]
        },
        {
            "configName": "MyTasks-field-BCV",
            "configValues": [
                {
                    "value": "casesToday~Cases Today",
                    "isChildPresent": false,
                    "children": null
                },
                {
                    "value": "cashTobeDepositied~Cash to be Deposited~amount",
                    "isChildPresent": false,
                    "children": null
                },
                {
                    "value": "ageing3FF~Ageing 3 FF",
                    "isChildPresent": false,
                    "children": null
                },
                {
                    "value": "ageing2FF~Ageing 2 FF",
                    "isChildPresent": false,
                    "children": null
                },
                {
                    "value": "is3PlusBrokenPTP~3 Broken PTPs",
                    "isChildPresent": false,
                    "children": null
                }
            ]
        },
        {
            "configName": "kFEsOfflineAmountCollectionLimit",
            "configValues": [
                {
                    "value": "300000",
                    "isChildPresent": false,
                    "children": null
                }
            ]
        },
        {
            "configName": "supportedFormat",
            "configValues": [
                {
                    "value": ".pdf",
                    "isChildPresent": false,
                    "children": null
                },
                {
                    "value": ".jpg",
                    "isChildPresent": false,
                    "children": null
                },
                {
                    "value": ".jpeg",
                    "isChildPresent": false,
                    "children": null
                },
                {
                    "value": ".png",
                    "isChildPresent": false,
                    "children": null
                },
                {
                    "value": ".tiff",
                    "isChildPresent": false,
                    "children": null
                }
            ]
        },
        {
            "configName": "cashDueDayMaxLimit",
            "configValues": [
                {
                    "value": "2",
                    "isChildPresent": false,
                    "children": null
                }
            ]
        },
        {
            "configName": "MyTasks-field-BFE",
            "configValues": [
                {
                    "value": "casesToday~Cases Today",
                    "isChildPresent": false,
                    "children": null
                },
                {
                    "value": "cashTobeDepositied~Cash to be Deposited~amount",
                    "isChildPresent": false,
                    "children": null
                },
                {
                    "value": "stage3Contracts~Stage 3 contracts",
                    "isChildPresent": false,
                    "children": null
                },
                {
                    "value": "is30Plus6MOBContracts~30+6 MOB Contracts",
                    "isChildPresent": false,
                    "children": null
                },
                {
                    "value": "ffContracts~FF Contracts",
                    "isChildPresent": false,
                    "children": null
                },
                {
                    "value": "is3PlusBrokenPTP~3 Broken PTPs",
                    "isChildPresent": false,
                    "children": null
                }
            ]
        },
        {
            "configName": "PersonContacted",
            "configValues": [
                {
                    "value": "Customer",
                    "isChildPresent": false,
                    "children": null
                },
                {
                    "value": "Neighbour",
                    "isChildPresent": false,
                    "children": null
                },
                {
                    "value": "Guarantor",
                    "isChildPresent": false,
                    "children": null
                },
                {
                    "value": "Customer Family/Relative/ Friend/Other",
                    "isChildPresent": false,
                    "children": null
                },
                {
                    "value": "Co-borrower",
                    "isChildPresent": false,
                    "children": null
                },
                {
                    "value": "No contact",
                    "isChildPresent": false,
                    "children": null
                },
                {
                    "value": "Office staff",
                    "isChildPresent": false,
                    "children": null
                }
            ]
        },
        {
            "configName": "viewSOAContractNotExist",
            "configValues": [
                {
                    "value": "ContractNotExist.html",
                    "isChildPresent": false,
                    "children": null
                }
            ]
        },
        {
            "configName": "MyTasks-field-CNP",
            "configValues": [
                {
                    "value": "casesToday~Cases Today",
                    "isChildPresent": false,
                    "children": null
                },
                {
                    "value": "cashTobeDepositied~Cash to be Deposited~amount",
                    "isChildPresent": false,
                    "children": null
                },
                {
                    "value": "ageing3FF~Ageing 3 FF",
                    "isChildPresent": false,
                    "children": null
                },
                {
                    "value": "ageing4to12FF~Ageing 4-12 FF",
                    "isChildPresent": false,
                    "children": null
                },
                {
                    "value": "is3PlusBrokenPTP~3 Broken PTPs",
                    "isChildPresent": false,
                    "children": null
                }
            ]
        },
        {
            "configName": "MyTasks-field-CBD",
            "configValues": [
                {
                    "value": "casesToday~Cases Today",
                    "isChildPresent": false,
                    "children": null
                },
                {
                    "value": "cashTobeDepositied~Cash to be Deposited~amount",
                    "isChildPresent": false,
                    "children": null
                },
                {
                    "value": "repoStockCount~Repo Stock",
                    "isChildPresent": false,
                    "children": null
                },
                {
                    "value": "is3PlusBrokenPTP~3 Broken PTPs",
                    "isChildPresent": false,
                    "children": null
                }
            ]
        },
        {
            "configName": "ProofOfVisit",
            "configValues": [
                {
                    "value": "Factory photo",
                    "isChildPresent": false,
                    "children": null
                },
                {
                    "value": "House photo",
                    "isChildPresent": false,
                    "children": null
                },
                {
                    "value": "Shop photo",
                    "isChildPresent": false,
                    "children": null
                },
                {
                    "value": "Warehouse photo",
                    "isChildPresent": false,
                    "children": null
                },
                {
                    "value": "Other",
                    "isChildPresent": false,
                    "children": null
                }
            ]
        },
        {
            "configName": "MyTasks-field-BLM",
            "configValues": [
                {
                    "value": "casesToday~Cases Today",
                    "isChildPresent": false,
                    "children": null
                },
                {
                    "value": "cashTobeDepositied~Cash to be Deposited~amount",
                    "isChildPresent": false,
                    "children": null
                },
                {
                    "value": "ffContracts~FF Contracts",
                    "isChildPresent": false,
                    "children": null
                },
                {
                    "value": "is30Plus6MOBContracts~30+6 MOB Contracts",
                    "isChildPresent": false,
                    "children": null
                },
                {
                    "value": "is3PlusBrokenPTP~3 Broken PTPs",
                    "isChildPresent": false,
                    "children": null
                }
            ]
        },
        {
            "configName": "VehicleWith",
            "configValues": [
                {
                    "value": "Customer",
                    "isChildPresent": false,
                    "children": null
                },
                {
                    "value": "Customer Family/ Relative/ Friend/Other",
                    "isChildPresent": false,
                    "children": null
                },
                {
                    "value": "RTO/ Police",
                    "isChildPresent": false,
                    "children": null
                },
                {
                    "value": "Forest Department",
                    "isChildPresent": false,
                    "children": null
                },
                {
                    "value": "Dealership/ Workshop",
                    "isChildPresent": false,
                    "children": null
                },
                {
                    "value": "Co borrower",
                    "isChildPresent": false,
                    "children": null
                },
                {
                    "value": "Guarantor",
                    "isChildPresent": false,
                    "children": null
                },
                {
                    "value": "Abandon/ Road Side",
                    "isChildPresent": false,
                    "children": null
                }
            ]
        },
        {
            "configName": "Penny Drop Name Percentage",
            "configValues": [
                {
                    "value": "80 ~ 100 ~ above80",
                    "isChildPresent": false,
                    "children": null
                },
                {
                    "value": "60 ~ 80 ~ between60To80",
                    "isChildPresent": false,
                    "children": null
                },
                {
                    "value": "0 ~ 60 ~ below60",
                    "isChildPresent": false,
                    "children": null
                }
            ]
        },
        {
            "configName": "kMaxFileLengthForAttactment",
            "configValues": [
                {
                    "value": "4",
                    "isChildPresent": false,
                    "children": null
                }
            ]
        },
        {
            "configName": "Performance-field-CSB",
            "configValues": [
                {
                    "value": "cdEfficiency~CD efficiency~percent",
                    "isChildPresent": false,
                    "children": null
                },
                {
                    "value": "cdDueCount~CD due count~percent",
                    "isChildPresent": false,
                    "children": null
                },
                {
                    "value": "ageing0PerfPercent~Ageing  0 FF~percent",
                    "isChildPresent": false,
                    "children": null
                },
                {
                    "value": "ageing1plusFFPercnet~Ageing  1+ FF~percent",
                    "isChildPresent": false,
                    "children": null
                }
            ]
        },
        {
            "configName": "chequeDdDueDayMaxLimit",
            "configValues": [
                {
                    "value": "4",
                    "isChildPresent": false,
                    "children": null
                }
            ]
        },
        {
            "configName": "MyTasks-field-CSB",
            "configValues": [
                {
                    "value": "casesToday~Cases Today",
                    "isChildPresent": false,
                    "children": null
                },
                {
                    "value": "cashTobeDepositied~Cash to be Deposited~amount",
                    "isChildPresent": false,
                    "children": null
                },
                {
                    "value": "unpaidCCcases~Unpaid CC cases",
                    "isChildPresent": false,
                    "children": null
                },
                {
                    "value": "ageing2FF~Ageing 2 FF",
                    "isChildPresent": false,
                    "children": null
                },
                {
                    "value": "fiAssigned~FI Assigned",
                    "isChildPresent": false,
                    "children": null
                },
                {
                    "value": "is3PlusBrokenPTP~3 Broken PTPs",
                    "isChildPresent": false,
                    "children": null
                }
            ]
        },
        {
            "configName": "Performance-field-BSO",
            "configValues": [
                {
                    "value": "collectionEfficiency~Collection efficiency~percent",
                    "isChildPresent": false,
                    "children": null
                },
                {
                    "value": "cdEfficiency~CD efficiency~percent",
                    "isChildPresent": false,
                    "children": null
                },
                {
                    "value": "ageing1FFPercnet~Ageing 1 FF~percent",
                    "isChildPresent": false,
                    "children": null
                },
                {
                    "value": "pnpaCount~PNPA count resolution~percent",
                    "isChildPresent": false,
                    "children": null
                }
            ]
        },
        {
            "configName": "finOne transactions types",
            "configValues": [
                {
                    "value": "Total overdue amount",
                    "isChildPresent": false,
                    "children": null
                },
                {
                    "value": "Travel debt",
                    "isChildPresent": false,
                    "children": null
                },
                {
                    "value": "FINNONE_TYPE ~ Insurance",
                    "isChildPresent": true,
                    "children": [
                        {
                            "value": "MLS-KOTAK LIFE INSURANCE",
                            "isChildPresent": false,
                            "children": null
                        },
                        {
                            "value": "MLS-MAXLIFE INSURANCE",
                            "isChildPresent": false,
                            "children": null
                        },
                        {
                            "value": "MAS-NIVBUPA INSURANCE",
                            "isChildPresent": false,
                            "children": null
                        },
                        {
                            "value": "MAS-CARE INSURANCE",
                            "isChildPresent": false,
                            "children": null
                        },
                        {
                            "value": "MOTOR INSURANCE",
                            "isChildPresent": false,
                            "children": null
                        }
                    ]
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
            "configName": "Performance-field-RCV3",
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
                    "value": "is3PlusBrokenPTP~3+ Broken PTPs",
                    "isChildPresent": false
                }
            ]
        },
        {
            "configName": "MyTasks-field-RCV3",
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
                    "value": "is3PlusBrokenPTP~3+ Broken PTPs",
                    "isChildPresent": false
                }
            ]
        },
        {
            "configName": "MyTasks-field-RTL",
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
                    "value": "is3PlusBrokenPTP~3+ Broken PTPs",
                    "isChildPresent": false
                }
            ]
        },{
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
            "configName": "Performance-field-RCV3-ABM",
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
            "configName": "MyTasks-field-RPV-ABM",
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
                    "value": "is3PlusBrokenPTP~3+ Broken PTPs",
                    "isChildPresent": false
                }
            ]
        },
        {
            "configName": "MyTasks-field-RCV3-ABM",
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
                    "value": "is3PlusBrokenPTP~3+ Broken PTPs",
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
      "configName": "Performance-field-RCV3-ABM-Dashboard",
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
            "configName": "MyTasks-field-RTL-ABM",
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
                    "value": "is3PlusBrokenPTP~3+ Broken PTPs",
                    "isChildPresent": false
                }
            ]
        }
    ],
    "errorCode": "",
    "errorResponse": null
}
''';

final configRespMapSuccess = json.decode(configRespJsonStringSuccess);

final configRespModelSuccess =
    ConfigResponseModel.fromJson(configRespMapSuccess);

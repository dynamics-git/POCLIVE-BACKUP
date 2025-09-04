// report 50015 "Inspection Datasheet PO"
// {
//     ApplicationArea = All;
//     Caption = 'Inspection Datasheet PO';
//     UsageCategory = ReportsAndAnalysis;
//     DefaultLayout = RDLC;
//     RDLCLayout = './src/RDLC/InspectDatasheetPOReport.rdlc';

//     dataset
//     {
//         dataitem(CompanyInformation; "Company Information")
//         {


//             column(Name_CompanyInformation; Name)
//             {
//             }
//             column(Address_CompanyInformation; Address)
//             {
//             }
//             column(PhoneNo_CompanyInformation; "Phone No.")
//             {
//             }
//             column(PhoneNo2_CompanyInformation; "Phone No. 2")
//             {
//             }
//             column(EMail_CompanyInformation; "E-Mail")
//             {
//             }
//         }
//         dataitem(InspectDataHeader; "Inspection Datasheet Header")
//         {
//             RequestFilterFields = "No.";
//             DataItemTableView = SORTING("No.");

//             column(USERID; USERID)
//             {
//             }
//             column(PrintedBy; USERID)
//             {
//             }
//             column(COMPANYNAME; COMPANYNAME)
//             {
//             }
//             column(VehicleNo_InspectDataHeader; "Vehicle No")
//             {
//             }
//             column(ContainerNo_InspectDataHeader; "Container No")
//             {
//             }
//             column(WBTicketNo_InspectDataHeader; "WB Ticket No")
//             {
//             }
//             column(LabType_InspectDataHeader; "Lab Type")
//             {
//             }
//             column(PurchaseOrderNo_InspectDataHeader; "Purchase Order No.")
//             {
//             }
//             column(InspectDataHeader_UnitofMeasureCode; "Unit of Measure Code")
//             {
//             }

//             column(PrintedDate; FORMAT(TODAY, 0, 4))
//             {
//             }
//             column(InspectDataHeader_Quantity; Quantity)
//             {
//             }
//             column(InspectDataHeader__Item_Description_; "Item Description")
//             {
//             }
//             column(InspectDataHeader__Item_No__; ItemNo)
//             {
//             }
//             column(InspectDataHeader__Order_No__; "Sales Order No.")
//             {
//             }
//             column(InspectDataHeader__Posting_Date_; "Posting Date")
//             {
//             }
//             column(InspectDataHeader__Document_Date_; "Document Date")
//             {
//             }

//             column(InspectDataHeader__Vendor_Name_; "Vendor Name")
//             {
//             }
//             column(InspectDataHeader_Description; Description)
//             {
//             }
//             column(InspectDataHeader__Vendor_No__; "Vendor No.")
//             {
//             }
//             column(InspectDataHeader__No__; "No.")
//             {
//             }

//             dataitem("Inspection Datasheet Line"; "Inspection Datasheet Line")
//             {
//                 DataItemLinkReference = InspectDataHeader;
//                 DataItemLink = "Document No." = FIELD("No.");
//                 DataItemTableView = SORTING("Character Code", "Character Group No.");

//                 column(Inspection_Datasheet_Line_Description; Description)
//                 {
//                 }
//                 column(QCTestMethod_InspectionDatasheetLine; "QC Test Method")
//                 {
//                 }
//                 column(Inspection_Datasheet_Line__Normal_Value__Num__; "Normal Value (Num)")
//                 {
//                 }
//                 column(Inspection_Datasheet_Line__Unit_of_Measure_Code_; "Unit of Measure Code")
//                 {
//                 }
//                 column(Inspection_Datasheet_Line__Character_Code_; "Character Code")
//                 {
//                 }
//                 column(Inspection_Datasheet_Line__Min__Value__Text__; "Min. Value (Text)")
//                 {
//                 }
//                 column(Inspection_Datasheet_Line__Min__Value__Num__; "Min. Value (Num)")
//                 {
//                 }
//                 column(Inspection_Datasheet_Line__Max__Value__Text__; "Max. Value (Text)")
//                 {
//                 }
//                 column(Inspection_Datasheet_Line__Max__Value__Num__; "Max. Value (Num)")
//                 {
//                 }
//                 column(Inspection_Datasheet_Line__Max__Value__Text___Control1000000029; "Max. Value (Text)")
//                 {
//                 }
//                 column(Inspection_Datasheet_Line__Min__Value__Text___Control1000000031; "Min. Value (Text)")
//                 {
//                 }
//                 column(Inspection_Datasheet_Line__Normal_Value__Text___Control1000000033; "Normal Value (Text)")
//                 {
//                 }
//                 column(Inspection_Datasheet_Line__Normal_Value__Num___Control1000000035; "Normal Value (Num)")
//                 {
//                 }
//                 column(Inspection_Datasheet_Line__Min__Value__Num___Control1000000036; "Min. Value (Num)")
//                 {
//                 }
//                 column(Inspection_Datasheet_Line__Max__Value__Num___Control1000000037; "Max. Value (Num)")
//                 {
//                 }
//                 column(Inspection_Datasheet_Line__Unit_of_Measure_Code__Control1000000038; "Unit of Measure Code")
//                 {
//                 }
//                 column(Inspection_Datasheet_Line_Description_Control1000000043; Description)
//                 {
//                 }
//                 column(Inspection_Datasheet_Line__Sampling_Plan_Code__Control1000000045; "Sampling Plan Code")
//                 {
//                 }
//                 column(Inspection_Datasheet_Line__Character_Code__Control1000000047; "Character Code")
//                 {
//                 }
//                 column(Inspection_Datasheet_Line__Actual_Value__Num__; "Actual Value (Num)")
//                 {
//                 }
//                 column(Inspection_Datasheet_Line__Actual__Value__Text__; "Actual  Value (Text)")
//                 {
//                 }
//                 column(Inspection_Datasheet_Line__Normal_Value__Text__Caption; FIELDCAPTION("Normal Value (Text)"))
//                 {
//                 }
//                 column(Inspection_Datasheet_Line__Sampling_Plan_Code_Caption; FIELDCAPTION("Sampling Plan Code"))
//                 {
//                 }
//                 column(Inspection_Datasheet_Line__Min__Value__Text__Caption; FIELDCAPTION("Min. Value (Text)"))
//                 {
//                 }
//                 column(Inspection_Datasheet_Line__Max__Value__Text__Caption; FIELDCAPTION("Max. Value (Text)"))
//                 {
//                 }
//                 column(Inspection_Datasheet_Line_DescriptionCaption; FIELDCAPTION(Description))
//                 {
//                 }
//                 column(Inspection_Datasheet_Line__Max__Value__Num__Caption; FIELDCAPTION("Max. Value (Num)"))
//                 {
//                 }
//                 column(Inspection_Datasheet_Line__Min__Value__Num__Caption; FIELDCAPTION("Min. Value (Num)"))
//                 {
//                 }
//                 column(Inspection_Datasheet_Line__Normal_Value__Num__Caption; FIELDCAPTION("Normal Value (Num)"))
//                 {
//                 }
//                 column(Inspection_Datasheet_Line__Unit_of_Measure_Code_Caption; FIELDCAPTION("Unit of Measure Code"))
//                 {
//                 }
//                 column(Inspection_Datasheet_Line__Character_Code_Caption; FIELDCAPTION("Character Code"))
//                 {
//                 }
//                 column(Inspection_Datasheet_Line_Document_No_; "Document No.")
//                 {
//                 }
//                 column(Inspection_Datasheet_Line_Line_No_; "Line No.")
//                 {
//                 }
//                 column(Inspection_Datasheet_Line_Character_Group_No_; "Character Group No.")
//                 {
//                 }
//             }




//             trigger OnAfterGetRecord()
//             var
//                 Items: Record Item;
//             begin
//                 Items.Reset();
//                 InspectDataHeader.SetFilter("Sales Order No.", '= %1', '');
//                 InspectDataHeader.SetFilter("Purchase Order No.", '<> %1', '');
//                 items.SetRange("No.", ItemNo);
//                 InspectDataHeader.SetFilter("Document Date", '>= %1', StartDate);
//                 InspectDataHeader.SetFilter("Document Date", '<= %1', EndDate);
//                 IF InspectDataHeader.FindFirst() then
//                     ItemNo := Items."No.";
//                 // IF InspectDataHeader.Count = 0 then
//                 //     Error('No record found with %1 Item', ItemNo);

//             end;
//         }
//         dataitem(reqData; Integer)
//         {
//             DataItemTableView = SORTING(Number) WHERE(Number = CONST(1));
//             column(StartDate; StartDate)
//             {
//             }
//             column(EndDate; EndDate)
//             {
//             }
//             column(ApproveValue; ApproveValue)
//             { }
//             column(RejectValue; RejectValue)
//             { }
//             column(ItemNo; ItemNo)
//             {
//             }
//             // trigger OnAfterGetRecord()
//             // begin
//             //     InspectDataHeader.Reset();
//             //     InspectDataHeader.SetFilter("Purchase Order No.", '<> %1', '');
//             //     InspectDataHeader.SetRange("Item No.", ItemNo);
//             //     InspectDataHeader.SetFilter("Document Date", '>= %1', StartDate);
//             //     InspectDataHeader.SetFilter("Document Date", '<= %1', EndDate);
//             //     IF InspectDataHeader.FindSet() then
//             //         IF InspectDataHeader.Count = 0 then
//             //             Error('No record found with %1 Item', ItemNo);

//             // end;
//         }

//     }
//     requestpage
//     {
//         layout
//         {
//             area(Content)
//             {
//                 group(Filter)
//                 {
//                     //     field("Start Date"; StartDate)
//                     //     {
//                     //         ApplicationArea = All;
//                     //         Caption = 'Start Date';
//                     //         trigger OnValidate()
//                     //         begin


//                     //         end;
//                     //     }
//                     //     field("End Date"; EndDate)
//                     //     {
//                     //         ApplicationArea = All;
//                     //         Caption = 'End Date';
//                     //         trigger OnValidate()
//                     //         begin
//                     //             If EndDate < StartDate
//                     //             then
//                     //                 Error('End date can not be lower than start date');

//                     //         end;
//                     //     }
//                     //     field("Approved Status"; ApprovedStatus)
//                     //     {
//                     //         ApplicationArea = All;
//                     //         Caption = 'Approved Status';
//                     //         trigger OnValidate()
//                     //         begin
//                     //             IF NOT RejectStatus Then
//                     //                 if ApprovedStatus then ApproveValue := 'Yes' ELse ApproveValue := 'No';

//                     //         end;
//                     //     }
//                     //     field("Reject Status"; RejectStatus)
//                     //     {
//                     //         ApplicationArea = All;
//                     //         Caption = 'Reject Status';
//                     //         trigger OnValidate()
//                     //         begin
//                     //             IF NOT ApprovedStatus Then
//                     //                 IF RejectStatus then RejectValue := 'Yes' else RejectValue := 'No';
//                     //         end;
//                     //     }
//                     //     field("Item No."; ItemNo)
//                     //     {
//                     //         ApplicationArea = All;
//                     //         Caption = 'Item No.';
//                     //         TableRelation = Item;
//                     //     }

//                 }
//             }
//         }
//         actions
//         {
//             area(Processing)
//             {
//             }
//         }
//     }

//     var
//         StartDate: date;
//         EndDate: Date;
//         ApprovedStatus: Boolean;
//         RejectStatus: Boolean;
//         ApproveValue: Text;
//         RejectValue: Text;
//         ItemNo: Code[20];
// }

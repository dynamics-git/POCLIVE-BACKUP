report 50056 "Inspection PO Report"
{
    Caption = 'Inspection PO Report';
    RDLCLayout = './src/RDLC/50056_InspectionPOReport.rdl';
    ApplicationArea = all;
    UsageCategory = ReportsAndAnalysis;

    dataset
    {
        dataitem(PostedInspectDatasheetHeader; "Posted Inspect DatasheetHeader")
        {
            RequestFilterFields = "No.", "Inspection Data Sheet No.", "Approval Status";
            DataItemTableView = where("Vendor No." = filter(<> ''));

            column(No_; "No.")
            { }
            column(PrintedBy; USERID)
            {
            }
            column(PrintedDate; FORMAT(TODAY, 0, 4))
            {
            }
            column(CompAddr1; CompAddr[1])
            {
            }
            column(MIL; MIL) { }
            column(CompAddr2; CompAddr[2])
            {
            }
            column(CompAddr3; CompAddr[3])
            {
            }
            column(CompAddr4; CompAddr[4])
            {
            }
            column(CompAddr5; CompAddr[5])
            {
            }
            column(CompAddr6; CompAddr[6])
            {
            }
            column(CompAddr7; CompAddr[7])
            {
            }
            column(CompAddr8; CompAddr[8])
            {
            }

            column(FORMAT_TODAY_0_4_; FORMAT(TODAY, 0, 4))
            {
            }
            column(ItemNo; "Item No.")
            {
            }
            column(ItemDescription; "Item Description")
            {
            }
            column(VendorName; "Vendor Name")
            {
            }
            column(WBTicketNo; "WB Ticket No")
            {
            }
            // column(CreatedDate; "Created Date")
            // {
            // }
            // column(CreatedDateTime; "Created DateTime")
            // {
            // }
            column(Document_Creation_Date___Time; "Document Creation Date & Time")
            {

            }
            column(VehicleNo; "Vehicle No")
            {
            }
            // column(ContainerNo; "Container No")
            // {
            // }
            column(ContainerNo; "Isotank No.")
            {
            }

            column(PurchaseOrderNo; "Purchase Order No.")
            {
            }
            column(InspectionDataSheetNo; "Inspection Data Sheet No.")
            {
            }
            column(Quantity; Quantity)
            {
            }
            column(Quantity_from_WB; "Quantity from WB")
            {

            }
            dataitem("Posted Inspect Datasheet Line"; "Posted Inspect Datasheet Line")
            {
                DataItemLink = "Document No." = FIELD("No.");
                DataItemTableView = SORTING("Character Code", "Character Group No.") where("Character Code" = filter(<> ''), "Character Type" = filter(Standard));

                column(Line_No_; "Line No.") { }
                column(Posted_Inspect_Datasheet_Line__Character_Code_; "Character Code")
                {
                }
                column(ActualValueNum; "Actual Value (Num)")// ActualValue
                {
                }
                column(ActualValueNumText; "Actual  Value (Text)")
                {
                }
                //For character code order
                column(CharacteristicSeq; CharacteristicSeq)
                { }

                trigger OnAfterGetRecord()
                var
                    CharacteristicRec: Record Characteristic;
                begin
                    if CharacteristicRec.Get("Character Code") then
                        CharacteristicSeq := CharacteristicRec."Sequence No."
                    else
                        CharacteristicSeq := 999999;
                end;
            }
            trigger OnPreDataItem()
            begin
                CompInfo.get;
                CompInfo.CalcFields(Picture);
                FormatAddr.Company(CompAddr, CompInfo);

                CompAddr[9] := 'TEL : ' + CompInfo."Phone No.";
                CompressArray(CompAddr);

                SetRange("Document Creation Date & Time", StartDate, EndDate);
            end;
        }
    }
    requestpage
    {
        SaveValues = true;
        layout
        {
            area(Content)
            {
                group(Filter)
                {
                    field("Start Date"; StartDate)
                    {
                        ApplicationArea = All;
                        Caption = 'Start Date';
                    }
                    field("End Date"; EndDate)
                    {
                        ApplicationArea = All;
                        Caption = 'End Date';
                        trigger OnValidate()
                        begin
                            If EndDate < StartDate
                            then
                                Error('End date can not be lower than start date');
                        end;
                    }
                }
            }
        }
        actions
        {
            area(Processing)
            {
            }
        }
    }
    // trigger OnPostReport()
    // var
    // InspPo : Report "Inspection PO Report";
    // begin
    //     InspPo.Run();
    // end;

    trigger OnPreReport()
    begin
        if StartDate = 0D then
            Error('Satrt Date must have a value');
        if EndDate = 0D then
            Error('End Date must have a value');
    end;

    var
        CompInfo: Record "Company Information";
        FormatAddr: Codeunit "Format Address";
        StartDate: date;
        EndDate: Date;
        CompAddr: array[9] of Text[100];
        ActualValue: Decimal;
        CharacteristicSeq: Integer;
}
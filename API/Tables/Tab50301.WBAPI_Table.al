
table 50304 "WB Integration API Table"
{
    DataClassification = CustomerContent;

    fields
    {
        field(1; "DocumentNo."; Code[20])
        {
            DataClassification = ToBeClassified;

        }
        field(2; "Line No."; Integer)
        {
            DataClassification = ToBeClassified;
        }
        field(3; "Vehicle/Equipment No."; code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(4; "Qty From WB"; Decimal)
        {
            DataClassification = ToBeClassified;
            DecimalPlaces = 0 : 5;
            trigger OnValidate()
            var
                Inspection: Record "Inspection Datasheet Header";
            begin
                if rec."Inspection No." <> '' then begin
                    Inspection.Reset();
                    Inspection.SetRange("No.", rec."Inspection No.");
                    if Inspection.FindFirst() then
                        inspection."Quantity from WB" := rec."Qty From WB";
                    Inspection.Modify();
                end;
            end;
        }
        field(5; "WB Ticket No."; code[20])
        {
            DataClassification = ToBeClassified;
        }

        field(6; "Delivery No."; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(8; "ID"; code[50])
        {
            DataClassification = ToBeClassified;
        }
        field(9; Type; Text[100])
        {
            DataClassification = ToBeClassified;


        }
        field(10; "Bin Code"; Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(12; "Inspection Created"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(13; "Bin Code to"; Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(14; "Inspection No."; code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(15; "Inspection Deleted"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(16; "Tanker No."; Code[100])
        {
            DataClassification = ToBeClassified;
        }
        field(17; "Isotank No."; code[100])
        {
            DataClassification = ToBeClassified;

        }
        field(18; "Mill"; Text[35])
        {
            DataClassification = ToBeClassified;
            Caption = 'Mill';
        }
        field(19; "Closed"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
    }

    keys
    {
        key(Key1; "ID")
        {
            Clustered = true;
        }
        key(Key2; "Line No.", "DocumentNo.", "WB Ticket No.", "Delivery No.", "Vehicle/Equipment No.", "Qty From WB")
        {

        }
    }

    fieldgroups
    {
        // Add changes to field groups here
    }



    trigger OnModify()
    var
        Inspection: Record "Inspection Datasheet Header";
        inspectiondat: Record "Inspection Datasheet Header";
    begin
        // tmy / Adarsh / 08-4-25// flow the value in they patch from API
        if rec."Inspection No." <> '' then begin
            inspectiondat.Reset();
            inspectiondat.SetRange("No.", rec."Inspection No.");
            if inspectiondat.FindFirst() then
                inspectiondat."Isotank No." := rec."Isotank No.";
            inspectiondat."Tanker No." := rec."Tanker No.";
            inspectiondat.Modify();
        end;
        // tmy / Adarsh / 08-4-25// flow the value in they patch from API
    end;

    trigger OnDelete()
    begin

    end;

    trigger OnRename()
    var
        Inspection: Record "Inspection Datasheet Header";
    begin
        // Inspection.Reset();
        // Inspection.SetRange("No.", rec."Inspection No.");
        // if Inspection.FindFirst() then
        //     inspection."Quantity from WB" := rec."Qty From WB";
    end;

    trigger OnInsert()
    var
        inspectdata: Record "Inspection Datasheet Header";
        tonumber: code[20];
        WbTable: Record "WB Integration API Table";
        PurchOrder: Record "Purchase Header";
        TransOrder: Record "Transfer Header";
        TranferTobin: Record "Transfer To Bin Header";

    begin
        tonumber := '';
        ID := SystemId;

        begin

            if "Inspection Created" = false then
                if (rec.Type = '25') AND (rec."WB Ticket No." <> '')
                then begin
                    PurchOrder.Reset();
                    PurchOrder.SetRange("No.", rec."DocumentNo.");
                    if PurchOrder.FindFirst() then begin
                        // rec.Modify();
                        CreateInspectionDataSheets();
                        // rec."Inspection Created" := true;
                    end
                    else
                        Error('Choose the type as 25 if Posting a Purchase Order Document');
                end;

            // rec.Modify()
            if (rec.Type = '50') AND (rec."WB Ticket No." <> '')
            then begin
                TransOrder.Reset();
                TransOrder.SetRange("No.", rec."DocumentNo.");
                if TransOrder.FindFirst() then begin
                    CreateInspectionDataSheets();
                    // rec."Inspection Created" := true;
                end
                else
                    Error('Choose the type as 50 if Posting a Transfer Order Document');

            end;

            // if (rec.Type = '92') AND (rec."WB Ticket No." <> '')
            // then begin
            //     TranferTobin.Reset();
            //     TranferTobin.SetRange("No.", rec."DocumentNo.");
            //     if TranferTobin.FindFirst() then begin
            //         CreateInspectionDataSheets();
            //         rec."Inspection Created" := true;
            //     end
            //     else
            //         Error('Choose the type as 92 if Posting a Transfer To Bin Document');
            // end;

        end;


    end;



    procedure NewInsert()
    var
        PO_REC: Record "Purchase Header";
        TO_REC: Record "Transfer Header";
        PO_Found_Flag: Boolean;
        TO_Found_Flag: Boolean;

        InspDataSheet: Codeunit "Inspection Data Sheets";

        InspDS_Rec: Record "Inspection Datasheet Header";
    begin
        // if rec."Original Quantity" <> 0 then begin
        PO_Found_Flag := false;
        TO_Found_Flag := false;
        IF Rec.Type = '25' then begin
            PO_REC.Reset();
            PO_REC.SetRange("No.", Rec."DocumentNo.");
            if PO_REC.FindFirst() then
                PO_Found_Flag := true
            else
                PO_Found_Flag := false;
        end;
        // if Rec.Type = 'TO' then begin
        //     TO_REC.Reset();
        //     TO_REC.SetRange("No.", Rec."DocumentNo.");
        //     if TO_REC.FindFirst() then
        //         TO_Found_Flag := true
        //     else
        //         TO_Found_Flag := false;
        // end;
        IF PO_Found_Flag = true then begin//AND  TO_Found_Flag = false then begin

            InsetInspecData;
        end;

    end;
    // end;

    Procedure InsetInspecData()
    var
        InspDataSheet: Codeunit "Inspection Data Sheets";

        InspDS_Rec: Record "Inspection Datasheet Header";
    begin
        InspDS_Rec.Reset();
        InspDS_Rec.SetRange("Purchase Order No.", Rec."DocumentNo.");
        // InspDS_Rec.SetRange("WB Ticket No", Rec."WB Ticket No.");
        // InspDS_Rec.SetRange("Vehicle No", Rec."Vehicle/Equipment No.");
        if InspDS_Rec.FindFirst() then
            // InspDS_Rec.Quantity := rec."Qty From WB";
            InspDataSheet.InsertInspectionDataManual(InspDS_Rec);
    end;

    procedure CreateInspectionDataSheets()
    var
        InspectDataSheets: Codeunit "Inspection Data Sheets";
        PurchHeader2: Record "Purchase Header";
        WhseRcptLine: Record "Warehouse Receipt Line";
        QualityControlSetup: Record "Quality Control Setup";
        PurchLine2: record "Purchase Line";
        Transorder2: Record "Transfer Header";
        TransLine2: Record "Transfer Line";
        TransferToBinLine: Record "Transfer To Bin Line";
        TransferToBinHeader: Record "Transfer To Bin Header";
        InspWB: code[20];
        Inspection: Record "Inspection Datasheet Header";
    begin
        PurchLine.Reset();
        PurchLine.SetRange("Document No.", "DocumentNo.");
        PurchLine.SetRange("Line No.", rec."Line No.");
        if PurchLine.FindFirst() then begin
            // PurchLine."Qty. Sending to Quality" := "Original Quantity";
            PurchLine."WB Ticket No." := "WB Ticket No.";
            PurchLine."Document No." := "DocumentNo.";
            PurchLine."Vehicle/Equipment No." := "Vehicle/Equipment No.";
            if PurchLine."Line No." = "Line No." then
                PurchLine."Line No." := "Line No." else
                Error('Cannot insert the Invalid Line no');
            PurchLine.Modify();
        end;
        if PurchLine."Qty. Sending to Quality" > 0 then
            PurchHeader2.Reset();
        PurchHeader2.SetRange("No.", "DocumentNo.");
        if PurchHeader2.FindFirst() then
            PurchHeader2."No." := "DocumentNo.";
        PurchLine2.Reset();
        PurchLine2.SetRange("Document No.", "DocumentNo.");
        PurchLine2.SetRange("Line No.", rec."Line No.");
        if PurchLine2.FindFirst() then
            InspectDataSheets.CreatePurLineInspectDataSheet(PurchHeader2, PurchLine2);
        //* TMY / ADARSH / 14-10-08

        InspectDataSheets.InsNoForPO(InspWB);
        rec."Inspection No." := InspWB;
        if rec."Inspection No." <> '' then begin
            Inspection.Reset();
            Inspection.SetRange("No.", rec."Inspection No.");
            if Inspection.FindFirst() then
                inspection."Quantity from WB" := rec."Qty From WB";
            // tmy / adarsh / 18-3-25 // new fileds required in api and inspection
            Inspection."Tanker No." := Rec."Tanker No.";
            Inspection."Isotank No." := rec."Isotank No.";
            Inspection.Mill := Rec.Mill;
            rec."Inspection Created" := true;
            // tmy / adarsh / 18-3-25 // new fileds required in api and inspection

            Inspection.Modify();
            // rec.Modify();

        end;
        //* TMY / ADARSH / 14-10-08
        TransLine2.Reset();
        TransLine2.SetRange("Document No.", "DocumentNo.");
        TransLine2.SetRange("Line No.", rec."Line No.");
        if TransLine2.FindFirst() then begin
            TransLine2."Document No." := "DocumentNo.";
            TransLine2."WB Ticket No." := "WB Ticket No.";
            TransLine2."Vehicle/Equipment No." := "Vehicle/Equipment No.";
            if TransLine2."Line No." = "Line No." then
                TransLine2."Line No." := "Line No."
            else
                Error('Cannot insert the Invalid Line no');
        end;
        Transorder2.Reset();
        Transorder2.SetRange("No.", "DocumentNo.");
        if Transorder2.FindFirst() then
            InspectDataSheets.CreateTransLineInspectDataSheet(Transorder2, TransLine2);
        //* TMY / ADARSH / 14-10-08
        InspectDataSheets.InsNoForPO(InspWB);
        rec."Inspection No." := InspWB;
        if rec."Inspection No." <> '' then begin
            Inspection.Reset();
            Inspection.SetRange("No.", rec."Inspection No.");
            if Inspection.FindFirst() then
                inspection."Quantity from WB" := rec."Qty From WB";
            // tmy / adarsh / 18-3-25 // new fileds required in api and inspection
            Inspection."Tanker No." := Rec."Tanker No.";
            Inspection."Isotank No." := rec."Isotank No.";
            rec."Inspection Created" := true;
            // tmy / adarsh / 18-3-25 // new fileds required in api and inspection

            Inspection.Modify();
            // rec.Modify();
        end;
        //* TMY / ADARSH / 14-10-08



        TransferToBinLine.Reset();
        TransferToBinLine.SetRange("Document No.", "DocumentNo.");
        TransferToBinLine.SetRange("Line No.", "Line No.");
        if TransferToBinLine.FindFirst() then begin
            TransferToBinLine."WB Ticket No." := "WB Ticket No.";
            TransferToBinLine."Vehicle/Equipment No." := "Vehicle/Equipment No.";

            TransferToBinLine."Document No." := "DocumentNo.";
            if TransferToBinLine."Line No." = "Line No." then
                TransferToBinLine."Line No." := "Line No."
            else
                Error('Cannot insert the Invalid Line no');

        end;
        TransferToBinHeader.Reset();
        TransferToBinHeader.SetRange("No.", "DocumentNo.");
        if TransferToBinHeader.FindFirst() then begin
            InspectDataSheets.CreateTransToBinLineInspectDataSheet(TransferToBinHeader, TransferToBinLine);
            //* TMY / ADARSH / 14-10-08
            InspectDataSheets.InsNoForPO(InspWB);
            rec."Inspection No." := InspWB;
            if rec."Inspection No." <> '' then begin
                Inspection.Reset();
                Inspection.SetRange("No.", rec."Inspection No.");
                if Inspection.FindFirst() then
                    inspection."Quantity from WB" := rec."Qty From WB";
                // tmy / adarsh / 18-3-25 // new fileds required in api and inspection
                Inspection."Tanker No." := Rec."Tanker No.";
                Inspection."Isotank No." := rec."Isotank No.";
                rec."Inspection Created" := true;
                // tmy / adarsh / 18-3-25 // new fileds required in api and inspection
                Inspection.Modify();
                // rec.Modify();

            end;
            //* TMY / ADARSH / 14-10-08
        end;

    end;



    var
        PurchHeader: Record "Purchase Header";
        PurchLine: Record "Purchase Line";



}
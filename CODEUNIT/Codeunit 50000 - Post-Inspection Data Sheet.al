codeunit 50400 "Post-Inspection Data Sheet"
{

    TableNo = "Inspection Datasheet Header";

    trigger OnRun();
    begin
        QualitySetup.GET;
        QualitySetup.TESTFIELD("Posted Inspect. Datasheet Nos.");
        QualitySetup.TESTFIELD("Inspection Receipt Nos.");


        PostInspectData.TRANSFERFIELDS(Rec);
        //MR Field is not same..
        PostInspectData."Customer Name" := Rec."Customer Name";
        PostInspectData."Customer Name 2" := Rec."Customer Name 2";
        PostInspectData."Customer Address" := Rec."Customer Address";
        PostInspectData."Customer Address2" := Rec."Customer Address2";
        PostInspectData."Isotank No." := rec."Isotank No.";
        PostInspectData."Tanker No." := Rec."Tanker No.";
        // TMY / ADARSH / 14-10-24 
        PostInspectData."Document Creation Date & Time" := rec."Created Date";
        PostInspectData."Quantity Loaded" := rec."Quantity Loaded";
        PostInspectData."Quantity from WB" := rec."Quantity from WB";
        PostInspectData.Remark := rec.Remark;
        PostInspectData.MIL := rec.Mill;
        // TMY / ADARSH / 14-10-24 
        PostInspectData."Sales Trip Line no" := rec."Sales Trip Line no"; // tmy / adarsh / 26-6-25
        PostInspectData."Spec ID" := rec."Spec ID"; // tmy / adarsh / 26-6-25
        PostInspectData."Sales Trip No." := Rec."Document No."; // tmy / adarsh / 26-6-25
        PostInspectData."Source Type" := rec."Source Type";
        // PostInspectData."Batch No." := rec."Batch No.";
        PostInspectData.Status := rec.Status;
        PostInspectData."Marking No." := rec."Marking No.";
        PostInspectData."Sales Call-Off ID " := rec."Sales Call-Off ID ";
        PostInspectData."Isotank No." := rec."Isotank No.";
        PostInspectData.Plant := rec.Plant;
        PostInspectData.Section := rec.Section;
        PostInspectData."Inspection Time" := rec."Inspection Time";

        if (Rec."Document Type" = Rec."Document Type"::Shipment) and (Rec."Source Type" = Rec."Source Type"::"Out Bound") then
            PostInspectData."Order No" := Rec."Sales Order No."
        else
            PostInspectData."Order No" := Rec."Order No";
        PostInspectData."Sales Line No" := Rec."Sales Line No";
        PostInspectData."Quality Before Shipment" := Rec."Quality Before Shipment";
        PostInspectData.Location := Rec.Location;
        if not QualitySetup."Posted IDS. No. is IDS No." then
            PostInspectData."No." := NoSeriesMgt.GetNextNo(QualitySetup."Posted Inspect. Datasheet Nos.", TODAY, true);
        InspReportNo := InsertInspectionReportHeader(PostInspectData);
        PostInspectData."Inspection Receipt No." := InspReportNo;
        PostInspectData."QC Type" := Rec."QC Type";
        PostInspectData."Posted Date" := WORKDATE;
        PostInspectData."Posted Time" := TIME;
        PostInspectData."Posted By" := USERID;
        PostInspectData."Inspection Data Sheet No." := Rec."No."; //TMY/Samia//140324
        PostInspectData.INSERT;

        AddBatch.Reset();
        Addbatch.SETRANGE("Document No.", rec."No.");
        if AddBatch.findfirst() then begin
            repeat
                PostedAddBatch.TransferFields(AddBatch);
                PostedAddBatch."Document No." := PostInspectData."No.";
                PostedAddBatch.Insert();
            until AddBatch.Next() = 0;
        end;

        InspectDataLine.SETRANGE("Document No.", "No.");
        InspectDataLine.SETCURRENTKEY("Character Group No.");
        InspectReport.SETRANGE("Document No.", InspReportNo);
        if InspectReport.FIND('+') then
            LineNo := InspectReport."Line No.";
        CharGroupCode := 0;
        if InspectDataLine.FIND('-') then begin
            repeat
                PostInspectDataLine.TRANSFERFIELDS(InspectDataLine);
                PostInspectDataLine."Document No." := PostInspectData."No.";
                // Flow these values in the posted line // Tmy Adarh / 21-08-24
                PostInspectDataLine."Inspection Doc no." := PostInspectData."Inspection Data Sheet No.";
                PostInspectDataLine."Unit of Measure Code" := PostInspectData."Unit of Measure Code";
                // Flow these values in the posted line // Tmy Adarh / 21-08-24

                PostInspectDataLine.INSERT;
                if CharGroupCode <> InspectDataLine."Character Group No." then begin
                    LineNo := LineNo + 1;
                    CharGroupCode := InspectDataLine."Character Group No.";

                    InspectReport.INIT;
                    InspectReport.TRANSFERFIELDS(InspectDataLine);

                    InspectReport."Document No." := InspReportNo;
                    InspectReport."Line No." := LineNo + 10000;
                    InspectReport."Receipt No." := "Receipt No.";
                    InspectReport."Posting Date" := TODAY;
                    InspectReport."Item No." := "Item No.";
                    InspectReport."Vendor No." := "Vendor No.";
                    InspectReport."Purch Line No." := PostInspectData."Purch. Line No";
                    InspectReport."Posted Inspect Doc. No." := PostInspectData."No.";
                    InspectReport.INSERT;
                end;
            until InspectDataLine.NEXT = 0;
        end;
        MESSAGE(Text000);
        Rec.DELETE(true);
    end;

    var
        LineNumb: Integer;
        QualitySetup: Record "Quality Control Setup";
        InspectDataLine: Record "Inspection Datasheet Line";
        AddBatch: Record "Add Batch No Table";
        PostedAddBatch: Record "Posted Add Batch No Table";
        PostInspectData: Record "Posted Inspect DatasheetHeader";
        PostInspectDataLine: Record "Posted Inspect Datasheet Line";
        InspectReportHeader: Record "Inspection Receipt Header";
        InspectReport: Record "Inspection Receipt Line";
        NoSeriesMgt: Codeunit NoSeriesManagement;
        CharGroupCode: Integer;
        LineNo: Integer;
        Text000: Label 'Document Posted successfully.';
        InspReportNo: Code[20];

    procedure InsertInspectionReportHeader(InspectHeader: Record "Posted Inspect DatasheetHeader"): Code[20];
    var
        PurchRcptHeader: Record "Purch. Rcpt. Header";
    begin
        InspectReportHeader.RESET;

        if InspectHeader."Source Type" = InspectHeader."Source Type"::"In Bound" then begin
            if InspectReportHeader."Quality Before Receipt" then
                InspectReportHeader.SETRANGE("Order No.", InspectHeader."Order No")

            //SROQC1.0 >>
            else
                if InspectHeader."Document Type" = InspectHeader."Document Type"::"Return Order" then begin
                    InspectReportHeader.SETRANGE("Posted Sales Return Order  No.", InspectHeader."Posted Sales Return Order  No.");
                    InspectReportHeader.SETRANGE("Sales Return Order Line No", InspectHeader."Sales Return Order Line No");
                    InspectReportHeader.SETRANGE("Rework Reference No.", InspectHeader."Rework Reference No.");
                    //Added for creation of RO IR's w.r.t Lots
                    //InspectReportHeader.SETRANGE("Lot No.",InspectHeader."Lot No.")
                    //SROQC1.0 <<

                end else
                    if InspectHeader."Document Type" = InspectHeader."Document Type"::Receipt then begin//-SROQC1.0
                        InspectReportHeader.SETRANGE("Receipt No.", InspectHeader."Receipt No.");
                        InspectReportHeader.SETRANGE("Purch Line No", InspectHeader."Purch. Line No");
                        InspectReportHeader.SETRANGE("Lot No.", InspectHeader."Lot No.");
                        InspectReportHeader.SETRANGE("Purchase Consignment", InspectHeader."Purchase Consignment No.");
                        InspectReportHeader.SETRANGE("Rework Reference No.", InspectHeader."Rework Reference No.");
                    end;
            //SROQC1.0

        end else begin
            InspectReportHeader.SETRANGE("Prod. Order No.", InspectHeader."Prod. Order No.");
            InspectReportHeader.SETRANGE("Prod. Order Line", InspectHeader."Prod. Order Line");
            InspectReportHeader.SETRANGE("Production Batch No.", InspectHeader."Production Batch No.");
            InspectReportHeader.SETRANGE("Rework Reference No.", InspectHeader."Rework Reference No.");
        end;
        //AS <<
        //Below line is commented to create IRs for all IDSs without checking whether related IR exists or not.
        // As voith doesn't have Scenario of Inspection Groups ---- By Rajasekhar on 16th March 2005
        //IF NOT InspectReportHeader.FIND('-') THEN BEGIN
        //AS >>
        InspectReportHeader.INIT;
        InspectReportHeader."Receipt No." := InspectHeader."Receipt No.";
        InspectReportHeader."No." := NoSeriesMgt.GetNextNo(QualitySetup."Inspection Receipt Nos.", TODAY, true);
        InspectReportHeader."Order No." := InspectHeader."Order No";
        InspectReportHeader."Sales Line No" := InspectHeader."Sales Line No";
        if InspectHeader."In Process" then begin
            InspectReportHeader."Posting Date" := WORKDATE;
            InspectReportHeader."Document Date" := WORKDATE;
        end else begin
            InspectReportHeader."Posting Date" := InspectHeader."Posting Date";
            InspectReportHeader."Document Date" := InspectHeader."Document Date";
        end;
        //MR
        PostInspectData."Customer Name" := InspectHeader."Customer Name";
        PostInspectData."Customer Name 2" := InspectHeader."Customer Name 2";
        PostInspectData."Customer Address" := InspectHeader."Customer Address";
        PostInspectData."Customer Address2" := InspectHeader."Customer Address2";
        // TMY ADARSH // 10-12-24 // restrict inspect report .
        if QualitySetup."Inspection Receipt Post" = true then begin
            InspectReportHeader."Vendor No." := InspectHeader."Vendor No.";
            InspectReportHeader."Vendor Name" := InspectHeader."Vendor Name";
            InspectReportHeader."Vendor Name 2" := InspectHeader."Vendor Name 2";
            InspectReportHeader.Address := InspectHeader.Address;
            InspectReportHeader."Address 2" := InspectHeader."Address 2";
            InspectReportHeader."Contact Person" := '';
            InspectReportHeader."Item No." := InspectHeader."Item No.";
            InspectReportHeader."Item Description" := InspectHeader."Item Description";
            InspectReportHeader."External Document No." := InspectHeader."External Document No.";
            InspectReportHeader."Unit of Measure Code" := InspectHeader."Unit of Measure Code";
            InspectReportHeader."Created Date" := WORKDATE;
            InspectReportHeader.Quantity := InspectHeader.Quantity;
            InspectReportHeader."Spec ID" := InspectHeader."Spec ID";
            // Message('Your Purchase Order No is : %1', InspectHeader."Order No.");
            InspectReportHeader."Purch Line No" := InspectHeader."Purch. Line No";
            InspectReportHeader."Location Code" := InspectHeader.Location;
            //02 <<
            InspectReportHeader."New Location Code" := InspectHeader."New Location";
            if InspectHeader."New Location" = '' then
                //02 >>
                InspectReportHeader."New Location Code" := InspectHeader.Location;
            InspectReportHeader."Base Unit of Measure" := InspectHeader."Base Unit Of Measure";
            InspectReportHeader."Quantity(Base)" := InspectHeader."Quantity (Base)";
            InspectReportHeader."Lot No." := InspectHeader."Lot No.";
            if InspectHeader."Rework Level" <> 0 then
                InspectReportHeader."DC Inbound Ledger Entry." := InspectHeader."DC Inbound Ledger Entry";
            InspectReportHeader."Serial No." := InspectHeader."Serial No.";
            InspectReportHeader."Item Tracking Exists" := InspectHeader."Item Tracking Exists";
            InspectReportHeader."Rework Reference No." := InspectHeader."Rework Reference No.";
            InspectReportHeader."Rework Level" := InspectHeader."Rework Level";
            InspectReportHeader."Item Ledger Entry No." := InspectHeader."Item Ledger Entry No.";
            InspectReportHeader."Prod. Order No." := InspectHeader."Prod. Order No.";
            InspectReportHeader."Prod. Order Line" := InspectHeader."Prod. Order Line";
            InspectReportHeader."Routing No." := InspectHeader."Routing No.";
            InspectReportHeader."Routing Reference No." := InspectHeader."Routing Reference No.";
            InspectReportHeader."Operation No." := InspectHeader."Operation No.";
            InspectReportHeader."Operation Description" := InspectHeader."Operation Description";
            InspectReportHeader."Sub Assembly Code" := InspectHeader."Sub Assembly Code";
            InspectReportHeader."Sub Assembly Description" := InspectHeader."Sub Assembly Description";
            InspectReportHeader."In Process" := InspectHeader."In Process";
            InspectReportHeader."Quality Before Receipt" := InspectHeader."Quality Before Receipt";
            InspectReportHeader."Quality Before Shipment" := InspectHeader."Quality Before Shipment";
            InspectReportHeader."Source Type" := InspectHeader."Source Type";
            InspectReportHeader."Production Batch No." := InspectHeader."Production Batch No.";
            InspectReportHeader."Purchase Consignment" := InspectHeader."Purchase Consignment No.";
            //-Knr
            InspectReportHeader."Indent No." := InspectHeader."Indent No.";
            InspectReportHeader."Indent Line No." := InspectHeader."Indent Line No.";
            //-Knr
            //Start L01
            InspectReportHeader."Production Order No" := InspectHeader."Production Order No";
            //Stop L01
            //NAV2013
            InspectReportHeader."Dimension Set ID" := InspectHeader."Dimension Set ID";
            InspectReportHeader."Shortcut Dimension 1 Code" := InspectHeader."Shortcut Dimension 1 Code";
            InspectReportHeader."Shortcut Dimension 2 Code" := InspectHeader."Shortcut Dimension 2 Code";
            //NAV2013

            //SROQC1.0 >>
            InspectReportHeader."Customer No." := InspectHeader."Customer No.";
            InspectReportHeader."Customer Name" := InspectHeader."Customer Name";
            InspectReportHeader."Customer Name 2" := InspectHeader."Customer Name 2";
            InspectReportHeader."Customer Address" := InspectHeader."Customer Address";
            InspectReportHeader."Customer Address2" := InspectHeader."Customer Address2";
            InspectReportHeader."Sales Return Order Line No" := InspectHeader."Sales Return Order Line No";
            InspectReportHeader."Sales Return Order No." := InspectHeader."Sales Return Order No.";
            InspectReportHeader."Posted Sales Return Order  No." := InspectHeader."Posted Sales Return Order  No.";
            //SROQC1.0 <<

            InspectReportHeader.INSERT;
            //AS <<
            //END;
            //Above line is commented to create IRs for all IDSs without checking whether related IR exists or not.
            // As voith doesn't have Scenario of Inspection Groups ---- By Rajasekhar on 16th March 2005
            //AS >>
        end;
        // TMY ADARSH // 10-12-24 // restrict inspect report .
        exit(InspectReportHeader."No.");
    end;
}


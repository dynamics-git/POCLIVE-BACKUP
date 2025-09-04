codeunit 50402 "Inspection Jnl.-Check Line"
{
    // version QC1.00

    //  Software Technologies
    // -----------------------------------------
    // Project : Quality Control Addon
    // QC1.00.00
    // No. Sign          Dev     Date            Description
    // --------------------------------------------------------------------------
    // 01  QC1.00.00     GB   07-20-09  New CodeUnit.


    trigger OnRun();
    begin
    end;

    var
        Text000: Label 'Total Quantity should be equal to Quantity Received.';
        Text001: Label 'All Inspection Data Sheets for Posted Purchase Receipt No. %1 and Line No. %2 are not posted.';
        Text002: Label 'There is nothing to post.';
        Text003: Label '%1  is not equal to the quantities in the Inspection Acceptance Levels.';
        Item: Record Item;

    procedure RunCheck(var InspectReceipt: Record "Inspection Receipt Header");
    var
        InspectDataSheet: Record "Inspection Datasheet Header";
    begin
        if InspectReceipt."No." = '' then
            ERROR(Text002);
        InspectReceipt.TESTFIELD(Status, InspectReceipt.Status::"False");
        InspectReceipt.TESTFIELD("Posting Date");
        InspectDataSheet.Reset();//MR
        if InspectReceipt."Source Type" = InspectReceipt."Source Type"::"In Bound" then begin
            if InspectDataSheet."Quality Before Receipt" then
                InspectDataSheet.SETRANGE("Sales Order No.", InspectReceipt."Order No.")

            //SROQC1.0 >>
            else
                if InspectReceipt."Sales Return Order No." <> '' then begin
                    InspectDataSheet.SETRANGE("Sales Return Order Line No", InspectReceipt."Sales Return Order Line No");
                    InspectDataSheet.SETRANGE("Sales Return Order No.", InspectReceipt."Sales Return Order No.");
                    InspectDataSheet.SETRANGE("Document Type", InspectReceipt."Document Type")
                    //SROQC1.0 <<

                end else begin
                    InspectDataSheet.SETRANGE("Receipt No.", InspectReceipt."Receipt No.");
                    InspectDataSheet.SETRANGE("Purch. Line No", InspectReceipt."Purch Line No");
                    InspectDataSheet.SETRANGE("Purchase Consignment No.", InspectReceipt."Purchase Consignment");
                    InspectDataSheet.SETRANGE("Lot No.", InspectReceipt."Lot No.");
                end

        end else begin
            InspectDataSheet.SETRANGE("Prod. Order No.", InspectReceipt."Prod. Order No.");
            InspectDataSheet.SETRANGE("Prod. Order Line", InspectReceipt."Prod. Order Line");
            InspectDataSheet.SETRANGE("Production Batch No.", InspectReceipt."Production Batch No.");
        end;
        if InspectDataSheet.FIND('-') then
            ERROR(Text001, InspectReceipt."Receipt No.", InspectReceipt."Purch Line No");
        CheckQualityAcceptanceLevels(InspectReceipt);
        if InspectReceipt.Quantity <> InspectReceipt."Qty. Accepted" + InspectReceipt."Qty. Rejected" +
                                      InspectReceipt."Qty. Rework" + InspectReceipt."Qty. Accepted Under Deviation"
        then
            ERROR(Text000);
        if InspectReceipt."Qty. Accepted Under Deviation" <> 0 then
            InspectReceipt.TESTFIELD(InspectReceipt."Qty. Accepted UD Reason");
    end;

    procedure CheckQualityAcceptanceLevels(InspectRcpt: Record "Inspection Receipt Header");
    var
        InspectAcptLevel: Record "IR Acceptance Levels";
    begin
        InspectAcptLevel.SETRANGE(InspectAcptLevel."Inspection Receipt No.", InspectRcpt."No.");
        InspectAcptLevel.SETCURRENTKEY("Quality Type", Quantity);

        InspectAcptLevel.SETRANGE("Quality Type", InspectAcptLevel."Quality Type"::Accepted);
        InspectAcptLevel.CALCSUMS(Quantity);
        if InspectRcpt."Qty. Accepted" <> InspectAcptLevel.Quantity then
            ERROR(Text003, InspectRcpt.FIELDCAPTION("Qty. Accepted"));

        InspectAcptLevel.SETRANGE("Quality Type", InspectAcptLevel."Quality Type"::"Accepted Under Deviation");
        InspectAcptLevel.CALCSUMS(Quantity);
        if InspectRcpt."Qty. Accepted Under Deviation" <> InspectAcptLevel.Quantity then
            ERROR(Text003, InspectRcpt.FIELDCAPTION("Qty. Accepted Under Deviation"));

        InspectAcptLevel.SETRANGE("Quality Type", InspectAcptLevel."Quality Type"::Rework);
        InspectAcptLevel.CALCSUMS(Quantity);
        if InspectRcpt."Qty. Rework" <> InspectAcptLevel.Quantity then
            ERROR(Text003, InspectRcpt.FIELDCAPTION("Qty. Rework"));

        InspectAcptLevel.SETRANGE("Quality Type", InspectAcptLevel."Quality Type"::Rejected);
        InspectAcptLevel.CALCSUMS(Quantity);
        if InspectRcpt."Qty. Rejected" <> InspectAcptLevel.Quantity then
            ERROR(Text003, InspectRcpt.FIELDCAPTION("Qty. Rejected"));
    end;
}


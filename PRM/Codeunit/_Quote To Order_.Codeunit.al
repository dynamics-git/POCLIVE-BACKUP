codeunit 60001 "Quote To Order"
{
    Permissions = tabledata "Purchase Header" = rimd;

    var // PurchQuoteHdr: Record "Purchase Header";
        PurchQuoteLine: Record "Purchase Line";
        PurchQuoteLine1: Record "Purchase Line";
        PurchQuoteHdr: Record "Purchase Header";
        PurchOrderHdr: Record "Purchase Header";
        PurchOrderLine: Record "Purchase Line";
        PurchOrderLine1: Record "Purchase Line";
        PurchReqLine: Record "Purchase Requisition Line";
        NoSrsMgmnt: Codeunit NoSeriesManagement;
        LastLineNo: Integer;
        PurchSetup: Record "Purchases & Payables Setup";
        ArchiveManagement: Codeunit ArchiveManagement;

    procedure ConvertQuoteToOrder(var RecPQSel: Record "Purchase Line")
    var
        VenNo: Code[20];
    begin
        Clear(VenNo);
        Clear(LastLineNo);
        VenNo := '########';
        PurchSetup.Get();
        PurchQuoteLine.Reset();
        PurchQuoteLine.SetCurrentKey("Buy-from Vendor No.");
        PurchQuoteLine.setRange("PR No.", RecPQSel."PR No.");
        PurchQuoteLine.setRange("Select Quote", True);
        if PurchQuoteLine.FindSet() then begin
            repeat
                if VenNo <> PurchQuoteLine."Buy-from Vendor No." then begin
                    VenNo := PurchQuoteLine."Buy-from Vendor No.";
                    PurchOrderHdr.Init();
                    PurchOrderHdr.Validate("Document Type", PurchQuoteLine."Document Type"::Order);
                    PurchOrderHdr.Validate("No.", NoSrsMgmnt.GetNextNo(PurchSetup."Order Nos.", WorkDate, TRUE));
                    PurchOrderHdr.Validate("Buy-from Vendor No.", PurchQuoteLine."Buy-from Vendor No.");
                    PurchOrderHdr.Insert();
                    PurchOrderHdr.Validate("PR No.", PurchQuoteLine."PR No.");
                    PurchOrderHdr.Validate("Quote No.", PurchQuoteLine."Quote No.");
                    PurchOrderHdr.Validate("Posting Date", WorkDate());
                    PurchOrderHdr.Validate("Order Date", WorkDate());
                    PurchOrderHdr.Modify();
                end;
                PurchOrderLine1.Reset();
                PurchOrderLine1.SetRange("Document Type", PurchOrderHdr."Document Type");
                PurchOrderLine1.SetRange("Document No.", PurchOrderHdr."No.");
                if PurchOrderLine1.FindLast() then
                    LastLineNo := PurchOrderLine1."Line No." + 10000
                else
                    LastLineNo := 10000;
                PurchOrderLine.Init();
                PurchOrderLine.Validate("Document Type", PurchOrderLine."Document Type"::Order);
                PurchOrderLine.Validate("Document No.", PurchOrderHdr."No.");
                PurchOrderLine.Validate("Line No.", LastLineNo);
                PurchOrderLine.Insert();
                PurchOrderLine.Validate("Buy-from Vendor No.", PurchQuoteLine."Buy-from Vendor No.");
                PurchOrderLine.Validate("Order Date", Today());
                PurchOrderLine.Validate(Type, PurchQuoteLine.Type);
                PurchOrderLine.Validate("No.", PurchQuoteLine."No.");
                PurchOrderLine.Validate("Unit of Measure", PurchQuoteLine."Unit of Measure");
                PurchOrderLine.Validate(Quantity, PurchQuoteLine.Quantity);
                // PurchOrderLine.Validate("Unit Cost", PurchQuoteLine."Unit Cost");
                PurchOrderLine.Validate("Direct Unit Cost", PurchQuoteLine."Unit Cost");
                PurchOrderLine.Validate(Amount, PurchQuoteLine.Amount);
                PurchOrderLine.Validate("PR Line No.", PurchQuoteLine."Line No.");
                PurchOrderLine.Validate("PR No.", PurchQuoteLine."PR No.");
                PurchOrderLine.Modify();
                // Add in PO No. to Purchase Requisition Line when converting PQ to PO
                PurchReqLine.Reset();
                PurchReqLine.SetRange("Document No.", PurchQuoteLine."PR No.");
                PurchReqLine.SetRange("Line No.", PurchQuoteLine."PR Line No.");
                if PurchReqLine.FindFirst() then begin
                    PurchReqLine."PO No." := PurchOrderHdr."No.";
                    PurchReqLine.Modify();
                end;
            until PurchQuoteLine.Next() = 0;
        end;
        // Delete Purchase Quote and Put to Purchase Quote Archives
        if PurchQuoteLine.FindSet() then begin
            repeat
                PurchQuoteHdr.Reset();
                PurchQuoteHdr.SetRange("PR No.", PurchQuoteLine."PR No.");
                PurchQuoteHdr.SetRange("Document Type", PurchQuoteLine."Document Type");
                PurchQuoteHdr.SetRange("No.", PurchQuoteLine."Document No.");
                if PurchQuoteHdr.FindSet() then begin
                    ArchiveManagement.AutoArchivePurchDocument(PurchQuoteHdr); // Archive the purchase quote 
                    PurchQuoteHdr.Delete();
                end;
                PurchQuoteLine1.Reset();
                PurchQuoteLine1.SetRange("PR No.", PurchQuoteLine."PR No.");
                PurchQuoteLine1.SetRange("Document Type", PurchQuoteLine."Document Type");
                PurchQuoteLine1.SetRange("Document No.", PurchQuoteLine."Document No.");
                if PurchQuoteLine1.FindSet() then begin
                    PurchQuoteLine1.DeleteAll();
                end;
            until PurchQuoteLine.Next() = 0;
        end;
    end;
}

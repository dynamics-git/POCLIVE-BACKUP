codeunit 60000 "Requisition to Quote"
{
    Permissions = tabledata "Purchase Requisition Line" = rimd;

    // var
    // PurchReqLine: Record "Purchase Requisition Line";
    // PRVendSel: Record "Purch. Req Vendor Selection";
    // PurchQuoteHdr: Record "Purchase Header";
    // PurchQuoteLine: Record "Purchase Line";
    // PurchQuoteLine1: Record "Purchase Line";
    // NoSrsMgmnt: Codeunit NoSeriesManagement;
    // HeaderCreated: Boolean;
    // LastLineNo: Integer;
    // PurchSetup: Record "Purchases & Payables Setup";

    // procedure ConvertRequisitionToQuote(var RecPRVendSel: Record "Purch. Req Vendor Selection")
    // var
    //     VenNo: Code[20];
    // begin
    //     Clear(HeaderCreated);
    //     Clear(LastLineNo);
    //     Clear(VenNo);
    //     VenNo := '########';
    //     PurchSetup.Get();
    //     PRVendSel.Reset();
    //     PRVendSel.SetCurrentKey("Vendor No.");
    //     PRVendSel.SetRange("PR No.", RecPRVendSel."PR No.");
    //     if PRVendSel.FindSet() then begin
    //         repeat
    //             if VenNo <> PRVendSel."Vendor No." then begin
    //                 VenNo := PRVendSel."Vendor No.";
    //                 PurchQuoteHdr.Init();
    //                 PurchQuoteHdr.Validate("Document Type", PurchQuoteHdr."Document Type"::Quote);
    //                 PurchQuoteHdr.Validate("No.", NoSrsMgmnt.GetNextNo(PurchSetup."Quote Nos.", WorkDate, TRUE));
    //                 PurchQuoteHdr.Insert();
    //                 PurchQuoteHdr.Validate("Buy-from Vendor No.", PRVendSel."Vendor No.");
    //                 PurchQuoteHdr.Validate("PR No.", PRVendSel."PR No.");
    //                 PurchQuoteHdr.Validate("Posting Date", WorkDate());
    //                 PurchQuoteHdr.Validate("Order Date", WorkDate());
    //                 PurchQuoteHdr.Modify();
    //             end;
    //             PurchQuoteLine1.Reset();
    //             PurchQuoteLine1.SetRange("Document Type", PurchQuoteHdr."Document Type");
    //             PurchQuoteLine1.SetRange("Document No.", PurchQuoteHdr."No.");
    //             if PurchQuoteLine1.FindLast() then
    //                 LastLineNo := PurchQuoteLine1."Line No." + 10000
    //             else
    //                 LastLineNo := 10000;
    //             PurchQuoteLine.Init();
    //             PurchQuoteLine.Validate("Document Type", PurchQuoteLine."Document Type"::Quote);
    //             PurchQuoteLine.Validate("Document No.", PurchQuoteHdr."No.");
    //             PurchQuoteLine.Validate("Line No.", LastLineNo);
    //             PurchQuoteLine.Insert();
    //             PurchQuoteLine.Validate("Buy-from Vendor No.", PRVendSel."Vendor No.");
    //             PurchQuoteLine.Validate("Order Date", WorkDate());
    //             PurchQuoteLine.Validate(Type, PRVendSel.Type);
    //             PurchQuoteLine.Validate("No.", PRVendSel."No.");
    //             // PurchQuoteLine.Validate("Location Code", PurchReqLine."Location Code");
    //             PurchReqLine.Reset();
    //             PurchReqLine.SetRange("Document No.", PRVendSel."PR No.");
    //             PurchReqLine.SetRange("No.", PRVendSel."No.");
    //             if PurchReqLine.FindFirst() then begin
    //                 PurchQuoteLine.Validate("Unit of Measure", PurchReqLine."Unit of Measure");
    //                 PurchQuoteLine.Validate(Quantity, PurchReqLine.Quantity);
    //                 // PurchQuoteLine.Validate("Unit Cost", PurchReqLine."Unit Cost");
    //                 PurchQuoteLine.Validate("Direct Unit Cost", PurchReqLine."Unit Cost");
    //                 PurchQuoteLine.Validate(Amount, PurchReqLine.Amount);
    //                 PurchQuoteLine.Validate("PR Line No.", PurchReqLine."Line No.");
    //                 PurchQuoteLine.Validate("Spec Info", PurchReqLine."Spec Info");  //TMY/Samia//241123//POC Bug Tracking-v1.0
    //                 //TMY//Ong//310123//To allow Mutiple PO No. to be shown when multiple vendor is selected. 
    //                 if PurchReqLine."PQ No." = '' then begin
    //                     PurchReqLine."PQ No." := PurchQuoteHdr."No.";
    //                     PurchReqLine.Modify();
    //                 end
    //                 else begin
    //                     PurchReqLine."PQ No." += ', ' + PurchQuoteHdr."No.";
    //                     PurchReqLine.Modify();
    //                 end;
    //             end;
    //             PurchQuoteLine.Validate("PR No.", PRVendSel."PR No.");
    //             PurchQuoteLine.Validate("Quote No.", PurchQuoteHdr."No.");
    //             PurchQuoteLine.Modify();
    //         until PRVendSel.Next() = 0;
    //     end;
    // end;


    // var
    //     PurchReqLine: Record "Purchase Requisition Line";
    //     PRVendSel: Record "Purch. Req Vendor Selection";
    //     PurchOrderHdr: Record "Purchase Header";
    //     PurchOrderLine: Record "Purchase Line";
    //     PurchOrderLine1: Record "Purchase Line";
    //     NoSrsMgmnt: Codeunit NoSeriesManagement;
    //     LastLineNo: Integer;
    //     PurchSetup: Record "Purchases & Payables Setup";
    //     PRVendSel2: Record "Purch. Req Vendor Selection";
    //     PRHeader: Record "Purchase Requisition Header";


    // procedure ConvertRequisitionToQuote(var RecPRVendSel: Record "Purch. Req Vendor Selection")
    // var
    //     VenNo: Code[20];
    // begin
    //     Clear(LastLineNo);
    //     Clear(VenNo);
    //     VenNo := '########';
    //     PurchSetup.Get();
    //     PRVendSel.Reset();
    //     PRVendSel.SetCurrentKey("Vendor No.");
    //     PRVendSel.SetRange("PR No.", RecPRVendSel."PR No.");
    //     PRVendSel.SetRange("Same Vendor", true);
    //     if PRVendSel.FindSet() then begin

    //         PurchOrderHdr.Init();
    //         PurchOrderHdr.Validate("Document Type", PurchOrderHdr."Document Type"::Quote);
    //         IF PRHeader.Get(RecPRVendSel."PR No.") then
    //             PurchOrderHdr.Validate("No.", NoSrsMgmnt.GetNextNo(PRHeader."Creation No Series", WorkDate, TRUE))
    //         Else
    //             PurchOrderHdr.Validate("No.", NoSrsMgmnt.GetNextNo(PurchSetup."Quote Nos.", WorkDate, TRUE));
    //         PurchOrderHdr.Validate("Buy-from Vendor No.", PRVendSel."Vendor No.");
    //         PurchOrderHdr.Validate("Buy-from Vendor Name", PRVendSel."Vendor Name");
    //         PurchOrderHdr.Insert();
    //         PurchOrderHdr.Validate("PR No.", PRVendSel."PR No.");
    //         PurchOrderHdr.Validate("Posting Date", WorkDate());
    //         PurchOrderHdr.Validate("Order Date", WorkDate());
    //         PurchOrderHdr.Modify();
    //         repeat
    //             IF PurchOrderHdr."Buy-from Vendor No." = PRVendSel."Vendor No." then begin
    //                 PurchOrderLine1.Reset();
    //                 PurchOrderLine1.SetRange("Document Type", PurchOrderHdr."Document Type");
    //                 PurchOrderLine1.SetRange("Document No.", PurchOrderHdr."No.");
    //                 if PurchOrderLine1.FindLast() then
    //                     LastLineNo := PurchOrderLine1."Line No." + 10000
    //                 else
    //                     LastLineNo := 10000;


    //                 // PRVendSel2.Reset();
    //                 // PRVendSel2.SetRange("PR No.",PRVendSel."PR No.");
    //                 // PRVendSel2.SetRange("Vendor No.",PRVendSel."PR No.");
    //                 // if PRVendSel2.FindFirst() then 

    //                 PurchReqLine.SetRange("Document No.", PRVendSel."PR No.");
    //                 PurchReqLine.SetRange("Line No.", PRVendSel."PR Line No.");
    //                 PurchReqLine.SetRange(Type, PRVendSel.Type);
    //                 PurchReqLine.SetRange("No.", PRVendSel."No.");
    //                 //TMY / AYAN / New requirment checkings already have PO no
    //                 PurchReqLine.SetFilter("PQ No.", '=%1', '');

    //                 if PurchReqLine.FindSet() then begin
    //                     IF ((PurchReqLine.Quantity <> 0) AND (PurchReqLine."PQ No." = '')) OR (PurchReqLine.Type = PurchReqLine.Type::" ") then begin
    //                         PurchOrderLine.Init();
    //                         PurchOrderLine.Validate("Document Type", PurchOrderLine."Document Type"::Quote);
    //                         PurchOrderLine.Validate("Document No.", PurchOrderHdr."No.");
    //                         PurchOrderLine.Validate("Line No.", LastLineNo);
    //                         PurchOrderLine.Insert();
    //                         PurchOrderLine.Validate("Buy-from Vendor No.", PRVendSel."Vendor No.");
    //                         PurchOrderLine.Validate("Order Date", Today());
    //                         PurchOrderLine.Validate(Type, PRVendSel.Type);
    //                         PurchOrderLine.Validate("No.", PRVendSel."No.");

    //                         PurchOrderLine.Validate("Unit of Measure", PurchReqLine."Unit of Measure");
    //                         PurchOrderLine.Validate(Quantity, PurchReqLine.Quantity);
    //                         // PurchOrderLine.Validate("Unit Cost", PurchQuoteLine."Unit Cost");
    //                         PurchOrderLine.Validate("Direct Unit Cost", PurchReqLine."Unit Cost");
    //                         PurchOrderLine.Validate(Amount, PurchReqLine.Amount);
    //                         PurchOrderLine.Validate("PR Line No.", PurchReqLine."Line No.");
    //                         PurchOrderLine.Validate("Requisition Date", PurchReqLine."Requisition Date");
    //                         PurchOrderLine.Validate("Spec Info", PurchReqLine."Spec Info");  //TMY/Samia//241123//POC Bug Tracking-v1.0
    //                         PurchOrderLine.Validate("Description", PurchReqLine."Description");
    //                         PurchOrderLine.Validate("PR No.", PRVendSel."PR No.");
    //                         PurchOrderLine.Modify();
    //                         PurchReqLine."PQ No." := PurchOrderHdr."No.";
    //                         PurchReqLine.Modify();
    //                     end;


    //                 end;
    //             end;


    //         until PRVendSel.Next() = 0;
    //     end;
    // end;

    // procedure ConvertRequisitionToQuote2(var RecPRVendSel: Record "Purch. Req Vendor Selection")
    // var
    //     VenNo: Code[20];
    // begin
    //     Clear(LastLineNo);
    //     Clear(VenNo);
    //     VenNo := '########';
    //     PurchSetup.Get();
    //     PRVendSel.Reset();
    //     PRVendSel.SetCurrentKey("Vendor No.");
    //     PRVendSel.SetRange("PR No.", RecPRVendSel."PR No.");
    //     PRVendSel.SetRange("Same Vendor", false);
    //     if PRVendSel.FindSet() then begin
    //         repeat

    //             PurchOrderHdr.Init();
    //             PurchOrderHdr.Validate("Document Type", PurchOrderHdr."Document Type"::Quote);
    //             IF PRHeader.Get(RecPRVendSel."PR No.") then
    //                 PurchOrderHdr.Validate("No.", NoSrsMgmnt.GetNextNo(PRHeader."Creation No Series", WorkDate, TRUE))
    //             Else
    //                 PurchOrderHdr.Validate("No.", NoSrsMgmnt.GetNextNo(PurchSetup."Quote Nos.", WorkDate, TRUE));
    //             PurchOrderHdr.Validate("Buy-from Vendor No.", PRVendSel."Vendor No.");
    //             PurchOrderHdr.Validate("Buy-from Vendor Name", PRVendSel."Vendor Name");
    //             PurchOrderHdr.Insert();
    //             PurchOrderHdr.Validate("PR No.", PRVendSel."PR No.");
    //             PurchOrderHdr.Validate("Posting Date", WorkDate());
    //             PurchOrderHdr.Validate("Order Date", WorkDate());
    //             PurchOrderHdr.Modify();

    //             IF PurchOrderHdr."Buy-from Vendor No." = PRVendSel."Vendor No." then begin
    //                 PurchOrderLine1.Reset();
    //                 PurchOrderLine1.SetRange("Document Type", PurchOrderHdr."Document Type");
    //                 PurchOrderLine1.SetRange("Document No.", PurchOrderHdr."No.");
    //                 if PurchOrderLine1.FindLast() then
    //                     LastLineNo := PurchOrderLine1."Line No." + 10000
    //                 else
    //                     LastLineNo := 10000;


    //                 // PRVendSel2.Reset();
    //                 // PRVendSel2.SetRange("PR No.",PRVendSel."PR No.");
    //                 // PRVendSel2.SetRange("Vendor No.",PRVendSel."PR No.");
    //                 // if PRVendSel2.FindFirst() then 
    //                 PurchReqLine.SetRange("Document No.", PRVendSel."PR No.");
    //                 PurchReqLine.SetRange("Line No.", PRVendSel."PR Line No.");
    //                 PurchReqLine.SetRange(Type, PRVendSel.Type);
    //                 PurchReqLine.SetRange("No.", PRVendSel."No.");
    //                 //TMY / AYAN / New requirment checkings already have PO no
    //                 PurchReqLine.SetFilter("PQ No.", '=%1', '');
    //                 if PurchReqLine.FindSet() then begin
    //                     if ((PurchReqLine.Quantity <> 0) AND (PurchReqLine."PQ No." = '')) OR (PurchReqLine.Type = PurchReqLine.Type::" ") then begin
    //                         PurchOrderLine.Init();
    //                         PurchOrderLine.Validate("Document Type", PurchOrderLine."Document Type"::Quote);
    //                         PurchOrderLine.Validate("Document No.", PurchOrderHdr."No.");
    //                         PurchOrderLine.Validate("Line No.", LastLineNo);
    //                         PurchOrderLine.Insert();
    //                         PurchOrderLine.Validate("Buy-from Vendor No.", PRVendSel."Vendor No.");
    //                         PurchOrderLine.Validate("Order Date", Today());
    //                         PurchOrderLine.Validate(Type, PRVendSel.Type);
    //                         PurchOrderLine.Validate("No.", PRVendSel."No.");



    //                         PurchOrderLine.Validate("Unit of Measure", PurchReqLine."Unit of Measure");
    //                         PurchOrderLine.Validate(Quantity, PurchReqLine.Quantity);
    //                         // PurchOrderLine.Validate("Unit Cost", PurchQuoteLine."Unit Cost");
    //                         PurchOrderLine.Validate("Direct Unit Cost", PurchReqLine."Unit Cost");
    //                         PurchOrderLine.Validate(Amount, PurchReqLine.Amount);
    //                         PurchOrderLine.Validate("PR Line No.", PurchReqLine."Line No.");
    //                         PurchOrderLine.Validate("Requisition Date", PurchReqLine."Requisition Date");
    //                         PurchOrderLine.Validate("Spec Info", PurchReqLine."Spec Info");  //TMY/Samia//241123//POC Bug Tracking-v1.0
    //                         PurchOrderLine.Validate("Description", PurchReqLine."Description");

    //                         PurchOrderLine.Validate("PR No.", PRVendSel."PR No.");
    //                         PurchOrderLine.Modify();
    //                         PurchReqLine."PQ No." := PurchOrderHdr."No.";
    //                         PurchReqLine.Modify();

    //                     end;

    //                 end;
    //             end;


    //         until PRVendSel.Next() = 0;
    //     end;
    // end;

    procedure CreateQuote(var Rec: Record "Purchase Requisition Header"; var RecLine: Record "Purchase Requisition Line")
    var
        purchHdr: Record "Purchase Header";
        purchLine: Record "Purchase Line";
        purchLine1: Record "Purchase Line";
        PurchReqHdr: Record "Purchase Requisition Header";
        PurchReqLine: Record "Purchase Requisition Line";
        NoSrsMgmnt: Codeunit NoSeriesManagement;
        PurchSetup: Record "Purchases & Payables Setup";
        LastLineNo: Integer;
    begin
        PurchSetup.Get();
        IF RecLine.FindSet() then
            repeat
                IF (RecLine."Pq No." = '') AND (RecLine."Vendor No." <> '') then begin
                    PurchReqLine.SetRange("Document No.", RecLine."Document No.");
                    PurchReqLine.SetRange("Vendor No.", RecLine."Vendor No.");
                    PurchReqLine.SetFilter("PQ No.", '=%1', '');
                    IF PurchReqLine.FindSet() then begin
                        purchHdr.Init();
                        purchHdr.Validate("Document Type", purchHdr."Document Type"::Quote);
                        IF PurchReqHdr.Get(PurchReqLine."Document No.") then
                            purchHdr.Validate("No.", NoSrsMgmnt.GetNextNo(PurchReqHdr."Creation No Series", WorkDate, TRUE))
                        Else
                            purchHdr.Validate("No.", NoSrsMgmnt.GetNextNo(PurchSetup."Quote Nos.", WorkDate, TRUE));
                        purchHdr.Validate("Buy-from Vendor No.", PurchReqLine."Vendor No.");
                        purchHdr.Insert();
                        purchHdr.Validate("PR No.", PurchReqLine."Document No.");
                        purchHdr.Validate("Posting Date", WorkDate());
                        purchHdr.Validate("Order Date", WorkDate());
                        purchHdr.Validate("Document Date", WorkDate());//TMY /Adarsh /09-10-24
                        purchHdr.Modify();

                        repeat
                            purchLine1.Reset();
                            purchLine1.SetRange("Document Type", purchHdr."Document Type");
                            purchLine1.SetRange("Document No.", purchHdr."No.");
                            if purchLine1.FindLast() then
                                LastLineNo := purchLine1."Line No." + 10000
                            else
                                LastLineNo := 10000;

                            IF ((PurchReqLine.Quantity <> 0) AND (PurchReqLine."PQ No." = '')) OR (PurchReqLine.Type = PurchReqLine.Type::" ") then begin
                                purchLine.Init();
                                purchLine.Validate("Document Type", purchHdr."Document Type");
                                purchLine.Validate("Document No.", purchHdr."No.");
                                purchLine.Validate("Line No.", LastLineNo);
                                purchLine.Insert();
                                purchLine.Validate("Buy-from Vendor No.", PurchReqLine."Vendor No.");
                                purchLine.Validate("Order Date", Today());
                                purchLine.Validate(Type, PurchReqLine.Type);
                                purchLine.Validate("No.", PurchReqLine."No.");
                                purchLine.Validate("Unit of Measure", PurchReqLine."Unit of Measure");
                                purchLine.Validate(Quantity, PurchReqLine.Quantity);
                                purchLine.Validate("Direct Unit Cost", PurchReqLine."Unit Cost");
                                purchLine.Validate(Amount, PurchReqLine.Amount);
                                purchLine.Validate("PR Line No.", PurchReqLine."Line No.");
                                purchLine.Validate("Requisition Date", PurchReqLine."Requisition Date");
                                purchLine.Validate("Spec Info", PurchReqLine."Spec Info");  //TMY/Samia//241123//POC Bug Tracking-v1.0
                                purchLine.Validate("Description", PurchReqLine."Description");
                                purchLine.Validate("PR No.", PurchReqLine."Document No.");
                                purchLine.Modify();

                                PurchReqLine."PQ No." := PurchHdr."No.";
                                PurchReqLine.Modify();
                            end;


                        until PurchReqLine.Next() = 0;
                    end;
                end;



            until RecLine.Next() = 0;
        rec.Status := rec.Status::Released;

    end;



}

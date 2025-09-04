codeunit 60008 "Requisition To Order"
{
    Permissions = tabledata "Purchase Requisition Line" = rimd;

    procedure CreateOrder(var Rec: Record "Purchase Requisition Header"; var RecLine: Record "Purchase Requisition Line")
    var
        purchHdr: Record "Purchase Header";
        purchLine: Record "Purchase Line";
        purchLine1: Record "Purchase Line";
        PurchReqHdr: Record "Purchase Requisition Header";
        PurchReqLine: Record "Purchase Requisition Line";
        NoSrsMgmnt: Codeunit NoSeriesManagement;
        PurchSetup: Record "Purchases & Payables Setup";
        LastLineNo: Integer;
        Item: Record Item;
    begin
        PurchSetup.Get();
        IF RecLine.FindSet() then
            repeat
                IF (RecLine."PO No." = '') AND (RecLine."Vendor No." <> '') then begin
                    PurchReqLine.SetRange("Document No.", RecLine."Document No.");
                    PurchReqLine.SetRange("Vendor No.", RecLine."Vendor No.");
                    PurchReqLine.SetFilter("PO No.", '=%1', '');
                    IF PurchReqLine.FindSet() then begin
                        purchHdr.Init();
                        purchHdr.Validate("Document Type", purchHdr."Document Type"::Order);
                        IF PurchReqHdr.Get(PurchReqLine."Document No.") then
                            purchHdr.Validate("No.", NoSrsMgmnt.GetNextNo(Rec."Creation No Series", WorkDate, TRUE))
                        Else
                            purchHdr.Validate("No.", NoSrsMgmnt.GetNextNo(PurchSetup."Order Nos.", WorkDate, TRUE));
                        purchHdr.Validate("Buy-from Vendor No.", PurchReqLine."Vendor No.");
                        purchHdr.Insert();
                        purchHdr.Validate("PR No.", PurchReqLine."Document No.");
                        purchHdr.Validate("Posting Date", WorkDate());
                        purchHdr.Validate("Order Date", WorkDate());
                        purchHdr.Validate("Document Date", WorkDate()); // TMY /ADARSH / 08-10-24
                        purchHdr.Modify();

                        repeat
                            purchLine1.Reset();
                            purchLine1.SetRange("Document Type", purchHdr."Document Type");
                            purchLine1.SetRange("Document No.", purchHdr."No.");
                            if purchLine1.FindLast() then
                                LastLineNo := purchLine1."Line No." + 10000
                            else
                                LastLineNo := 10000;

                            IF ((PurchReqLine.Quantity <> 0) AND (PurchReqLine."PO No." = '')) OR (PurchReqLine.Type = PurchReqLine.Type::" ") then begin
                                purchLine.Init();
                                purchLine.Validate("Document Type", purchHdr."Document Type");
                                purchLine.Validate("Document No.", purchHdr."No.");
                                purchLine.Validate("Line No.", LastLineNo);
                                purchLine.Insert();
                                purchLine.Validate("Buy-from Vendor No.", PurchReqLine."Vendor No.");
                                purchLine.Validate("Order Date", Today());
                                purchLine.Validate(Type, PurchReqLine.Type);
                                purchLine.Validate("No.", PurchReqLine."No.");
                                item.Reset();
                                Item.SetRange("No.", PurchReqLine."No.");
                                if Item.FindFirst() then
                                    purchLine."Detailed Description" := Item."Detailed Description";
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
                                PurchReqLine."PO No." := PurchHdr."No.";
                                PurchReqLine.Modify();
                            end;


                        until PurchReqLine.Next() = 0;
                    end;
                end;
            until RecLine.Next() = 0;
        Rec.Status := Rec.Status::Released;

    end;
}

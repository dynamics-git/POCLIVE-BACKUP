//TMY/Samia//250823
page 50007 "Charges Sub Form_POC-Sales"
{

    Caption = 'Charges Sub Form_POC-Sales';
    PageType = CardPart;
    SourceTable = "Charges Sub_POC-Sales";
    AutoSplitKey = true;

    layout
    {
        area(content)
        {
            repeater(General)
            {
                field("Booking No."; Rec."Booking No.")
                {
                    ToolTip = 'Specifies the value of the Booking No. field.';
                    ApplicationArea = All;
                    trigger OnLookup(var Text: Text): Boolean
                    var
                        SalesTrip: Record "Sales_Trip_Planner_POC-Log_Shp";
                        FreightHdr: Record "Freight Charge Header";
                    begin
                        if FreightHdr.Get(Rec."Document No.") then
                            FreightHdr.TestField("Trip Plan No");
                        SalesTrip.Reset();
                        SalesTrip.SetRange("Document No.", FreightHdr."Trip Plan No");
                        if Page.RunModal(Page::"Sales Trip Planners List", SalesTrip) = Action::LookupOK then begin
                            Rec."Booking No." := SalesTrip."Booking No.";
                            Rec."CallOff ID" := SalesTrip."Call-Off No.";
                        end;
                        //  CurrPage.Update();
                    end;
                }
                field("CallOff ID"; Rec."CallOff ID")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the CallOff ID field.';
                }

                field("Line No."; Rec."Line No.")
                {
                    ToolTip = 'Specifies the value of the Line No. field.';
                    ApplicationArea = All;
                }
                field("Type"; Rec."Type")
                {
                    ToolTip = 'Specifies the value of the Type field.';
                    ApplicationArea = All;
                }
                field("No."; Rec."No.")
                {
                    ToolTip = 'Specifies the value of the No. field.';
                    ApplicationArea = All;
                }
                field("Vendor No."; Rec."Vendor No.")
                {
                    ToolTip = 'Specifies the value of the Vendor No. field.';
                    ApplicationArea = All;
                }
                field(Currency; Rec.Currency)
                {
                    ToolTip = 'Specifies the value of the Currency field.';
                    ApplicationArea = All;
                    Visible = false;
                }
                field(Quantity; Rec.Quantity)
                {
                    ToolTip = 'Specifies the value of the Quantity field.';
                    ApplicationArea = All;
                    trigger OnValidate()
                    begin
                        Rec."Total Amount" := Rec."Unit Price" * REc.Quantity;
                    end;
                }
                field("Unit Price"; Rec."Unit Price")
                {
                    ToolTip = 'Specifies the value of the Unit Price field.';
                    ApplicationArea = All;
                    trigger OnValidate()
                    begin
                        Rec."Total Amount" := Rec."Unit Price" * REc.Quantity;
                    end;
                }
                field("Total Amount "; Rec."Total Amount")
                {
                    ToolTip = 'Specifies the value of the Total Amount field.';
                    ApplicationArea = All;
                }
                field("PO Created "; Rec."PO Created")
                {
                    ToolTip = 'Specifies the value of the PO Created field.';
                    ApplicationArea = All;
                }
                field("PO No."; Rec."PO No.")
                {
                    ToolTip = 'Specifies the value of the PO No. field.';
                    ApplicationArea = All;
                }
            }
        }
    }
    actions
    {
        area(Processing)
        {
            //TMY/Samia//250823
            action("Create Purchase Order")
            {
                Caption = 'Create Purchase Order';
                ApplicationArea = all;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;

                trigger OnAction()
                var
                    ChargesSub: Record "Charges Sub_POC-Sales";
                    VenNo: Code[20];
                    CurrencyCode: Code[20];
                    PurchHeader: Record "Purchase Header";
                    PurchLine: Record "Purchase Line";
                    PurchLine1: Record "Purchase Line";
                    NoSrsMgmnt: Codeunit NoSeriesManagement;
                    PurchSetup: Record "Purchases & Payables Setup";
                    LastLineNo: integer;
                begin
                    Clear(VenNo);
                    Clear(CurrencyCode);
                    Clear(LastLineNo);
                    VenNo := '########';
                    CurrencyCode := '########';
                    ChargesSub.Reset();
                    CurrPage.SetSelectionFilter(ChargesSub);
                    ChargesSub.SetCurrentKey(ChargesSub."Vendor No.", ChargesSub.Currency);
                    ChargesSub.SetRange("PO Created", false);
                    if ChargesSub.FindSet() then begin
                        repeat
                            if (VenNo <> ChargesSub."Vendor No.") or (CurrencyCode <> ChargesSub.Currency) then begin
                                VenNo := ChargesSub."Vendor No.";
                                CurrencyCode := ChargesSub.Currency;
                                PurchHeader.Init();
                                PurchHeader.Validate("Document Type", PurchHeader."Document Type"::Order);
                                PurchSetup.Get();
                                PurchHeader.Validate("No.", NoSrsMgmnt.GetNextNo(PurchSetup."Order Nos.", WorkDate, TRUE));
                                PurchHeader.Insert();
                                PurchHeader.Validate("Buy-from Vendor No.", ChargesSub."Vendor No.");
                                PurchHeader.Validate("Posting Date", WorkDate());
                                PurchHeader.Validate("Order Date", WorkDate());
                                PurchHeader.Validate("Currency Code", ChargesSub.Currency);
                                PurchHeader.Modify();
                            end;
                            PurchLine.Reset();
                            PurchLine.SetRange("Document Type", PurchHeader."Document Type");
                            PurchLine.SetRange("Document No.", PurchHeader."No.");
                            if PurchLine.FindLast() then
                                LastLineNo := PurchLine."Line No." + 10000
                            else
                                LastLineNo := 10000;
                            PurchLine1.Init();
                            PurchLine1.Validate("Document Type", PurchLine1."Document Type"::Order);
                            PurchLine1.Validate("Document No.", PurchHeader."No.");
                            PurchLine1.Validate("Line No.", LastLineNo);
                            PurchLine1.Validate(Type, PurchLine1.Type::"Charge (Item)");
                            PurchLine1.Insert();

                            PurchLine1.Validate("No.", ChargesSub."No.");
                            PurchLine1.Validate("Currency Code", ChargesSub.Currency);
                            PurchLine1.Validate(Quantity, ChargesSub.Quantity);
                            PurchLine1.Validate("Unit Cost", ChargesSub."Unit Price");
                            PurchLine1.Validate(Amount, ChargesSub."Total Amount");
                            PurchLine1.Modify();
                            ChargesSub.Validate("PO Created", true);
                            ChargesSub.Validate("PO No.", PurchLine1."Document No.");
                            ChargesSub.Modify();
                        until ChargesSub.Next() = 0
                    end;
                end;
            }
        }
    }
}

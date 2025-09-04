page 50432 "Inspect. Rcpt. Accept Levels"
{
    // version QC1.00

    //  Software Technologies
    // -----------------------------------------
    // Project : Quality Control Addon
    // QC1.00.00
    // No. Sign          Dev     Date            Description
    // --------------------------------------------------------------------------
    // 01  QC1.00.00     GB   07-20-09  New Page.

    AutoSplitKey = true;
    Caption = 'Inspect. Rcpt. Accept Levels';
    DelayedInsert = true;
    PageType = Worksheet;
    SourceTable = "IR Acceptance Levels";
    ApplicationArea = All;
    UsageCategory = Administration;

    layout
    {
        area(content)
        {
            field(ReceiptQty; ReceiptQty)
            {
                Caption = 'Receipt Quantity';
                Editable = false;
                ApplicationArea = All;
            }
            field(AssignedQty; AssignedQty)
            {
                Caption = 'Assigned Quantity';
                Editable = false;
                ApplicationArea = All;
            }
            repeater(Control1000000000)
            {
                field("Acceptance Code"; "Acceptance Code")
                {
                    ApplicationArea = All;
                }
                field("Reason Code"; "Reason Code")
                {
                    ApplicationArea = All;
                }
                field(Quantity; Quantity)
                {
                    ApplicationArea = All;

                    trigger OnValidate();
                    begin
                        UpdateQtyBalance();
                        QuantityOnAfterValidate;
                    end;
                }
            }
        }
    }

    actions
    {
    }

    trigger OnAfterGetRecord();
    begin
        UpdateQtyBalance;
    end;

    trigger OnOpenPage();
    begin
        SETRANGE("Inspection Receipt No.", "InspectionReceiptNo.");
        SETRANGE("Quality Type", IRQuantityType);

        UpdateQtyBalance();
    end;

    var
        ReceiptQty: Decimal;
        AssignedQty: Decimal;
        "InspectionReceiptNo.": Code[20];
        IRQuantity: Decimal;
        IRQuantityType: Option Accepted,"Accepted Under Deviation",Rework,Rejected;

    procedure UpdateQtyBalance();
    var
        InspectRcpt: Record "Inspection Receipt Header";
        InpectRcptAcptLevels: Record "IR Acceptance Levels";
    begin
        ReceiptQty := IRQuantity;
        InpectRcptAcptLevels.SETRANGE("Inspection Receipt No.", "InspectionReceiptNo.");
        AssignedQty := 0;
        if InpectRcptAcptLevels.FIND('-') then
            repeat
                AssignedQty := AssignedQty + InpectRcptAcptLevels.Quantity;
            until InpectRcptAcptLevels.NEXT = 0;
    end;

    local procedure QuantityOnAfterValidate();
    begin
        CurrPage.UPDATE();
    end;

    procedure GetIRNumber("IRNo.": Code[20]; Qty: Decimal; QtyType: Option Accepted,"Accepted Under Deviation",Rework,Rejected);
    begin
        "InspectionReceiptNo." := "IRNo.";
        IRQuantity := Qty;
        IRQuantityType := QtyType;
    end;
}


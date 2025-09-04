page 50425 "Inspection Item Tracking Lines"
{
    // version QC1.00

    //  Software Technologies
    // -----------------------------------------
    // Project : Quality Control Addon
    // QC1.00.00
    // No. Sign          Dev     Date            Description
    // --------------------------------------------------------------------------
    // 01  QC1.00.00     GB   07-20-09  New Page.

    Caption = 'Inspection Item Tracking Lines';
    PageType = Worksheet;
    SourceTable = "Quality Item Ledger Entry";
    ApplicationArea = All;
    UsageCategory = Administration;

    layout
    {
        area(content)
        {
            repeater(Control1)
            {
                field("Serial No."; "Serial No.")
                {
                    Editable = false;
                    ApplicationArea = All;
                }
                field("Lot No."; "Lot No.")
                {
                    Editable = false;
                    ApplicationArea = All;
                }
                field(Quantity; Quantity)
                {
                    Editable = false;
                    ApplicationArea = All;
                }
                field("Sending to Rework"; "Sending to Rework")
                {
                    ApplicationArea = All;
                }
                field("Warranty Date"; "Warranty Date")
                {
                    Editable = false;
                    ApplicationArea = All;
                }
                field("Accept Under Deviation"; "Accept Under Deviation")
                {
                    ApplicationArea = All;
                }
                field("Inspection Status"; "Inspection Status")
                {
                    Editable = false;
                    ApplicationArea = All;
                }
                field(Accept; Accept)
                {
                    ApplicationArea = All;
                }
                field(Rework; Rework)
                {
                    ApplicationArea = All;
                }
                field(Reject; Reject)
                {
                    ApplicationArea = All;
                }
                field("Expiration Date"; "Expiration Date")
                {
                    Editable = false;
                    ApplicationArea = All;
                }
            }
        }
    }

    actions
    {
    }

    trigger OnOpenPage();
    var
        CaptionText1: Text[100];
        CaptionText2: Text[100];
    begin
        CaptionText1 := "Item No.";
        if CaptionText1 <> '' then begin
            CaptionText2 := CurrPage.CAPTION;
            CurrPage.CAPTION := STRSUBSTNO(Text001, CaptionText1, CaptionText2);
        end;
    end;

    var
        Text001: Label '%1 - %2';
}


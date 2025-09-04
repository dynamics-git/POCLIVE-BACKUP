page 50415 "Inspection Lots"
{
    // version QC1.00

    //  Software Technologies
    // -----------------------------------------
    // Project : Quality Control Addon
    // QC1.00.00
    // No. Sign          Dev     Date            Description
    // --------------------------------------------------------------------------
    // 01  QC1.00.00     GB   07-20-09  New Page.

    Caption = 'Inspection Lots';
    DelayedInsert = true;
    Editable = false;
    PageType = List;
    SourceTable = "Inspection Lot";
    ApplicationArea = All;
    UsageCategory = Administration;

    layout
    {
        area(content)
        {
            repeater(Control1000000000)
            {
                field("Lot No."; "Lot No.")
                {
                    ApplicationArea = All;
                }
                field(Quantity; Quantity)
                {
                    ApplicationArea = All;

                    trigger OnValidate();
                    begin
                        TESTFIELD("Lot No.");
                        PostPurchRcptLine.SETRANGE("Document No.", "Document No.");
                        PostPurchRcptLine.SETRANGE("Line No.", "Purch. Line No.");
                        if PostPurchRcptLine.FIND('-') then
                            Qty := PostPurchRcptLine.Quantity;

                        InspLot.SETRANGE("Document No.", "Document No.");
                        InspLot.SETRANGE("Purch. Line No.", "Purch. Line No.");
                        InspLot.SETFILTER("Lot No.", '<>%1', Rec."Lot No.");
                        InspLot.CALCSUMS(Quantity);
                        if InspLot.Quantity + Rec.Quantity > Qty then
                            ERROR(Text001, InspLot.Quantity + Rec.Quantity, Qty);
                    end;
                }
                field("Spec ID"; "Spec ID")
                {
                    ApplicationArea = All;
                }
                field("Inspect. Data Sheet Created"; "Inspect. Data Sheet Created")
                {
                    Editable = false;
                    ApplicationArea = All;
                }
            }
        }
    }

    actions
    {
        area(processing)
        {
            group(Functions)
            {
                Caption = 'Functions';
                action("Inspection Data Sheets")
                {
                    Caption = 'Inspection Data Sheets';
                    Image = InsuranceLedger;
                    RunObject = Page "Inspection Data Sheet List";
                    RunPageLink = "Receipt No." = FIELD("Document No."),
                                  "Purch. Line No" = FIELD("Purch. Line No."),
                                  "Lot No." = FIELD("Lot No.");
                    ApplicationArea = All;
                }
                action("Posted Inspection Data Sheets")
                {
                    Caption = 'Posted Inspection Data Sheets';
                    Image = PostApplication;
                    RunObject = Page "Posted Inspect Data Sheet List";
                    RunPageLink = "Receipt No." = FIELD("Document No."),
                                  "Purch. Line No" = FIELD("Purch. Line No."),
                                  "Lot No." = FIELD("Lot No.");
                    ApplicationArea = All;
                }
                action("Inspection Receipt")
                {
                    Caption = 'Inspection Receipt';
                    Image = Import;
                    RunObject = Page "Inspection Receipt List";
                    RunPageLink = "Receipt No." = FIELD("Document No."),
                                  "Purch Line No" = FIELD("Purch. Line No."),
                                  "Lot No." = FIELD("Lot No.");
                    ApplicationArea = All;
                }
                action("Posted Inspection Receipt")
                {
                    Caption = 'Posted Inspection Receipt';
                    Image = PostDocument;
                    RunObject = Page "Posted Inspection Receipt";
                    RunPageLink = "Receipt No." = FIELD("Document No."),
                                  "Purch Line No" = FIELD("Purch. Line No."),
                                  "Lot No." = FIELD("Lot No."),
                                  Status = FILTER(<> false);
                    ApplicationArea = All;
                }
            }
        }
    }

    var
        PostPurchRcptLine: Record "Purch. Rcpt. Line";
        InspLot: Record "Inspection Lot";
        Text001: Label 'Total Lots Quantity %1  should not more than Receipt Quantity %2.';
        InspLotMgt: Codeunit "Inspection Data Sheets";
        Qty: Decimal;
        Text002: Label 'Inspection Data Sheets created sucessfully.';
        InspectDataSheets: Codeunit "Inspection Data Sheets";
}


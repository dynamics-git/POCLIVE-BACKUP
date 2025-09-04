page 50406 "Quality Control Setup"
{
    // version QC1.00

    Caption = 'Quality Control Setup';
    DeleteAllowed = false;
    InsertAllowed = false;
    PageType = Card;
    SourceTable = "Quality Control Setup";
    ApplicationArea = All;
    UsageCategory = Administration;

    layout
    {
        area(content)
        {
            group(General)
            {
                Caption = 'General';
                field("Sampling Rounding"; "Sampling Rounding")
                {
                    ApplicationArea = All;
                }
                field("Quality Before Receipt"; "Quality Before Receipt")
                {
                    ApplicationArea = All;
                }
                field("Quality Before Shipment"; Rec."Quality Before Shipment")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Quality Before Receipt field.';
                }
                field("Rejection Location"; "Rejection Location")
                {
                    ApplicationArea = All;
                }
                field("Posted IDS. No. is IDS No."; "Posted IDS. No. is IDS No.")
                {
                    ApplicationArea = All;
                }
                field("Inspection Receipt Post"; "Inspection Receipt Post")
                {
                    ApplicationArea = all;
                }
            }
            group(Numbering)
            {
                Caption = 'Numbering';
                field("Specification Nos."; "Specification Nos.")
                {
                    ApplicationArea = All;
                }
                field("Sub Assembly Nos."; "Sub Assembly Nos.")
                {
                    ApplicationArea = All;
                }
                field("Inspection Datasheet Nos."; "Inspection Datasheet Nos.")
                {
                    ApplicationArea = All;
                }
                field("Posted Inspect. Datasheet Nos."; "Posted Inspect. Datasheet Nos.")
                {
                    ApplicationArea = All;
                }
                field("Inspection Receipt Nos."; "Inspection Receipt Nos.")
                {
                    ApplicationArea = All;
                }
                field("Production Batch No."; "Production Batch No.")
                {
                    ApplicationArea = All;
                }
                field("Purchase Consignment No."; "Purchase Consignment No.")
                {
                    ApplicationArea = All;
                }
                field("Assay Nos."; "Assay Nos.")
                {
                    ApplicationArea = All;
                }
            }
            group("Vendor Rating")
            {
                Caption = 'Vendor Rating';
                Visible = false;
                field("Rating Per Accepted Qty."; "Rating Per Accepted Qty.")
                {
                    ApplicationArea = All;
                }
                field("Rating Per Accepted UD Qty."; "Rating Per Accepted UD Qty.")
                {
                    ApplicationArea = All;
                }
                field("Rating Per Rework Qty."; "Rating Per Rework Qty.")
                {
                    ApplicationArea = All;
                }
                field("Rating Per Rejected Qty."; "Rating Per Rejected Qty.")
                {
                    ApplicationArea = All;
                }
            }
        }
    }

    actions
    {
    }

    trigger OnOpenPage();
    begin
        RESET;
        if not GET then begin
            INIT;
            INSERT;
        end;
    end;
}


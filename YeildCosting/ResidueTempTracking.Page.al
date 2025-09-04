page 61001 "Residue Temp Tracking"
{
    ApplicationArea = All;
    Caption = 'Residue Temp Tracking';
    PageType = List;
    SourceTable = "Residue Temp Tracking";
    UsageCategory = History;

    layout
    {
        area(content)
        {
            repeater(General)
            {
                field("Prod. Order No."; Rec."Prod. Order No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Prod. Order No. field.', Comment = '%';
                }
                field("Entry No."; Rec."Entry No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Entry No. field.';
                }
                field("Item No."; Rec."Item No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Item No. field.';
                }
                field("Location Code"; Rec."Location Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Location Code field.';
                }
                field("Quantity (Base)"; Rec."Quantity (Base)")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Quantity (Base) field.';
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Description field.';
                }
                field("Creation Date"; Rec."Creation Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Creation Date field.';
                }
                field("Source Type"; Rec."Source Type")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Source Type field.';
                }
                field("Source Subtype"; Rec."Source Subtype")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Source Subtype field.';
                }
                field("Source ID"; Rec."Source ID")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Source ID field.';
                }
                field("Source Batch Name"; Rec."Source Batch Name")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Source Batch Name field.';
                }
                field("Source Prod. Order Line"; Rec."Source Prod. Order Line")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Source Prod. Order Line field.';
                }
                field("Source Ref. No."; Rec."Source Ref. No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Source Ref. No. field.';
                }
                field("Item Ledger Entry No."; Rec."Item Ledger Entry No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Item Ledger Entry No. field.';
                }
                field("Transfer Item Entry No."; Rec."Transfer Item Entry No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Transfer Item Entry No. field.';
                }
                field("Serial No."; Rec."Serial No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Serial No. field.';
                }
                field(Positive; Rec.Positive)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Positive field.';
                }
                field("Qty. per Unit of Measure"; Rec."Qty. per Unit of Measure")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Qty. per Unit of Measure field.';
                }
                field("Qty. Rounding Precision (Base)"; Rec."Qty. Rounding Precision (Base)")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Qty. Rounding Precision (Base) field.';
                }
                field("Appl.-to Item Entry"; Rec."Appl.-to Item Entry")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Appl.-to Item Entry field.';
                }
                field("Warranty Date"; Rec."Warranty Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Warranty Date field.';
                }
                field("Expiration Date"; Rec."Expiration Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Expiration Date field.';
                }
                field("Qty. to Handle (Base)"; Rec."Qty. to Handle (Base)")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Qty. to Handle (Base) field.';
                }
                field("Qty. to Invoice (Base)"; Rec."Qty. to Invoice (Base)")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Qty. to Invoice (Base) field.';
                }
                field("Quantity Handled (Base)"; Rec."Quantity Handled (Base)")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Quantity Handled (Base) field.';
                }
                field("Quantity Invoiced (Base)"; Rec."Quantity Invoiced (Base)")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Quantity Invoiced (Base) field.';
                }
                field("Qty. to Handle"; Rec."Qty. to Handle")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Qty. to Handle field.';
                }
                field("Qty. to Invoice"; Rec."Qty. to Invoice")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Qty. to Invoice field.';
                }
                field("Buffer Status"; Rec."Buffer Status")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Buffer Status field.';
                }
                field("Buffer Status2"; Rec."Buffer Status2")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Buffer Status2 field.';
                }
                field("Buffer Value1"; Rec."Buffer Value1")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Buffer Value1 field.';
                }
                field("Buffer Value2"; Rec."Buffer Value2")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Buffer Value2 field.';
                }
                field("Buffer Value3"; Rec."Buffer Value3")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Buffer Value3 field.';
                }
                field("Buffer Value4"; Rec."Buffer Value4")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Buffer Value4 field.';
                }
                field("Buffer Value5"; Rec."Buffer Value5")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Buffer Value5 field.';
                }
                field("New Serial No."; Rec."New Serial No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the New Serial No. field.';
                }
                field("New Lot No."; Rec."New Lot No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the New Lot No. field.';
                }
                field("Prohibit Cancellation"; Rec."Prohibit Cancellation")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Prohibit Cancellation field.';
                }
                field("Lot No."; Rec."Lot No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Lot No. field.';
                }
                field("Variant Code"; Rec."Variant Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Variant Code field.';
                }
                field("Bin Code"; Rec."Bin Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Bin Code field.';
                }
                field("Appl.-from Item Entry"; Rec."Appl.-from Item Entry")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Appl.-from Item Entry field.';
                }
                field(Correction; Rec.Correction)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Correction field.';
                }
                field("New Expiration Date"; Rec."New Expiration Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the New Expiration Date field.';
                }
                field("Package No."; Rec."Package No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Package No. field.';
                }
                field("New Package No."; Rec."New Package No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the New Package No. field.';
                }
                field("Quantity actual Handled (Base)"; Rec."Quantity actual Handled (Base)")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Quantity actual Handled (Base) field.';
                }
                field(Verified; Rec.Verified)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Verified field.';
                }
                field(Barcode; Rec.Barcode)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Barcode field.';
                }
                field("Whse Rcpt No."; Rec."Whse Rcpt No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Whse Rcpt No. field.';
                }
                field("TO No."; Rec."TO No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the TO No. field.';
                }
                field("mCreated By"; Rec."mCreated By")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the mCreated By field.';
                }
                field("mModified By"; Rec."mModified By")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the mModified By field.';
                }

                //Scanning Lable //5.4
                field("Production Order No."; Rec."Production Order No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Production Order No. field.';
                }


            }
        }

    }
    actions
    {

    }
}

pageextension 50404 "Posted Purchase Rcpt. Subform" extends "Posted Purchase Rcpt. Subform"
{
    layout
    {
        addafter("Location Code")
        {
            field("Spec ID"; "Spec ID") { ApplicationArea = all; }
            field("Quantity Accepted"; "Quantity Accepted") { ApplicationArea = all; }
            field("Quantity Rework"; "Quantity Rework") { ApplicationArea = all; }
            field("QC Enabled"; "QC Enabled") { ApplicationArea = all; }
            field("Quantity Rejected"; "Quantity Rejected") { ApplicationArea = all; }
            field("Quality Before Receipt"; "Quality Before Receipt") { ApplicationArea = all; }
            field("Spec Version"; "Spec Version") { ApplicationArea = all; }
        }
        addafter(Description)
        {
            field("Reversal Date"; Rec."Reversal Date")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the value of the Reversal Date field.', Comment = '%';
            }
            field(Comment; Rec.Comment)
            {
                ApplicationArea = all;
            }
            field("Reference 1"; Rec."Reference 1")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the value of the CUS/SUPP field.', Comment = '%';
            }
            field("Reference 2"; Rec."Reference 2")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the value of the SKU/ITEM field.', Comment = '%';
            }
            field("Reference 3"; Rec."Reference 3")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the value of the EVC field.', Comment = '%';
            }
            field("Order Type"; "Order Type")
            {
                ApplicationArea = all;
            }
        }
    }

}
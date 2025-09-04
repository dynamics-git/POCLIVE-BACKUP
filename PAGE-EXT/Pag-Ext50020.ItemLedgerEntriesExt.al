pageextension 50020 "Item Ledger Entries Ext" extends "Item Ledger Entries"
{
    layout
    {
        addbefore("Item No.")
        {
            field("Reversal Date"; Rec."Reversal Date")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the value of the Reversal Date field.', Comment = '%';
            }

            field(comment; Rec.comment)
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the value of the comment field.', Comment = '%';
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
            field("PR No."; rec."PR No.")
            {
                ApplicationArea = all;
            }
            field("Ordered Quantity"; "Ordered Quantity")
            {
                ApplicationArea = all;
            }
            field("Recieved Quantity"; "Recieved Quantity")
            {
                ApplicationArea = all;
            }
            field("Original Quantity"; "Original Quantity")
            {
                ApplicationArea = all;
            }
            field("PO Line Amount"; "PO Line Amount")
            {
                ApplicationArea = all;
            }
            field("PO Order Type"; "PO Order Type")
            {
                ApplicationArea = all;
            }
            field("PR Direct Unit Cost"; "PR Direct Unit Cost")
            {
                ApplicationArea = all;
            }
            field("Business Area"; "Business Area")
            {
                ApplicationArea = all;
            }
            field("Item Category"; "Item Category")
            {
                ApplicationArea = all;
            }
            field("Packed Item"; "Packed Item")
            {
                ApplicationArea = all;
            }

        }
        // modify()
    }
}

pageextension 50019 "Gen. Ledger Entries" extends "General Ledger Entries"
{
    layout
    {
        // TMY /ADARSH / 19-2-25 / Field Required by client 

        modify("Source Currency Amount")
        {
            Visible = true;
        }
        // TMY /ADARSH / 19-2-25 / Field Required by client 


        addbefore(Amount)
        {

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
            field(SystemCreatedAt; rec.SystemCreatedAt)
            {
                ApplicationArea = all;
            }
        }
        //TMMY / AYAN / 301024 / BUG379 -  General Journal Add Field Item No Source No
        addafter("Document No.")
        {

            field("Item No."; Rec."Item No.")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the value of the Item No. field.', Comment = '%';
            }

        }

    }
}

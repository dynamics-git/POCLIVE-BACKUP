pageextension 50704 "Posted Purchase Invoice Ext" extends "Posted Purchase Invoice"
{
    layout
    {
        addafter("Vendor Invoice No.")
        {
            field("Customer No."; Rec."Customer No.")
            {
                ApplicationArea = all;
                Editable = false;
            }
        }
    }
}

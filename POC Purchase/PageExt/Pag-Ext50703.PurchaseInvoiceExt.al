pageextension 50703 "Purchase Invoice Ext" extends "Purchase Invoice"
{
    layout
    {
        addafter("Vendor Invoice No.")
        {
            field("Customer No."; Rec."Customer No.")
            {
                ApplicationArea = all;
                TableRelation = Customer;
            }
        }
    }
}

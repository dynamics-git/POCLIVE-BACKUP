pageextension 50003 "Customer Posting Groups Ext" extends "Customer Posting Groups"
{
    layout
    {
        addafter("Credit Rounding Account")
        {
            field("Customer Group Code"; "Customer Group Code")
            { ApplicationArea = all; }
            field("Customer group Description"; "Customer group Description")
            { ApplicationArea = all; }
        }
    }
}

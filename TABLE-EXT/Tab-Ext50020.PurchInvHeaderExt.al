tableextension 50020 "Purch. Inv. Header Ext" extends "Purch. Inv. Header"
{
    fields
    {
        field(50712; "Customer No."; Code[20])
        {
            Caption = 'Customer No.';
            DataClassification = CustomerContent;
        }
    }
}

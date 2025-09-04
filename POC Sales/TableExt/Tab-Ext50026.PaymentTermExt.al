tableextension 50026 "Payment Term Ext" extends "Payment Terms"
{
    fields
    {
        field(50000; "LC Received"; Boolean)
        {
            Caption = 'LC Received';
            DataClassification = ToBeClassified;
        }
    }
}

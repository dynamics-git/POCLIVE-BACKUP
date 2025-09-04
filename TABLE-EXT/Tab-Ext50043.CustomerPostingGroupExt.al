tableextension 50043 "Customer Posting Group Ext" extends "Customer Posting Group"
{
    fields
    {
        field(50000; "Customer Group Code"; Code[10])
        {
            Caption = 'Customer Group Code';
            DataClassification = ToBeClassified;
        }
        field(50001; "Customer group Description"; Text[30])
        {
            Caption = 'Customer group Description';
            DataClassification = ToBeClassified;
        }
    }
}

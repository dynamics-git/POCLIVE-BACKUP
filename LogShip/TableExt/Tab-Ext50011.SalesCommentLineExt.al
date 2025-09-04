tableextension 50011 "Sales Comment Line Ext" extends "Sales Comment Line"
{
    fields
    {
        field(50000; "User ID"; Code[50])
        {
            Caption = 'User ID';
            DataClassification = ToBeClassified;
        }
    }
}

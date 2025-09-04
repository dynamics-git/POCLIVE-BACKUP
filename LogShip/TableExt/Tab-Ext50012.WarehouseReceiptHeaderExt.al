tableextension 50012 "Warehouse Receipt Header Ext" extends "Warehouse Receipt Header"
{
    fields
    {
        //PMS 40
        //TMY/Samia//030123
        field(50000; References; Text[100])
        {
            Caption = 'References';
            DataClassification = ToBeClassified;
        }
        field(50709; "PR No."; Code[20])
        {
            Caption = 'PR No.';
            DataClassification = CustomerContent;
        }
        //
    }
}

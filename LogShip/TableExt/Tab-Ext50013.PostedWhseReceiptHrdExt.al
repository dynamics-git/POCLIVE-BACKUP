tableextension 50013 "Posted Whse. Receipt Hrd Ext" extends "Posted Whse. Receipt Header"
{
    fields
    {
        //PMS 40
        //TMY/Samia//030123
        field(50000; "References"; Text[100])
        {
            Caption = 'References';
            DataClassification = ToBeClassified;
        }
        //
    }
}

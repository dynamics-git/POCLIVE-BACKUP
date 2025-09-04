tableextension 50201 "Jobs Setup Ext" extends "Jobs Setup"
{
    fields
    {
        field(50200; "Job Plan Nos."; Code[20])
        {
            Caption = 'Job Plan Nos.';
            DataClassification = ToBeClassified;
            TableRelation = "No. Series";
        }
    }
}

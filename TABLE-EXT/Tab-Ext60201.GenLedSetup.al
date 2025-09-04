tableextension 60201 "Gen Led Setup" extends "General Ledger Setup"
{
    fields
    {
        field(60200; "Residue Template Name"; Code[20])
        {
            Caption = 'Residue Template Name';
            DataClassification = ToBeClassified;
            TableRelation = "Gen. Journal Template";
        }
        field(60201; "Residue Batch Name"; Code[20])
        {
            Caption = 'Residue Batch Name';
            DataClassification = ToBeClassified;
            TableRelation = "Gen. Journal Batch".Name where("Journal Template Name" = field("Residue Template Name"));
        }
    }
}

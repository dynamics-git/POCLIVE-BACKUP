tableextension 50024 "gen. Ledger Entry" extends "G/L Entry"
{
    fields
    {
        field(60008; "Reference 1"; Text[300])
        {
            Caption = 'CUS/SUPP';
            DataClassification = ToBeClassified;
            Editable = false;

        }
        field(60009; "Reference 2"; Text[300])
        {
            Caption = 'SKU/ITEM';
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(60010; "Reference 3"; Text[300])
        {
            Caption = 'EVC';
            DataClassification = ToBeClassified;
            Editable = false;
        }
        //Tecsa VK
        field(60012; "Residue Value Entry No"; Integer)
        {
            Editable = true;
        }
        //Tecsa VK

        //TMMY / AYAN / 301024 / BUG379 -  General Journal Add Field Item No Source No
        field(60200; "Item No."; Code[20])
        {
            DataClassification = ToBeClassified;
        }

        //TMY / AYAN / 200225 / adding boolean fields for report
        field(60118; "GMP+"; Boolean)
        {
            Caption = 'GMP +';
            DataClassification = ToBeClassified;
        }
    }
}

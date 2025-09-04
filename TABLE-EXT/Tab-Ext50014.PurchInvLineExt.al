tableextension 50014 "Purch. Inv. Line Ext" extends "Purch. Inv. Line"
{
    fields
    {
        //TMY/Samia//110124 //Need to keep the ID same in archive and purchase line
        field(60007; Comment; Text[300])
        {
            Caption = 'Comment';
            DataClassification = ToBeClassified;
            Editable = false;
        }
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

        //TMY / AYAN / 250225 / adding new fields oil type
        field(60120; "Oil Type"; Option)
        {
            DataClassification = ToBeClassified;
            Caption = 'Oil Type';
            OptionMembers = CPO,CPKO,"CPO BASE","CPKO BASE","MIX CPO/CPKO";
        }
        field(60021; "RSPO MB"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(60022; "RSPO SG"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(60023; "RSPO"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
    }
}

tableextension 50031 "Cr memo Header Ext" extends "Sales Cr.Memo Header"
{
    fields
    {
        // Add changes to table fields here
        field(50010; "Type"; Option)
        {
            // Caption = 'Type';
            //TMY/Samia//260923
            Caption = 'Type (Export/Local)';
            OptionMembers = " ","Export","Local";
            Editable = true;
        }
        //TMY ADARSH 2-7-24
        field(50072; "LC No."; Text[20])
        {
            Caption = 'LC No.';
        }
        //TMY ADARSH 2-7-24

        //TMY ADARSH 22-1-25
        field(50094; "LC Details"; text[2048])
        {
            DataClassification = ToBeClassified;
        }
        field(50095; "LC Details 2"; text[2048])
        {
            DataClassification = ToBeClassified;
        }
        //TMY ADARSH 22-1-25 //50031
        field(50118; "Sample Boolean"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
    }

    keys
    {
        // Add changes to keys here
    }

    fieldgroups
    {
        // Add changes to field groups here
    }

    var
        myInt: Integer;
}
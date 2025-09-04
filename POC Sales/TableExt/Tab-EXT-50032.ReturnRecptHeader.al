tableextension 50032 "Return receipt Header EXT" extends "Return Receipt Header"
{
    fields
    {
        // Add changes to table fields here
        //TMY ADARSH 2-7-24
        field(50072; "LC No."; Text[20])
        {
            Caption = 'LC No.';
        }
         //TMY ADARSH 22-1-25

        field(50094; "LC Details"; text[2048])
        {
            DataClassification = ToBeClassified;
        }
        field(50095; "LC Details 2"; text[2048])
        {
            DataClassification = ToBeClassified;
        }
        field(50118; "Sample Boolean"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        //TMY ADARSH 22-1-25
        //TMY ADARSH 2-7-24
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
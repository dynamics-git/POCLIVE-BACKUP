tableextension 50028 "Value Entry Ext" extends "Value Entry"
{
    fields
    {
        // Add changes to table fields here
        field(50100; "Residue Adj Entry Created"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(50101; "Residue Gen. Jnl Created"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(50102; "Residue Gen. Jnl Posted"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(50103; "Output Type"; Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(50104; "Residue Output Jnl Created"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(50105; "Residue Output Jnl Posted"; Boolean)
        {
            DataClassification = ToBeClassified;
        }

        //adding total hours
        field(50000; "Total Hours"; Decimal)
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
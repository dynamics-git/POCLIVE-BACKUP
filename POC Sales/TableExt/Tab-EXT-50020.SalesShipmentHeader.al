tableextension 50143 "Sales Shp Header Ext" extends "Sales Shipment Header"
{
    fields
    {
        // Add changes to table fields here
        //TMY ADARSH 2-7-24
        field(50072; "LC No."; Text[20])
        {
            Caption = 'LC No.';
        }

        //TMY ADARSH 2-7-24

        //TMY / AYAN / 200225 / adding boolean fields for report
        field(60118; "GMP+"; Boolean)
        {
            Caption = 'GMP +';
            DataClassification = ToBeClassified;
        }
        //TMY ADARSH 22-1-25 used for report
        field(50094; "LC Details"; text[2048])
        {
            DataClassification = ToBeClassified;
        }
        field(50095; "LC Details 2"; text[2048])
        {
            DataClassification = ToBeClassified;
        }
        //TMY ADARSH 22-1-25 used for report
        field(50096; "Requested Delivery Date Custom"; date)
        {
            DataClassification = ToBeClassified;
            Caption = 'Requested Delivery Date';
        }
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
        // SalesLine: Record "Sales Shipment Line";
        myInt: Integer;
}
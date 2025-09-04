tableextension 50156 "Transfer Line Ext" extends "Transfer Line"
{
    fields
    {
        // Add changes to table fields here
        field(50713; "Delivery No."; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(50714; "WB Ticket No."; code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(50715; "Vehicle/Equipment No."; Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(50716; "Qty from WB"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(50717; "Spec ID"; Code[20]) { DataClassification = CustomerContent; Description = 'QC1.00'; TableRelation = "Specification Header"; }
        field(50018; "Trans Type"; Option)
        {
            DataClassification = ToBeClassified;
            OptionMembers = "50-LOCATION TRANSFER";
        }
        field(50019; "PACKED ITEM"; Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(50020; "Base unit of Measure"; code[10])
        {
            DataClassification = ToBeClassified;
            Editable = false;

        }
        field(50722; "Product Net Weight"; Decimal)
        {
            DataClassification = ToBeClassified;
            DecimalPlaces = 0 : 5;
        }
        field(50723; "Product Gross Weight"; Decimal)
        {
            DataClassification = ToBeClassified;
            DecimalPlaces = 0 : 5;
        }
        field(50724; "Flexibag Tare Weight"; Decimal)
        {
            DataClassification = ToBeClassified;
            DecimalPlaces = 0 : 5;
        }
        field(50725; "POC UOM"; code[10])
        {
            DataClassification = ToBeClassified;
        }
        //TMY / ADARSH/ 23-1-25
        field(50726; "Closed"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        //tmy / ADARSH / 24-1-25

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
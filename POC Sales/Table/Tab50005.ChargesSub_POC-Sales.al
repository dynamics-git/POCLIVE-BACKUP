//TMY/Samia//250823
table 50006 "Charges Sub_POC-Sales"
{
    Caption = 'Charges Sub_POC-Sales';
    DataClassification = ToBeClassified;

    fields
    {
        field(1; "Booking No."; Code[20])
        {
            Caption = 'Booking No.';
        }
        field(2; "Line No."; Integer)
        {
            Caption = 'Line No.';
        }
        field(3; "Type"; Option)
        {
            Caption = 'Type';
            OptionMembers = "Charge (Item)";
        }
        field(4; "No."; Code[20])
        {
            Caption = 'No.';
            TableRelation = "Item Charge";
        }
        field(5; "Vendor No."; Code[20])
        {
            Caption = 'Vendor No.';
            TableRelation = Vendor;
        }
        field(6; Currency; Code[20])
        {
            Caption = 'Currency';
            TableRelation = Currency.Code;
            // ValidateTableRelation = false;
        }
        field(7; Quantity; Decimal)
        {
            Caption = 'Quantity';
        }
        field(8; "Unit Price"; Decimal)
        {
            Caption = 'Unit Price';
        }
        field(9; "Total Amount"; Decimal)
        {
            Caption = 'Total Amount';
        }
        field(10; "PO Created"; Boolean)
        {
            Caption = 'PO Created';
        }
        field(11; "PO No."; Code[20])
        {
            Caption = 'PO No.';
        }
        field(12; "Document No."; Code[20])
        {
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(13; "CallOff ID"; Code[20])
        {
            DataClassification = ToBeClassified;
            Editable = false;
            Caption = 'CallOff ID';
        }

    }

    keys
    {
        key(PK; "Document No.", "Booking No.", "Line No.")
        {
            Clustered = true;
        }
    }

}

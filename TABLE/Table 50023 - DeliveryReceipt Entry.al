table 50423 "Delivery/Receipt Entry"
{

    Caption = 'Delivery/Receipt Entry';
    DrillDownPageID = "Delivery/Receipt Entries";
    LookupPageID = "Delivery/Receipt Entries";
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Entry No."; Integer)
        {
            Caption = 'Entry No.';
        }
        field(2; "Item No."; Code[20])
        {
            Caption = 'Item No.';
            TableRelation = Item;
        }
        field(3; "Posting Date"; Date)
        {
            Caption = 'Posting Date';
        }
        field(5; "Source No."; Code[20])
        {
            Caption = 'Source No.';
        }
        field(6; "Order Line No."; Integer)
        {
            Caption = 'Order Line No.';
        }
        field(7; "Document No."; Code[20])
        {
            Caption = 'Document No.';
        }
        field(8; Description; Text[50])
        {
            Caption = 'Description';
        }
        field(9; "Location Code"; Code[20])
        {
            Caption = 'Location Code';
            TableRelation = Location;
        }
        field(10; Quantity; Decimal)
        {
            Caption = 'Quantity';
            DecimalPlaces = 0 : 5;
        }
        field(11; "Remaining Quantity"; Decimal)
        {
            Caption = 'Remaining Quantity';
            DecimalPlaces = 0 : 5;
        }
        field(12; "Applies-to Entry"; Integer)
        {
            Caption = 'Applies-to Entry';
        }
        field(13; Open; Boolean)
        {
            Caption = 'Open';
            InitValue = true;
        }
        field(14; Positive; Boolean)
        {
            Caption = 'Positive';
        }
        field(15; "Source Type"; Option)
        {
            Caption = 'Source Type';
            OptionCaption = 'In bound,WIP';
            OptionMembers = "In bound",WIP;
        }
        field(16; "Lot No."; Code[20])
        {
            Caption = 'Lot No.';
        }
        field(17; "Applies-To- Entry"; Integer)
        {
            Caption = 'Applies-To- Entry';
            TableRelation = "Quality Ledger Entry";
        }
        field(20; "Item Ledger Entry No."; Integer)
        {
            Caption = 'Item Ledger Entry No.';
            TableRelation = "Item Ledger Entry";
        }
        field(21; "Serial No."; Code[20])
        {
            Caption = 'Serial No.';
        }
        field(22; "Item Ledger Lot No."; Code[20])
        {
            Caption = 'Item Ledger Lot No.';
        }
        field(23; "Warranty Date"; Date)
        {
            Caption = 'Warranty Date';
        }
        field(24; "Expiration Date"; Date)
        {
            Caption = 'Expiration Date';
        }
        field(25; "Rework Level"; Integer)
        {
            Caption = 'Rework Level';
        }
        field(26; "New Location Code"; Code[20])
        {
            Caption = 'New Location Code';
            TableRelation = Location;
        }
        field(27; "Vendor No."; Code[20])
        {
            Caption = 'Vendor No.';
            TableRelation = Vendor;
        }
        field(28; "Order No."; Code[20])
        {
            Caption = 'Order No.';
        }
        field(29; "Inbound Item Ledger Entry No."; Integer)
        {
            Caption = 'Inbound Item Ledger Entry No.';
            TableRelation = "Item Ledger Entry";
        }
        field(30; "Sub Assembly Code"; Code[20])
        {
            Caption = 'Sub Assembly Code';
            TableRelation = "Sub Assembly";
        }
        field(40; "Document Type"; Option)
        {
            Caption = 'Document Type';
            OptionMembers = "Out bound","In Bound";
        }
        field(41; "Outbound Entry"; Integer)
        {
            Caption = 'Outbound Entry';
        }
        field(4; "Outbound Item Ledger Entry No."; Integer)
        {
            Caption = 'Outbound Item Ledger Entry No.';
            TableRelation = "Item Ledger Entry";
        }
    }

    keys
    {
        key(Key1; "Entry No.")
        {
        }
    }

    fieldgroups
    {
    }
}


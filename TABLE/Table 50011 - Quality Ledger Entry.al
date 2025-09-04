table 50411 "Quality Ledger Entry"
{
    Caption = 'Quality Ledger Entry';
    DataCaptionFields = "Item No.", Description;
    DrillDownPageID = "Quality Ledger Entries";
    LookupPageID = "Quality Ledger Entries";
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
        field(4; "Entry Type"; Option)
        {
            Caption = 'Entry Type';
            OptionCaption = 'Accepted,Rework,Reject';
            OptionMembers = Accepted,Rework,Reject,Reworked;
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
        field(17; "Applies-to QLE Entry"; Integer)
        {
            Caption = 'Applies-to QLE Entry';
            TableRelation = "Quality Ledger Entry";
        }
        field(18; "Accepted Under Dev. Reason"; Code[20])
        {
            Caption = 'Accepted Under Dev. Reason';
            TableRelation = "Reason Code";
        }
        field(19; "Reason Description"; Text[30])
        {
            Caption = 'Reason Description';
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
        field(22; "Item ledger Lot No."; Code[20])
        {
            Caption = 'Lot No.';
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
        field(29; "In bound Item Ledger Entry No."; Integer)
        {
            Caption = 'In bound Item Ledger Entry No.';
            TableRelation = "Item Ledger Entry";
        }
        field(30; "Sub Assembly Code"; Code[20])
        {
            Caption = 'Sub Assembly Code';
            TableRelation = "Sub Assembly";
        }
        field(37; "Rework Reference No."; Code[20])
        {
            Caption = 'Rework Reference No.';
            TableRelation = "Inspection Receipt Header"."No.";
        }
        field(38; "Unit of Measure Code"; Code[10])
        {
            Caption = 'Unit of Measure Code';
            TableRelation = "Unit of Measure";
        }
        field(39; "Qty. per Unit of Measure"; Decimal)
        {
            Caption = 'Qty. per Unit of Measure';
            DecimalPlaces = 0 : 5;
            Editable = false;
        }
        field(81; "Customer No."; Code[20])
        {
            Description = 'SROQC1.0';
            TableRelation = Vendor."No.";
        }
        field(82; "Customer Name"; Text[30])
        {
            Description = 'SROQC1.0';
        }
        field(83; "Customer Name 2"; Text[30])
        {
            Description = 'SROQC1.0';
        }
        field(84; "Customer Address"; Text[30])
        {
            Description = 'SROQC1.0';
        }
        field(85; "Customer Address2"; Text[30])
        {
            Description = 'SROQC1.0';
        }
        field(86; "Sales Line No"; Integer)
        {
            Description = 'SROQC1.0';
        }
        field(87; "Posted Return Order No"; Code[20])
        {
            Description = 'SROQC1.0';
        }
        field(50007; "Indent No."; Code[20])
        {
            Description = '';
        }
        field(50008; "Indent Line No."; Integer)
        {
            Description = '';
        }
        field(27003100; "Operation No."; Code[10])
        {
            Caption = 'Operation No.';
        }
        field(27003101; "DC Inbound Ledger Entry No."; Integer)
        {
            Caption = 'DC Inbound Ledger Entry No.';
        }
        field(31; "Out bound Item Ledg. Entry No."; Integer)
        {
            Caption = 'Out bound Item Ledger Entry No.';
            TableRelation = "Item Ledger Entry";
        }
    }

    keys
    {
        key(Key1; "Entry No.")
        {
        }
        key(Key2; "Order No.", "Order Line No.", "Entry Type")
        {
            SumIndexFields = Quantity, "Remaining Quantity";
        }
        key(Key3; "Order No.", "Order Line No.", "Source Type", "Entry Type", Open)
        {
            SumIndexFields = "Remaining Quantity";
        }
        key(Key4; "Item No.", "Source Type", "Order No.", "Order Line No.", "Entry Type")
        {
            SumIndexFields = Quantity, "Remaining Quantity";
        }
        key(Key5; "Operation No.", "Order No.", "Order Line No.", "Source Type", "Entry Type")
        {
            SumIndexFields = Quantity, "Remaining Quantity";
        }
        key(Key6; "Item No.", "Source No.", "Document No.", "Item Ledger Entry No.")
        {
            SumIndexFields = Quantity, "Remaining Quantity";
        }
        key(Key7; "Indent No.", "Indent Line No.", "Entry Type")
        {
            SumIndexFields = Quantity;
        }
        key(Key8; "Entry Type", "Sales Line No", "Posted Return Order No", "Order No.")
        {
            SumIndexFields = Quantity, "Remaining Quantity";
        }
    }

    fieldgroups
    {
    }
}


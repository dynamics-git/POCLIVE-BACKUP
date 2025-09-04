table 61001 "Residue Temp Tracking"
{
    Caption = 'Residue Temp Tracking';
    DataClassification = ToBeClassified;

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
        field(3; "Location Code"; Code[10])
        {
            Caption = 'Location Code';
            TableRelation = Location;
        }
        field(4; "Quantity (Base)"; Decimal)
        {
            Caption = 'Quantity (Base)';
            DecimalPlaces = 0 : 5;
        }
        field(5; Description; Text[100])
        {
            Caption = 'Description';
        }
        field(6; "Creation Date"; Date)
        {
            Caption = 'Creation Date';
        }
        field(7; "Source Type"; Integer)
        {
            Caption = 'Source Type';
        }
        field(8; "Source Subtype"; Option)
        {
            Caption = 'Source Subtype';
            OptionCaption = '0,1,2,3,4,5,6,7,8,9,10';
            OptionMembers = "0","1","2","3","4","5","6","7","8","9","10";
        }
        field(9; "Source ID"; Code[20])
        {
            Caption = 'Source ID';
        }
        field(10; "Source Batch Name"; Code[10])
        {
            Caption = 'Source Batch Name';
        }
        field(11; "Source Prod. Order Line"; Integer)
        {
            Caption = 'Source Prod. Order Line';
        }
        field(12; "Source Ref. No."; Integer)
        {
            Caption = 'Source Ref. No.';
        }
        field(13; "Item Ledger Entry No."; Integer)
        {
            Caption = 'Item Ledger Entry No.';
            TableRelation = "Item Ledger Entry";
        }
        field(14; "Transfer Item Entry No."; Integer)
        {
            Caption = 'Transfer Item Entry No.';
            TableRelation = "Item Ledger Entry";
        }
        field(15; "Serial No."; Code[50])
        {
            Caption = 'Serial No.';
        }
        field(16; Positive; Boolean)
        {
            Caption = 'Positive';
        }
        field(17; "Qty. per Unit of Measure"; Decimal)
        {
            Caption = 'Qty. per Unit of Measure';
            DecimalPlaces = 0 : 5;
            Editable = false;
            InitValue = 1;
        }
        field(18; "Qty. Rounding Precision (Base)"; Decimal)
        {
            Caption = 'Qty. Rounding Precision (Base)';
            InitValue = 0;
            DecimalPlaces = 0 : 5;
            MinValue = 0;
            MaxValue = 1;
            Editable = false;
        }
        field(19; "Appl.-to Item Entry"; Integer)
        {
            Caption = 'Appl.-to Item Entry';
        }
        field(20; "Warranty Date"; Date)
        {
            Caption = 'Warranty Date';
        }
        field(21; "Expiration Date"; Date)
        {
            Caption = 'Expiration Date';
        }
        field(22; "Qty. to Handle (Base)"; Decimal)
        {
            Caption = 'Qty. to Handle (Base)';
            DecimalPlaces = 0 : 5;
        }
        field(23; "Qty. to Invoice (Base)"; Decimal)
        {
            Caption = 'Qty. to Invoice (Base)';
            DecimalPlaces = 0 : 5;
        }
        field(24; "Quantity Handled (Base)"; Decimal)
        {
            Caption = 'Quantity Handled (Base)';
            DecimalPlaces = 0 : 5;
            Editable = false;
        }
        field(25; "Quantity Invoiced (Base)"; Decimal)
        {
            Caption = 'Quantity Invoiced (Base)';
            DecimalPlaces = 0 : 5;
            Editable = false;
        }
        field(26; "Qty. to Handle"; Decimal)
        {
            Caption = 'Qty. to Handle';
            DecimalPlaces = 0 : 5;
        }
        field(27; "Qty. to Invoice"; Decimal)
        {
            Caption = 'Qty. to Invoice';
            DecimalPlaces = 0 : 5;
        }
        field(28; "Buffer Status"; Option)
        {
            Caption = 'Buffer Status';
            Editable = false;
            OptionCaption = ' ,MODIFY,INSERT';
            OptionMembers = " ",MODIFY,INSERT;
        }
        field(29; "Buffer Status2"; Option)
        {
            Caption = 'Buffer Status2';
            Editable = false;
            OptionCaption = ',ExpDate blocked';
            OptionMembers = ,"ExpDate blocked";
        }
        field(30; "Buffer Value1"; Decimal)
        {
            Caption = 'Buffer Value1';
            Editable = false;
        }
        field(31; "Buffer Value2"; Decimal)
        {
            Caption = 'Buffer Value2';
            Editable = false;
        }
        field(32; "Buffer Value3"; Decimal)
        {
            Caption = 'Buffer Value3';
            Editable = false;
        }
        field(33; "Buffer Value4"; Decimal)
        {
            Caption = 'Buffer Value4';
            Editable = false;
        }
        field(34; "Buffer Value5"; Decimal)
        {
            Caption = 'Buffer Value5';
            Editable = false;
        }
        field(35; "New Serial No."; Code[50])
        {
            Caption = 'New Serial No.';
        }
        field(36; "New Lot No."; Code[50])
        {
            Caption = 'New Lot No.';
        }
        field(37; "Prohibit Cancellation"; Boolean)
        {
            Caption = 'Prohibit Cancellation';
        }
        field(38; "Lot No."; Code[50])
        {
            Caption = 'Lot No.';
        }
        field(39; "Variant Code"; Code[10])
        {
            Caption = 'Variant Code';
            TableRelation = "Item Variant".Code WHERE("Item No." = FIELD("Item No."));
        }
        field(40; "Bin Code"; Code[20])
        {
            Caption = 'Bin Code';
            TableRelation = Bin.Code WHERE("Location Code" = FIELD("Location Code"));
        }
        field(41; "Appl.-from Item Entry"; Integer)
        {
            Caption = 'Appl.-from Item Entry';
            MinValue = 0;
        }
        field(42; Correction; Boolean)
        {
            Caption = 'Correction';
        }
        field(43; "New Expiration Date"; Date)
        {
            Caption = 'New Expiration Date';
        }
        field(44; "Package No."; Code[50])
        {
            Caption = 'Package No.';
            CaptionClass = '6,1';
        }
        field(45; "New Package No."; Code[50])
        {
            Caption = 'New Package No.';
            CaptionClass = '6,2';
        }
        field(46; "Quantity actual Handled (Base)"; Decimal)
        {
            Caption = 'Quantity actual Handled (Base)';
            DecimalPlaces = 0 : 5;
            Editable = false;
        }
        field(47; Verified; Boolean)
        {
            Caption = 'Verified';
        }
        field(48; Barcode; Code[20])
        {
            Caption = 'Barcode';
            DataClassification = ToBeClassified;
        }
        field(49; "Whse Rcpt No."; Code[20])
        {
            Caption = 'Whse Rcpt No.';
            DataClassification = ToBeClassified;
        }
        field(50; "TO No."; Code[20])
        {
            Caption = 'TO No.';
            DataClassification = ToBeClassified;
        }
        //TSS//Ong//080223
        field(51; "mCreated By"; Code[50])
        {
            Caption = 'mCreated By';
            DataClassification = ToBeClassified;
        }
        //TSS//Ong//080223
        field(52; "mModified By"; Code[50])
        {
            Caption = 'mModified By';
            DataClassification = ToBeClassified;
        }

        field(53; "Unit Of Measure Code"; Code[50])
        {
            Caption = 'Unit Of Measure Code';
            DataClassification = ToBeClassified;
        }
        field(54; "Whse Shpt No."; Code[20])
        {
            Caption = 'Whse Shpt No.';
            DataClassification = ToBeClassified;
        }

        //Scanning Lable //5.4
        field(55; "Production Order No."; Code[20])
        {
            Caption = 'Production Order No.';
            DataClassification = ToBeClassified;
        }
        field(56; "Prod. Order No."; Code[20])
        {
            Caption = 'Prod. Order No.';
            DataClassification = ToBeClassified;
        }

    }
    keys
    {
        key(Key1; "Entry No.")
        {
            Clustered = true;
        }
        key(Key2; "Source ID", "Source Type", "Source Subtype", "Source Batch Name", "Source Prod. Order Line", "Source Ref. No.")
        {
            MaintainSIFTIndex = false;
            MaintainSQLIndex = false;
            SumIndexFields = "Qty. to Handle (Base)", "Qty. to Invoice (Base)", "Quantity Handled (Base)", "Quantity Invoiced (Base)";
        }
        key(Key3; "Lot No.", "Serial No.", "Package No.")
        {
        }
        key(Key4; "New Lot No.", "New Serial No.", "New Package No.")
        {
        }
    }
}

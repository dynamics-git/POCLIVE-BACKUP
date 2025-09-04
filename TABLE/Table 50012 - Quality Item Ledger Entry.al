table 50412 "Quality Item Ledger Entry"
{
    // version QC1.00

    //  Software Technologies
    // -----------------------------------------
    // Project : Quality Control Addon
    // QC1.00.00
    // No. Sign          Dev     Date            Description
    // --------------------------------------------------------------------------
    // 01  QC1.00.00     GB   07-20-09  New Table

    Caption = 'Quality Item Ledger Entry';
    DataCaptionFields = "Item No.", Description;
    DrillDownPageID = "Quality Item Ledger Entries";
    LookupPageID = "Quality Item Ledger Entries";
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Entry No."; Integer)
        {
            Caption = 'Entry No.';
            TableRelation = "Item Ledger Entry";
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
            OptionCaption = 'Purchase,Sale,Positive Adjmt.,Negative Adjmt.,Transfer,Consumption,Output';
            OptionMembers = Purchase,Sale,"Positive Adjmt.","Negative Adjmt.",Transfer,Consumption,Output;
        }
        field(5; "Source No."; Code[20])
        {
            Caption = 'Source No.';
            TableRelation = IF ("Source Type" = CONST(Customer)) Customer
            ELSE
            IF ("Source Type" = CONST(Vendor)) Vendor
            ELSE
            IF ("Source Type" = CONST(Item)) Item;
        }
        field(6; "Document No."; Code[20])
        {
            Caption = 'Document No.';
        }
        field(7; Description; Text[50])
        {
            Caption = 'Description';
        }
        field(8; "Location Code"; Code[10])
        {
            Caption = 'Location Code';
            TableRelation = Location;
        }
        field(12; Quantity; Decimal)
        {
            Caption = 'Quantity';
            DecimalPlaces = 0 : 5;
        }
        field(13; "Remaining Quantity"; Decimal)
        {
            Caption = 'Remaining Quantity';
            DecimalPlaces = 0 : 5;
        }
        field(14; "Invoiced Quantity"; Decimal)
        {
            Caption = 'Invoiced Quantity';
            DecimalPlaces = 0 : 5;
        }
        field(28; "Applies-to Entry"; Integer)
        {
            Caption = 'Applies-to Entry';
        }
        field(29; Open; Boolean)
        {
            Caption = 'Open';
        }
        field(33; "Global Dimension 1 Code"; Code[20])
        {
            CaptionClass = '1,1,1';
            Caption = 'Global Dimension 1 Code';
            TableRelation = "Dimension Value".Code WHERE("Global Dimension No." = CONST(1));
        }
        field(34; "Global Dimension 2 Code"; Code[20])
        {
            CaptionClass = '1,1,2';
            Caption = 'Global Dimension 2 Code';
            TableRelation = "Dimension Value".Code WHERE("Global Dimension No." = CONST(2));
        }
        field(36; Positive; Boolean)
        {
            Caption = 'Positive';
        }
        field(41; "Source Type"; Option)
        {
            Caption = 'Source Type';
            OptionCaption = '" ,Customer,Vendor,Item"';
            OptionMembers = " ",Customer,Vendor,Item;
        }
        field(47; "Drop Shipment"; Boolean)
        {
            Caption = 'Drop Shipment';
        }
        field(50; "Transaction Type"; Code[10])
        {
            Caption = 'Transaction Type';
            TableRelation = "Transaction Type";
        }
        field(51; "Transport Method"; Code[10])
        {
            Caption = 'Transport Method';
            TableRelation = "Transport Method";
        }
        field(52; "Country Code"; Code[10])
        {
            Caption = 'Country Code';
            TableRelation = "Country/Region";
        }
        field(59; "Entry/Exit Point"; Code[10])
        {
            Caption = 'Entry/Exit Point';
            TableRelation = "Entry/Exit Point";
        }
        field(60; "Document Date"; Date)
        {
            Caption = 'Document Date';
        }
        field(61; "External Document No."; Code[20])
        {
            Caption = 'External Document No.';
        }
        field(62; "Area"; Code[10])
        {
            Caption = 'Area';
            TableRelation = Area;
        }
        field(63; "Transaction Specification"; Code[10])
        {
            Caption = 'Transaction Specification';
            TableRelation = "Transaction Specification";
        }
        field(64; "No. Series"; Code[10])
        {
            Caption = 'No. Series';
            TableRelation = "No. Series";
        }
        field(5401; "Prod. Order No."; Code[20])
        {
            Caption = 'Prod. Order No.';
        }
        field(5402; "Variant Code"; Code[10])
        {
            Caption = 'Variant Code';
            TableRelation = "Item Variant".Code WHERE("Item No." = FIELD("Item No."));
        }
        field(5404; "Qty. per Unit of Measure"; Decimal)
        {
            Caption = 'Qty. per Unit of Measure';
            DecimalPlaces = 0 : 5;
        }
        field(5407; "Unit of Measure Code"; Code[10])
        {
            Caption = 'Unit of Measure Code';
            TableRelation = "Item Unit of Measure".Code WHERE("Item No." = FIELD("Item No."));
        }
        field(5408; "Derived from Blanket Order"; Boolean)
        {
            Caption = 'Derived from Blanket Order';
        }
        field(5700; "Cross-Reference No."; Code[20])
        {
            Caption = 'Cross-Reference No.';
        }
        field(5701; "Originally Ordered No."; Code[20])
        {
            Caption = 'Originally Ordered No.';
            TableRelation = Item;
        }
        field(5702; "Originally Ordered Var. Code"; Code[10])
        {
            Caption = 'Originally Ordered Var. Code';
            TableRelation = "Item Variant".Code WHERE("Item No." = FIELD("Originally Ordered No."));
        }
        field(5703; "Out-of-Stock Substitution"; Boolean)
        {
            Caption = 'Out-of-Stock Substitution';
        }
        field(5704; "Item Category Code"; Code[10])
        {
            Caption = 'Item Category Code';
            TableRelation = "Item Category";
        }
        field(5705; Nonstock; Boolean)
        {
            Caption = 'Nonstock';
        }
        field(5706; "Purchasing Code"; Code[10])
        {
            Caption = 'Purchasing Code';
            TableRelation = Purchasing;
        }
        field(5707; "Product Group Code"; Code[10])
        {
            Caption = 'Product Group Code';
            // TableRelation = "Product Group".Code WHERE("Item Category Code" = FIELD("Item Category Code"));
            TableRelation = "Product Group POC".Code WHERE("Item Category Code" = FIELD("Item Category Code"));
        }
        field(5740; "Transfer Order No."; Code[20])
        {
            Caption = 'Transfer Order No.';
            Editable = false;
        }
        field(5800; "Completely Invoiced"; Boolean)
        {
            Caption = 'Completely Invoiced';
        }
        field(5801; "Last Invoice Date"; Date)
        {
            Caption = 'Last Invoice Date';
        }
        field(5802; "Applied Entry to Adjust"; Boolean)
        {
            Caption = 'Applied Entry to Adjust';
        }
        field(5817; Correction; Boolean)
        {
            Caption = 'Correction';
        }
        field(5832; "Prod. Order Line No."; Integer)
        {
            Caption = 'Prod. Order Line No.';
        }
        field(5833; "Prod. Order Comp. Line No."; Integer)
        {
            Caption = 'Prod. Order Comp. Line No.';
        }
        field(5900; "Service Order No."; Code[20])
        {
            Caption = 'Service Order No.';
        }
        field(6500; "Serial No."; Code[20])
        {
            Caption = 'Serial No.';

            trigger OnLookup();
            var
                ItemTrackingType: Enum "Item Tracking Type";
            begin
                // ItemTrackingMgt.LookupLotSerialNoInfo("Item No.", "Variant Code", 0, "Serial No.");
                ItemTrackingMgt.LookupTrackingNoInfo("Item No.", "Variant Code", ItemTrackingType::"Serial No.", "Serial No."); //TMY/Samia//160822
            end;
        }
        field(6501; "Lot No."; Code[20])
        {
            Caption = 'Lot No.';

            trigger OnLookup();
            var
                ItemTrackingType: Enum "Item Tracking Type";
            begin
                // ItemTrackingMgt.LookupLotSerialNoInfo("Item No.", "Variant Code", 1, "Lot No.");
                ItemTrackingMgt.LookupTrackingNoInfo("Item No.", "Variant Code", ItemTrackingType::"Lot No.", "Lot No."); //TMY/Samia//160822
            end;
        }
        field(6502; "Warranty Date"; Date)
        {
            Caption = 'Warranty Date';
        }
        field(6503; "Expiration Date"; Date)
        {
            Caption = 'Expiration Date';
        }
        field(6602; "Return Reason Code"; Code[10])
        {
            Caption = 'Return Reason Code';
            TableRelation = "Return Reason";
        }
        field(13700; "Export Document"; Boolean)
        {
            Caption = 'Export Document';
        }
        field(13701; "Import Document"; Boolean)
        {
            Caption = 'Import Document';
        }
        field(13702; "Excise %"; Decimal)
        {
            Caption = 'Excise %';
        }
        field(13703; "Excise Amount"; Decimal)
        {
            Caption = 'Excise Amount';
        }
        field(13745; "Declared Goods"; Boolean)
        {
            Caption = 'Declared Goods';
        }
        field(27003100; "Inspection Status"; Option)
        {
            Caption = 'Inspection Status';
            OptionCaption = 'Under Inspection,Rejected';
            OptionMembers = "Under Inspection",Rejected;
        }
        field(27003101; "Quality Ledger Entry No."; Integer)
        {
            Caption = 'Quality Ledger Entry No.';
            TableRelation = "Quality Ledger Entry";
        }
        field(27003102; Accept; Boolean)
        {
            Caption = 'Accept';
            InitValue = true;

            trigger OnValidate();
            begin
                if Accept then begin
                    Rework := false;
                    Reject := false;
                    "Accept Under Deviation" := false;
                end;
            end;
        }
        field(27003103; Rework; Boolean)
        {
            Caption = 'Rework';

            trigger OnValidate();
            begin
                if Rework then begin
                    Accept := false;
                    Reject := false;
                    "Accept Under Deviation" := false;
                end;
            end;
        }
        field(27003104; Reject; Boolean)
        {
            Caption = 'Reject';

            trigger OnValidate();
            begin
                if Reject then begin
                    Accept := false;
                    Rework := false;
                    "Accept Under Deviation" := false;
                end;
            end;
        }
        field(27003105; "Accept Under Deviation"; Boolean)
        {
            Caption = 'Accept Under Deviation';

            trigger OnValidate();
            begin
                if "Accept Under Deviation" then begin
                    Accept := false;
                    Rework := false;
                    Reject := false;
                end;
            end;
        }
        field(27003106; "Sent for Rework"; Boolean)
        {
            Caption = 'Sent for Rework';
        }
        field(27003107; "Sending to Rework"; Boolean)
        {
            Caption = 'Sending to Rework';
        }
    }

    keys
    {
        key(Key1; "Entry No.")
        {
        }
        key(Key2; "Item No.", "Variant Code", "Drop Shipment", "Location Code", "Posting Date", "Inspection Status")
        {
            SumIndexFields = "Remaining Quantity", "Invoiced Quantity";
        }
        key(Key3; "Entry Type", "Item No.", "Variant Code", "Drop Shipment", "Location Code", "Posting Date")
        {
        }
        key(Key4; "Entry Type", "Item No.", "Variant Code", "Source Type", "Source No.", "Posting Date")
        {
        }
        key(Key5; "Source Type", "Source No.", "Entry Type", "Item No.", "Variant Code", "Posting Date")
        {
            Enabled = false;
        }
        key(Key6; "Item No.", "Variant Code", Open, Positive, "Location Code", "Posting Date", "Expiration Date", "Lot No.", "Serial No.", "Inspection Status")
        {
            SumIndexFields = "Remaining Quantity";
        }
        key(Key7; "Country Code", "Entry Type", "Posting Date")
        {
        }
        key(Key8; "Item No.", "Variant Code", "Drop Shipment", "Global Dimension 1 Code", "Global Dimension 2 Code", "Location Code", "Posting Date")
        {
            Enabled = false;
            SumIndexFields = Quantity, "Invoiced Quantity";
        }
        key(Key9; "Entry Type", "Item No.", "Variant Code", "Drop Shipment", "Global Dimension 1 Code", "Global Dimension 2 Code", "Location Code", "Posting Date")
        {
            Enabled = false;
            SumIndexFields = "Invoiced Quantity";
        }
        key(Key10; "Prod. Order No.", "Prod. Order Line No.", "Prod. Order Comp. Line No.", "Entry Type")
        {
            MaintainSIFTIndex = false;
            SumIndexFields = Quantity;
        }
        key(Key11; "Item No.", Positive, "Completely Invoiced", "Last Invoice Date", "Location Code", "Variant Code")
        {
        }
        key(Key12; "Applied Entry to Adjust", "Item No.", "Location Code", "Variant Code", "Posting Date")
        {
        }
        key(Key13; "Entry Type", Nonstock, "Item No.", "Posting Date")
        {
        }
        key(Key14; "Item No.", "Completely Invoiced", "Location Code", "Variant Code")
        {
        }
        key(Key15; "Item No.", "Location Code", Open, "Variant Code", "Unit of Measure Code", "Lot No.", "Serial No.")
        {
            SumIndexFields = "Remaining Quantity";
        }
        key(Key16; "Document No.", "Posting Date", "Item No.")
        {
        }
        key(Key17; "Posting Date", "Item No.")
        {
        }
        key(Key18; "Sent for Rework", "Inspection Status", "Item No.", "Location Code", Accept, Rework)
        {
            SumIndexFields = "Remaining Quantity";
        }
    }

    fieldgroups
    {
    }

    var
        GLSetup: Record "General Ledger Setup";
        ReservEntry: Record "Reservation Entry";
        ReservEngineMgt: Codeunit "Reservation Engine Mgt.";
        ReserveItemLedgEntry: Codeunit "Item Ledger Entry-Reserve";
        ItemTrackingMgt: Codeunit "Item Tracking Management";
        GLSetupRead: Boolean;

    procedure GetCurrencyCode(): Code[10];
    begin
        if not GLSetupRead then begin
            GLSetup.GET;
            GLSetupRead := true;
        end;
        exit(GLSetup."Additional Reporting Currency");
    end;
}


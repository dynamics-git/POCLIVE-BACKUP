tableextension 50401 Item extends Item
{
    fields
    {
        field(50000; "Status"; Option)
        {
            Caption = 'Status';
            OptionMembers = "Open","Pending Approval","Rejected","Approved";
            DataClassification = CustomerContent;
        }
        field(50001; "Order Type"; Option)
        {
            Caption = 'Order Type';
            OptionMembers = "Manufacturing","PO Contract Tolling","PO- Non-Contract","Manufacture-Packed Product","PO- Non-Stock";
            DataClassification = CustomerContent;
        }
        field(50002; "Reverse BOM"; Code[20])
        {
            Caption = 'Reverse BOM';
            DataClassification = CustomerContent;
            //TableRelation = Reverse;
        }
        field(27003100; "Spec ID"; Code[20])
        {
            DataClassification = CustomerContent;
            Description = 'QC1.00';
            TableRelation = "Specification Header";
            trigger OnValidate()
            begin
                VALIDATE("QC Enabled");
            end;
        }
        field(27003101; "QC Enabled"; Boolean)
        {
            DataClassification = CustomerContent;
            Description = 'QC1.00';
            trigger OnValidate()
            begin
                IF "QC Enabled" THEN
                    TESTFIELD("Spec ID");
                IF Inventory < 0 THEN
                    ERROR(Text33000250);
            end;
        }
        field(27003102; "Lots Accept"; Boolean)
        {
            DataClassification = CustomerContent;
            Description = 'QC1.00';
        }
        field(27003103; "Quantity Under Inspection"; Decimal)
        {
            Description = 'QC1.00';
            FieldClass = FlowField;
            Editable = false;
            CalcFormula = Sum("Quality Item Ledger Entry"."Remaining Quantity" WHERE("Item No." = FIELD("No."), "Global Dimension 1 Code" = FIELD("Global Dimension 1 Filter"), "Global Dimension 2 Code" = FIELD("Global Dimension 2 Filter"), "Location Code" = FIELD("Location Filter"), "Drop Shipment" = FIELD("Drop Shipment Filter"), "Variant Code" = FIELD("Variant Filter"), "Lot No." = FIELD("Lot No. Filter"), "Serial No." = FIELD("Serial No. Filter"), "Inspection Status" = CONST("Under Inspection"), "Sent for Rework" = CONST(false), "Accept" = CONST(false)));
        }
        field(27003104; "Quantity Rejected"; Decimal)
        {
            Description = 'QC1.00';
            FieldClass = FlowField;
            Editable = false;
            CalcFormula = Sum("Quality Item Ledger Entry"."Remaining Quantity" WHERE("Item No." = FIELD("No."), "Global Dimension 1 Code" = FIELD("Global Dimension 1 Filter"), "Global Dimension 2 Code" = FIELD("Global Dimension 2 Filter"), "Location Code" = FIELD("Location Filter"), "Drop Shipment" = FIELD("Drop Shipment Filter"), "Variant Code" = FIELD("Variant Filter"), "Lot No." = FIELD("Lot No. Filter"), "Serial No." = FIELD("Serial No. Filter"), "Inspection Status" = CONST("Rejected")));
        }
        field(27003105; "WIP Spec ID"; Code[20])
        {
            DataClassification = CustomerContent;
            Description = 'QC1.00';
            TableRelation = "Specification Header";
            trigger OnValidate()
            begin
                VALIDATE("WIP QC Enabled");
            end;
        }
        field(27003106; "WIP QC Enabled"; Boolean)
        {
            DataClassification = CustomerContent;
            Description = 'QC1.00';
            trigger OnValidate()
            begin
                IF "WIP QC Enabled" THEN
                    TESTFIELD("WIP Spec ID");
            end;
        }
        field(27003107; "Quantity Accepted"; Decimal)
        {
            //DataClassification = ToBeClassified;
            Description = 'QC1.00';
            Editable = false;
            FieldClass = FlowField;
            CalcFormula = Sum("Quality Ledger Entry".Quantity WHERE("Item No." = FIELD("No."), "Entry Type" = FILTER(Accepted)));
            //CalcFormula = Sum ("Quality Item Ledger Entry"."Remaining Quantity" WHERE("Item No." = FIELD("No."), "Global Dimension 1 Code" = FIELD("Global Dimension 1 Filter"), "Global Dimension 2 Code" = FIELD("Global Dimension 2 Filter"), "Location Code" = FIELD("Location Filter"), "Drop Shipment" = FIELD("Drop Shipment Filter"), "Variant Code" = FIELD("Variant Filter"), "Lot No." = FIELD("Lot No. Filter"), "Serial No." = FIELD("Serial No. Filter"), "Inspection Status" = CONST(Accepted)));
        }
        field(27003108; "Quantity Rework"; Decimal)
        {
            Description = 'QC1.00';
            Editable = false;
            FieldClass = FlowField;
            CalcFormula = Sum("Quality Item Ledger Entry"."Remaining Quantity" WHERE("Item No." = FIELD("No."), "Global Dimension 1 Code" = FIELD("Global Dimension 1 Filter"), "Global Dimension 2 Code" = FIELD("Global Dimension 2 Filter"), "Location Code" = FIELD("Location Filter"), "Drop Shipment" = FIELD("Drop Shipment Filter"), "Variant Code" = FIELD("Variant Filter"), "Lot No." = FIELD("Lot No. Filter"), "Serial No." = FIELD("Serial No. Filter"), "Inspection Status" = CONST("Under Inspection"), Rework = CONST(true), "Sent for Rework" = CONST(false)));
        }
        field(27003109; "Quantity Sent for Rework"; Decimal)
        {
            Description = 'QC1.00';
            Editable = false;
            FieldClass = FlowField;
            CalcFormula = Sum("Quality Item Ledger Entry"."Remaining Quantity" WHERE("Item No." = FIELD("No."), "Global Dimension 1 Code" = FIELD("Global Dimension 1 Filter"), "Global Dimension 2 Code" = FIELD("Global Dimension 2 Filter"), "Location Code" = FIELD("Location Filter"), "Drop Shipment" = FIELD("Drop Shipment Filter"), "Variant Code" = FIELD("Variant Filter"), "Lot No." = FIELD("Lot No. Filter"), "Serial No." = FIELD("Serial No. Filter"), "Inspection Status" = CONST("Under Inspection"), "Sent for Rework" = CONST(true)));
        }
        field(27003110; "Rejection Location"; Code[20])
        {
            DataClassification = CustomerContent;
            Description = 'QC1.00';
            TableRelation = Location;

        }
        field(50003; "BUSINESS AREA"; Text[50])
        {
            DataClassification = ToBeClassified;
            Caption = 'BUSINESS AREA';
        }
        field(50004; "MPOB CODE"; Text[50])
        {
            DataClassification = ToBeClassified;
            Caption = 'MPOB CODE';
            // TableRelation = "Delivery Method_POC-Sales ";

        }
        field(50005; "AOMG CODE"; Text[50])
        {
            DataClassification = ToBeClassified;
            Caption = 'AOMG CODE';
        }
        field(50006; "REFERENCE ID"; Text[50])
        {
            DataClassification = ToBeClassified;
            Caption = 'REFERENCE ID';
        }
        field(50007; "PACKED ITEM"; Code[20])
        {
            DataClassification = ToBeClassified;
            Caption = 'PACKED ITEM';
            // TableRelation = "Packed Item";
        }
        field(50008; "POC Unit of Measure"; code[10])
        {
            DataClassification = ToBeClassified;
            TableRelation = "Unit of Measure";

        }
        field(50009; "Detailed Description"; text[2048])
        {
            DataClassification = CustomerContent;
        }
        field(50010; "Flexibag Tare Weight"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(50011; InventoryByDate; Decimal)
        {
            CalcFormula = sum("Item Ledger Entry".Quantity where("Item No." = field("No."),
                                                                  "Global Dimension 1 Code" = field("Global Dimension 1 Filter"),
                                                                  "Global Dimension 2 Code" = field("Global Dimension 2 Filter"),
                                                                  "Location Code" = field("Location Filter"),
                                                                  "Drop Shipment" = field("Drop Shipment Filter"),
                                                                  "Variant Code" = field("Variant Filter"),
                                                                  "Lot No." = field("Lot No. Filter"),
                                                                  "Serial No." = field("Serial No. Filter"),
                                                                  "Unit of Measure Code" = field("Unit of Measure Filter"),
                                                                  "Package No." = field("Package No. Filter"),
                                                                  "Posting Date" = field("Date Filter")));
            Caption = 'InventoryByDate';
            DecimalPlaces = 0 : 5;
            Editable = false;
            FieldClass = FlowField;
        }
        field(50012; RemainingInventoryByDate; Decimal)
        {
            CalcFormula = sum("Item Ledger Entry"."Remaining Quantity" where("Item No." = field("No."),
                                                                  "Global Dimension 1 Code" = field("Global Dimension 1 Filter"),
                                                                  "Global Dimension 2 Code" = field("Global Dimension 2 Filter"),
                                                                  "Location Code" = field("Location Filter"),
                                                                  "Drop Shipment" = field("Drop Shipment Filter"),
                                                                  "Variant Code" = field("Variant Filter"),
                                                                  "Lot No." = field("Lot No. Filter"),
                                                                  "Serial No." = field("Serial No. Filter"),
                                                                  "Unit of Measure Code" = field("Unit of Measure Filter"),
                                                                  "Package No." = field("Package No. Filter"),
                                                                  "Posting Date" = field("Date Filter")));
            Caption = 'RemainingInventoryByDate';
            DecimalPlaces = 0 : 5;
            Editable = false;
            FieldClass = FlowField;
        }

        //TMY / AYAN / 100225 / adding new dummy item
        field(50013; "Dummy Item"; Code[20])
        {
            DataClassification = ToBeClassified;

            TableRelation = Item."No.";
        }


        //TMY / AYAN / 250225 / adding new fields oil type
        field(60120; "Oil Type"; Option)
        {
            DataClassification = ToBeClassified;
            Caption = 'Oil Type';
            OptionMembers = CPO,CPKO,"CPO BASE","CPKO BASE","MIX CPO/CPKO";
        }
        field(60001; "RSPO MB"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(60002; "RSPO SG"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(60003; "RSPO"; Boolean)
        {
            DataClassification = ToBeClassified;
        }

    }
    var
        Text33000250: Label 'QC enabled is not possible when inventory is negative.';



}
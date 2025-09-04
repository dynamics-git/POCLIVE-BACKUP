tableextension 50002 "Sales Shipment Line Ext" extends "Sales Shipment Line"
{
    fields
    {
        field(50001; "Lot No"; Code[20])
        {
            Caption = 'Lot No';
            DataClassification = CustomerContent;
        }
        field(50002; "Destination"; Text[20])
        {
            Caption = 'Destination';
            DataClassification = CustomerContent;
        }
        field(50003; "Freight"; Decimal) //ask : for text length, is flowfield from sales header?
        {
            Caption = 'Freight';
            DataClassification = CustomerContent;
        }
        field(50004; "Equipment"; Text[20]) //ask : for text length
        {
            Caption = 'Equipment';
            DataClassification = CustomerContent;
        }
        field(50005; "Call-Off Created"; Boolean)
        {
            Caption = 'Call-Off Created';
            DataClassification = CustomerContent;
            Editable = false;
        }
        field(50006; "Call-Off No"; Code[20])
        {
            Caption = 'Call-Off No';
            DataClassification = CustomerContent;
            Editable = false;
        }
        field(50007; "Other Comment"; Text[100])
        {
            Caption = 'Other Comment';
            DataClassification = CustomerContent;
        }
        field(27003100; "Spec ID"; Code[20])
        {
            DataClassification = CustomerContent;
            Description = 'QC1.00';
            TableRelation = "Specification Header";
        }
        field(27003101; "Quantity Accepted"; Decimal)
        {
            Description = 'QC1.00';
            FieldClass = FlowField;
            CalcFormula = Sum("Quality Ledger Entry".Quantity WHERE("Order No." = FIELD("Document No."), "Sales Line No" = FIELD("Line No."), "Entry Type" = FILTER(Accepted)));
            BlankZero = true;
            Editable = false;
        }
        field(27003102; "Quantity Rework"; Decimal)
        {
            Description = 'QC1.00';
            FieldClass = FlowField;
            CalcFormula = Sum("Quality Ledger Entry"."Remaining Quantity" WHERE("Order No." = FIELD("Document No."), "Sales Line No" = FIELD("Line No."), "Entry Type" = FILTER(Rework)));
            BlankZero = true;
            Editable = false;
        }
        field(27003103; "QC Enabled"; Boolean)
        {
            Description = 'QC1.00';
            DataClassification = CustomerContent;
        }
        field(27003104; "Quantity Rejected"; Decimal)
        {
            Description = 'QC1.00';
            FieldClass = FlowField;
            CalcFormula = Sum("Quality Ledger Entry".Quantity WHERE("Order No." = FIELD("Document No."), "Sales Line No" = FIELD("Line No."), "Entry Type" = FILTER(Reject)));
            BlankZero = true;
            Editable = false;
        }
        field(27003105; "Quality Before Receipt"; Boolean)
        {
            Description = 'QC1.00';
            DataClassification = CustomerContent;
        }
        field(27003106; "Qty. Sending To Quality"; Decimal)
        {
            Description = 'QC1.00';
            DataClassification = CustomerContent;
            BlankZero = true;
            MinValue = 0;
        }
        field(27003107; "Qty. Sent To Quality"; Decimal)
        {
            Description = 'QC1.00';
            DataClassification = CustomerContent;
            BlankZero = true;
            MinValue = 0;
            Editable = false;
        }
        field(27003108; "Qty. Sending To Quality(R)"; Decimal)
        {
            Description = 'QC1.00';
            DataClassification = CustomerContent;
            BlankZero = true;
            MinValue = 0;
        }
        field(27003109; "Spec Version"; Code[20])
        {
            Description = 'QC1.00';
            TableRelation = "Specification Version"."Version Code" WHERE("Specification No." = FIELD("Spec ID"));
            DataClassification = CustomerContent;
        }

        //TMY/ AYAN / 281124 / adding fields for overshipment.
        field(27003119; "Original Qty"; Decimal)
        {
            DataClassification = ToBeClassified;
            DecimalPlaces = 0 : 5;
            Editable = false;
        }
        field(27003120; "Overship Qty"; Decimal)
        {
            DataClassification = ToBeClassified;
            DecimalPlaces = 0 : 5;
            Editable = false;
        }
        field(27003121; "Overshiped"; Boolean)
        {
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(27003122; "Original Qty (Base)"; Decimal)
        {
            DataClassification = ToBeClassified;
            DecimalPlaces = 0 : 5;
            Editable = false;
        }
        field(27003123; "POC WB Qty"; Decimal)
        {
            DataClassification = ToBeClassified;
            DecimalPlaces = 0 : 5;
            Editable = true;
        }
        field(27003124; "Cust WB Qty"; Decimal)
        {
            DataClassification = ToBeClassified;
            DecimalPlaces = 0 : 5;
            Editable = true;
        }

        //TMY / AYAN / 250225 / adding new fields oil type
        field(60120; "Oil Type"; Option)
        {
            DataClassification = ToBeClassified;
            Caption = 'Oil Type';
            OptionMembers = CPO,CPKO,"CPO BASE","CPKO BASE","MIX CPO/CPKO";
        }
        field(50097; "RSPO MB"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(50098; "RSPO SG"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(5021; "Rspo"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
    }
    var
        Text33000250: Label 'Sum of the Quantity Accepted and Rejected should not be more than Receipt Quantity.';

}
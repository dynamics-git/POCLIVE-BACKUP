tableextension 50406 "Return Receipt Line" extends "Return Receipt Line"
{
    fields
    {
        field(27003100; "Spec ID"; Code[20])
        {
            DataClassification = CustomerContent;
            Description = 'QC1.00';
            TableRelation = "Specification Header";
        }
        field(27003101; "Quantity Accepted"; Decimal)
        {
            Description = 'QC1.00';
            Editable = false;
            FieldClass = FlowField;
            CalcFormula = Sum("Quality Ledger Entry".Quantity WHERE("Posted Return Order No" = FIELD("Document No."), "Sales Line No" = FIELD("Line No."), "Entry Type" = FILTER(Accepted)));
        }
        field(27003102; "Quantity Rework"; Decimal)
        {
            Description = 'QC1.00';
            Editable = false;
            FieldClass = FlowField;
            CalcFormula = Sum("Quality Ledger Entry"."Remaining Quantity" WHERE("Posted Return Order No" = FIELD("Document No."), "Sales Line No" = FIELD("Line No."), "Entry Type" = FILTER(Rework)));
        }
        field(27003103; "QC Enabled"; Boolean)
        {
            DataClassification = CustomerContent;
            Description = 'QC1.00';
        }
        field(27003104; "Quantity Rejected"; Decimal)
        {
            Description = 'QC1.00';
            Editable = false;
            FieldClass = FlowField;
            CalcFormula = Sum("Quality Ledger Entry".Quantity WHERE("Posted Return Order No" = FIELD("Document No."), "Sales Line No" = FIELD("Line No."), "Entry Type" = FILTER(Reject)));
        }
        field(27003105; "Quality Before Receipt"; Boolean)
        {
            DataClassification = CustomerContent;
            Description = 'QC1.00';
        }
        field(27003106; "Qty. Sending To Quality"; Decimal)
        {
            DataClassification = CustomerContent;
            Description = 'QC1.00';
            MinValue = 0;
        }
        field(27003107; "Qty. Sent To Quality"; Decimal)
        {
            DataClassification = CustomerContent;
            Description = 'QC1.00';
            MinValue = 0;
            Editable = false;
        }
        field(27003108; "Qty. Sending To Quality(R)"; Decimal)
        {
            DataClassification = CustomerContent;
            Description = 'QC1.00';
            MinValue = 0;
        }
        field(27003109; "Spec Version"; Code[20])
        {
            DataClassification = CustomerContent;
            Description = 'QC1.00';
            TableRelation = "Specification Version"."Version Code" WHERE("Specification No." = FIELD("Spec ID"));
        }
    }
}
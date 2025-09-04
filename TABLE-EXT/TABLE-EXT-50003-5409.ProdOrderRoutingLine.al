tableextension 50403 "Prod. Order Routing Line" extends "Prod. Order Routing Line"
{
    fields
    {
        field(27003100; "Sub Assembly"; Code[20])
        {
            DataClassification = CustomerContent;
            Description = 'QC1.00';
            TableRelation = "Sub Assembly";
            trigger OnValidate()
            BEGIN
                IF "Sub Assembly" = '' THEN BEGIN
                    "Spec ID" := '';
                    "QC Enabled" := FALSE;
                END ELSE BEGIN
                    SubAssembly.GET("Sub Assembly");
                    "Spec ID" := SubAssembly."Spec ID";
                    IF "Spec ID" <> '' THEN
                        "Spec Version Code" := GetSpecVersion;
                    "QC Enabled" := SubAssembly."QC Enabled";
                    "Sub Assembly Description" := SubAssembly.Description;
                END;
            END;
        }
        field(27003101; Quantity; Decimal)
        {
            DataClassification = CustomerContent;
            Description = 'QC1.00';
        }
        field(27003102; "Spec ID"; Code[20])
        {
            DataClassification = CustomerContent;
            Description = 'QC1.00';
            TableRelation = "Specification Header";
        }
        field(27003103; "QC Enabled"; Boolean)
        {
            DataClassification = CustomerContent;
            Description = 'QC1.00';
        }
        field(27003104; "Sub Assembly UOM Code"; Code[20])
        {
            DataClassification = CustomerContent;
            Description = 'QC1.00';
            TableRelation = "Sub Assembly Unit of Measure".Code;
        }
        field(27003105; "Qty. to Produce"; Decimal)
        {
            DataClassification = CustomerContent;
            Description = 'QC1.00';
            trigger OnValidate()
            begin
                IF "Qty. to Produce" < 0 THEN
                    ERROR(Text33000250);
                IF "Qty. to Produce" + "Quantity Produced" > Quantity THEN
                    MESSAGE(Text33000251);
            end;
        }
        field(27003106; "Quantity Produced"; Decimal)
        {
            DataClassification = CustomerContent;
            Description = 'QC1.00';
            trigger OnValidate()
            begin
                "Qty. to Produce" := Quantity - "Quantity Produced";
            end;
        }
        field(27003107; "Sub Assembly Description"; Text[30])
        {
            DataClassification = CustomerContent;
            Description = 'QC1.00';
        }
        field(27003108; "Spec Version Code"; Code[20])
        {
            DataClassification = CustomerContent;
            Description = 'QC1.00';
        }
        field(27003109; "Quantity Sent to Quality"; Decimal)
        {
            DataClassification = CustomerContent;
            Description = 'QC1.00';
        }
        field(27003110; "Quantity Accepted"; Decimal)
        {
            Description = 'QC1.00';
            FieldClass = FlowField;
            Editable = false;
            CalcFormula = Sum("Quality Ledger Entry".Quantity WHERE("Source Type" = FILTER(WIP), "Order No." = FIELD("Prod. Order No."), "Order Line No." = FIELD("Routing Reference No."), "Entry Type" = FILTER(Accepted), "Operation No." = FIELD("Operation No.")));
        }
        field(27003111; "Quantity Rejected"; Decimal)
        {
            Description = 'QC1.00';
            FieldClass = FlowField;
            Editable = false;
            CalcFormula = Sum("Quality Ledger Entry".Quantity WHERE("Source Type" = FILTER(WIP), "Order No." = FIELD("Prod. Order No."), "Order Line No." = FIELD("Routing Reference No."), "Entry Type" = FILTER(Reject), "Operation No." = FIELD("Operation No.")));
        }
        field(27003112; "Quantity Rework"; Decimal)
        {
            Description = 'QC1.00';
            FieldClass = FlowField;
            Editable = false;
            CalcFormula = Sum("Quality Ledger Entry"."Remaining Quantity" WHERE("Source Type" = FILTER(WIP), "Order No." = FIELD("Prod. Order No."), "Order Line No." = FIELD("Routing Reference No."), "Entry Type" = FILTER(Rework), "Operation No." = FIELD("Operation No.")));
        }
        field(27003113; "Newly Added Opearation"; Boolean)
        {
            DataClassification = CustomerContent;
            Description = 'QC1.00';
        }
        field(27003114; "Prev. Qty"; Decimal)
        {
            DataClassification = CustomerContent;
            Description = 'QC1.00';
        }
    }

    procedure CreateInprocInspectSheet()
    var
        InspectDataSheet: Codeunit "Inspection Data Sheets";
    begin
        InspectDataSheet.CreateInprocInspectDataSheet(Rec);
    end;

    procedure GetSpecVersion(): Code[20]
    var
        SpecHeader: Record "Specification Header";
    begin
        EXIT(SpecHeader.GetSpecVersion("Spec ID", WORKDATE, TRUE));
    end;

    var
        SubAssembly: Record "Sub Assembly";
        Text33000250: Label 'Quantity To Produce should not be negative.';
        Text33000251: Label 'Quantity To Produce and Quantity Produced is more than Quantity.';
}
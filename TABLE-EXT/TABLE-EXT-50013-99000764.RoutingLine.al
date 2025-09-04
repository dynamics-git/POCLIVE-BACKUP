tableextension 50413 "Routing Line" extends "Routing Line"
{
    fields
    {
        field(27003100; "Sub Assembly"; Code[20])
        {
            DataClassification = CustomerContent;
            Description = 'QC1.00';
            TableRelation = "Sub Assembly";
            trigger OnValidate()
            begin
                IF "Sub Assembly" = '' THEN BEGIN
                    "Sub Assembly UOM Code" := '';
                    "Spec ID" := '';
                    "QC Enabled" := FALSE;
                    "Qty. Produced" := 0;
                END ELSE BEGIN
                    Subassembly.GET("Sub Assembly");
                    "Sub Assembly UOM Code" := Subassembly."Unit of Measure Code";
                    "Spec ID" := Subassembly."Spec ID";
                    "QC Enabled" := Subassembly."QC Enabled";
                    "Sub Assembly Description" := Subassembly.Description;
                END;
            end;
        }
        field(27003101; "Qty. Produced"; Decimal)
        {
            DataClassification = CustomerContent;
            Description = 'QC1.00';
            trigger OnValidate()
            begin
                TESTFIELD("Sub Assembly");
            end;
        }
        field(27003102; "Sub Assembly UOM Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Description = 'QC1.00';
            TableRelation = "Sub Assembly Unit of Measure".Code WHERE("Sub Assembly No." = FIELD("Sub Assembly"));
            trigger OnValidate()
            begin
                TESTFIELD("Sub Assembly");
            end;
        }
        field(27003103; "Spec ID"; Code[20])
        {
            DataClassification = CustomerContent;
            Description = 'QC1.00';
            TableRelation = "Specification Header";
            trigger OnValidate()
            begin
                TESTFIELD("Sub Assembly");
                IF "Spec ID" = '' THEN
                    "QC Enabled" := FALSE;
            end;
        }
        field(27003104; "QC Enabled"; Boolean)
        {
            DataClassification = CustomerContent;
            Description = 'QC1.00';
            trigger OnValidate()
            begin
                TESTFIELD("Sub Assembly");
                TESTFIELD("Spec ID");
            end;
        }
        field(27003105; "Sub Assembly Description"; Text[30])
        {
            DataClassification = CustomerContent;
            Description = 'QC1.00';
        }
        field(27003106; "Hourly Sample"; Boolean)
        {
            DataClassification = CustomerContent;
            Description = 'QC1.00';
        }
    }
    var
        Subassembly: Record "Sub Assembly";
}
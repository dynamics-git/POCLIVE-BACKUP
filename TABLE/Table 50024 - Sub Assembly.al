table 50424 "Sub Assembly"
{
    // version QC1.00

    //  Software Technologies
    // -----------------------------------------
    // Project : Quality Control Addon
    // QC1.00.00
    // No. Sign          Dev     Date            Description
    // --------------------------------------------------------------------------
    // 01  QC1.00.00     GB   07-20-09  New Table

    Caption = 'Sub Assembly';
    LookupPageID = "Sub Assembly List";
    DataClassification = CustomerContent;

    fields
    {
        field(1; "No."; Code[20])
        {
            Caption = 'No.';
        }
        field(2; Description; Text[30])
        {
            Caption = 'Description';

            trigger OnValidate();
            begin
                "Search Name" := Description;
            end;
        }
        field(3; "Search Name"; Code[20])
        {
            Caption = 'Search Name';
        }
        field(4; "Spec ID"; Code[20])
        {
            Caption = 'Spec ID';
            TableRelation = "Specification Header";
        }
        field(5; "QC Enabled"; Boolean)
        {
            Caption = 'QC Enabled';
        }
        field(6; "Unit of Measure Code"; Code[20])
        {
            Caption = 'Unit of Measure Code';
            TableRelation = "Sub Assembly Unit of Measure".Code WHERE("Sub Assembly No." = FIELD("No."));
        }
        field(7; Inventory; Decimal)
        {
            Caption = 'Inventory';
        }
        field(8; "Qty. on Inspection"; Decimal)
        {
            Caption = 'Qty. on Inspection';
        }
        field(9; "Qty. on Rejection"; Decimal)
        {
            Caption = 'Qty. on Rejection';
        }
        field(10; "Qty. on Rework"; Decimal)
        {
            Caption = 'Qty. on Rework';
        }
        field(11; Block; Boolean)
        {
            Caption = 'Block';
        }
        field(12; "No. Series"; Code[20])
        {
            Caption = 'No. Series';
            TableRelation = "No. Series".Code;
        }
    }

    keys
    {
        key(Key1; "No.")
        {
        }
    }

    fieldgroups
    {
    }

    trigger OnInsert();
    begin
        QualitySetup.GET;
        QualitySetup.TESTFIELD("Sub Assembly Nos.");
        if "No." = '' then begin
            NoSeriesMgt.InitSeries(QualitySetup."Sub Assembly Nos.", xRec."No. Series", 0D, "No.", "No. Series");
        end;
    end;

    var
        NoSeriesMgt: Codeunit NoSeriesManagement;
        QualitySetup: Record "Quality Control Setup";
        SubAssembly: Record "Sub Assembly";

    procedure AssistEdit(): Boolean;
    begin
        QualitySetup.GET;
        QualitySetup.TESTFIELD("Sub Assembly Nos.");
        if NoSeriesMgt.SelectSeries(QualitySetup."Sub Assembly Nos.", xRec."No. Series", "No. Series") then begin
            NoSeriesMgt.SetSeries("No.");
            exit(true);
        end;
    end;
}


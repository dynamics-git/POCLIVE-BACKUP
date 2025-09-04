table 50402 "Sampling Plan Header"
{
    // version QC1.00

    //  Software Technologies
    // -----------------------------------------
    // Project : Quality Control Addon
    // QC1.00.00
    // No. Sign          Dev     Date            Description
    // --------------------------------------------------------------------------
    // 01  QC1.00.00     GB   07-20-09  New Table

    Caption = 'Sampling Plan Header';
    LookupPageID = "Sampling Plan List";
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Code"; Code[20])
        {
            Caption = 'Code';
            NotBlank = true;
        }
        field(2; Description; Text[50])
        {
            Caption = 'Description';
        }
        field(3; "Standard Reference"; Code[20])
        {
            Caption = 'Standard Reference';
        }
        field(4; "AQL Percentage"; Code[20])
        {
            Caption = 'AQL Percentage';
        }
        field(5; Status; Option)
        {
            Caption = 'Status';
            OptionCaption = 'New,Certified,Under Development';
            OptionMembers = New,Certified,"Under Development";

            trigger OnValidate();
            begin
                if Status = Status::"Under Development" then begin
                    case "Sampling Type" of
                        "Sampling Type"::"Fixed Quantity":
                            TESTFIELD("Fixed Quantity");
                        "Sampling Type"::"Percentage Lot":
                            TESTFIELD("Lot Percentage");
                        "Sampling Type"::"Variable Quantity":
                            begin
                                SamplingPlanLine.SETRANGE("Sampling Code", Code);
                                PreviousSampLineSampleSize := 0;
                                if SamplingPlanLine.FIND('-') then begin
                                    repeat
                                        if PreviousSampLineSampleSize > SamplingPlanLine."Sampling Size" then
                                            ERROR(Text000, SamplingPlanLine."Line No.");
                                        PreviousSampLineSampleSize := SamplingPlanLine."Sampling Size";
                                    until SamplingPlanLine.NEXT = 0;
                                end else
                                    ERROR(Text001);
                            end;
                    end;
                end;
            end;
        }
        field(6; "Created Date"; Date)
        {
            Caption = 'Created Date';
        }
        field(7; "Last Modified Date"; Date)
        {
            Caption = 'Last Modified Date';
        }
        field(8; "Sampling Type"; Option)
        {
            Caption = 'Sampling Type';
            OptionCaption = 'Variable Quantity,Fixed Quantity,Percentage Lot,Complete Lot';
            OptionMembers = "Variable Quantity","Fixed Quantity","Percentage Lot","Complete Lot";

            trigger OnValidate();
            begin
                if Status = Status::"Under Development" then
                    FIELDERROR(Status);
            end;
        }
        field(9; "Fixed Quantity"; Integer)
        {
            Caption = 'Fixed Quantity';

            trigger OnValidate();
            begin
                VALIDATE("Sampling Type");
                TESTFIELD("Sampling Type", "Sampling Type"::"Fixed Quantity");
            end;
        }
        field(10; "Lot Percentage"; Decimal)
        {
            Caption = 'Lot Percentage';
            MaxValue = 100;
            MinValue = 0;

            trigger OnValidate();
            begin
                VALIDATE("Sampling Type");
                TESTFIELD("Sampling Type", "Sampling Type"::"Percentage Lot");
            end;
        }
    }

    keys
    {
        key(Key1; "Code")
        {
        }
    }

    fieldgroups
    {
    }

    trigger OnDelete();
    begin
        SamplingPlanLine.SETRANGE("Sampling Code", Code);
        SamplingPlanLine.DELETEALL;
    end;

    trigger OnInsert();
    begin
        "Created Date" := TODAY;
    end;

    trigger OnModify();
    begin
        "Last Modified Date" := TODAY;
    end;

    var
        SamplingPlanLine: Record "Sampling Plan Line";
        PreviousSampLineSampleSize: Integer;
        Text000: Label 'Sample line %1 sample size is less than the previous sample line.';
        Text001: Label 'No sampling plan lines exists.';
}


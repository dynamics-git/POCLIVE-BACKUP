table 50431 "Specification Version"
{
    // version QC1.00

    //  Software Technologies
    // -----------------------------------------
    // Project : Quality Control Addon
    // QC1.00.00
    // No. Sign          Dev     Date            Description
    // --------------------------------------------------------------------------
    // 01  QC1.00.00     GB   07-20-09  New Table

    Caption = 'Specification Version';
    DataCaptionFields = "Specification No.", "Version Code", Description;
    DrillDownPageID = "Specification Version List";
    LookupPageID = "Specification Version List";
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Specification No."; Code[20])
        {
            Caption = 'Specification No.';
            NotBlank = true;
            TableRelation = "Specification Header";
        }
        field(2; "Version Code"; Code[10])
        {
            Caption = 'Version Code';
        }
        field(3; Description; Text[30])
        {
            Caption = 'Description';
        }
        field(7; Status; Option)
        {
            Caption = 'Status';
            OptionCaption = 'New,Ceritified,Under Development';
            OptionMembers = New,Certified,"Under Development";

            trigger OnValidate();
            begin
                if Status = Status::"Under Development" then
                    TestStatus;
            end;
        }
        field(10; "Starting Date"; Date)
        {
            Caption = 'Starting Date';
        }
        field(22; "Last Date Modified"; Date)
        {
            Caption = 'Last Date Modified';
            Editable = false;
        }
        field(50; "No. Series"; Code[10])
        {
            Caption = 'No. Series';
            Editable = false;
            TableRelation = "No. Series";
        }
    }

    keys
    {
        key(Key1; "Specification No.", "Version Code")
        {
        }
        key(Key2; "Specification No.", "Starting Date")
        {
        }
    }

    fieldgroups
    {
    }

    trigger OnDelete();
    var
        SpecLine: Record "Specification Line";
    begin
        SpecLine.SETRANGE("Spec ID", "Specification No.");
        SpecLine.SETRANGE("Version Code", "Version Code");
        SpecLine.DELETEALL(true);
    end;

    trigger OnInsert();
    begin
        SpecHeader.GET("Specification No.");
        if "Version Code" = '' then
            SpecHeader.TESTFIELD("Version Nos.");
        NoSeriesMgt.InitSeries(SpecHeader."Version Nos.", xRec."No. Series", 0D, "Version Code", "No. Series");
    end;

    trigger OnModify();
    begin
        "Last Date Modified" := TODAY;
    end;

    var
        SpecHeader: Record "Specification Header";
        SpecVersion: Record "Specification Version";
        NoSeriesMgt: Codeunit NoSeriesManagement;
        SpecIndent: Codeunit "Spec Line-Indent-1";
        Text000: Label 'No Specification Lines exists.';

    procedure AssistEdit(OldSpecVersion: Record "Specification Version"): Boolean;
    begin
        with SpecVersion do begin
            SpecVersion := Rec;
            SpecHeader.GET("Specification No.");
            SpecHeader.TESTFIELD("Version Nos.");
            if NoSeriesMgt.SelectSeries(SpecHeader."Version Nos.", OldSpecVersion."No. Series", "No. Series") then begin
                NoSeriesMgt.SetSeries("Version Code");
                Rec := SpecVersion;
                exit(true);
            end;
        end;
    end;

    procedure TestStatus();
    var
        SpecLine2: Record "Specification Line";
        SpecIndent: Codeunit "Spec Line-Indent-1";
        InspectGroupCode: Code[20];
        SamplingPlanCode: Code[20];
        EndCheck: Boolean;
        BeginCheck: Boolean;
    begin
        SpecIndent.ChangeStatus;
        SpecIndent.IndentSpecVersion(Rec);
        SpecLine2.SETRANGE("Spec ID", "Specification No.");
        if SpecLine2.FIND('-') then begin
            SpecLine2.TESTFIELD("Character Type", SpecLine2."Character Type"::"Begin");
            repeat
                if BeginCheck then begin
                    BeginCheck := false;
                    SpecLine2.TESTFIELD("Character Type", SpecLine2."Character Type"::Standard);
                end;

                if EndCheck then begin
                    EndCheck := false;
                    SpecLine2.TESTFIELD("Character Type", SpecLine2."Character Type"::"Begin");
                end;

                if SpecLine2."Character Type" = SpecLine2."Character Type"::"Begin" then begin
                    BeginCheck := true;
                    SpecLine2.TESTFIELD("Sampling Code");
                    SpecLine2.TESTFIELD("Inspection Group Code");
                    SamplingPlanCode := SpecLine2."Sampling Code";
                    InspectGroupCode := SpecLine2."Inspection Group Code"
                end else begin
                    if SpecLine2."Character Type" = SpecLine2."Character Type"::"End" then
                        EndCheck := true;
                    SpecLine2."Sampling Code" := SamplingPlanCode;
                    SpecLine2."Inspection Group Code" := InspectGroupCode;
                    SpecLine2.MODIFY;
                end;
            until SpecLine2.NEXT = 0
        end else
            ERROR(Text000);
    end;
}


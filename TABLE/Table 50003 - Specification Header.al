table 50403 "Specification Header"
{
    //IBIZCS-MY
    //REV-0001 Status Checking is removed as per KH suggesion
    //IBIZCS-MY
    Caption = 'Specification Header';
    DataCaptionFields = "Spec ID", Description;
    LookupPageID = "Specification List";
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Spec ID"; Code[20])
        {
            Caption = 'Spec ID';
            NotBlank = false;
        }
        field(2; Description; Text[50])
        {
            Caption = 'Description';
        }
        field(3; "No. Series"; Code[20])
        {
            Caption = 'No. Series';
        }
        field(4; Attachment; BLOB)
        {
            Caption = 'Attachment';
        }
        field(5; "File Extension"; Text[50])
        {
            Caption = 'File Extension';
        }
        field(6; Comment; Boolean)
        {
            CalcFormula = Exist("Quality Comment Line" WHERE(Type = CONST(Specification),
                                                              "No." = FIELD("Spec ID")));
            Caption = 'Comment';
            FieldClass = FlowField;
        }
        field(7; Status; Option)
        {
            Caption = 'Status';
            OptionCaption = 'New,Certified,Under Development';
            OptionMembers = New,Certified,"Under Development";

            trigger OnValidate();
            begin
                if Status = Status::Certified then
                    TestStatus;
            end;
        }
        field(8; "Sampling Plan"; Code[20])
        {
            Caption = 'Sampling Plan';
            TableRelation = "Sampling Plan Header";
        }
        field(50; "Version Nos."; Code[10])
        {
            Caption = 'Version Nos.';
            TableRelation = "No. Series";
        }
        field(70325; Calibration; Boolean)
        {
        }

        //TMY / AYAN / 191224 / adding source type
        field(70326; "WIP Source Type"; Option)
        {
            Caption = 'Type';
            // OptionMembers = "In Bound",WIP,Calibration,"Out Bound","Production";
            OptionMembers = " ","Production","WIP";
        }
    }

    keys
    {
        key(Key1; "Spec ID")
        {
        }
    }

    fieldgroups
    {
    }

    trigger OnDelete();
    begin
        InspectDataHeader.SETRANGE("Spec ID", "Spec ID");
        if InspectDataHeader.FIND('-') then
            ERROR(Text015, "Spec ID");
        PurchLine.SETRANGE("Spec ID", "Spec ID");
        if PurchLine.FIND('-') then
            ERROR(Text016, "Spec ID");
        Item.SETRANGE("Spec ID", "Spec ID");
        Item.MODIFYALL("Spec ID", '');
        SpecLine.SETRANGE("Spec ID", "Spec ID");
        SpecLine.DELETEALL;
    end;

    trigger OnInsert();
    begin
        QualitySetup.GET;
        QualitySetup.TESTFIELD("Specification Nos.");
        if "Spec ID" = '' then begin
            NoSeriesMgt.InitSeries(QualitySetup."Specification Nos.", xRec."No. Series", 0D, "Spec ID", "No. Series");
        end;
    end;

    var
        NoSeriesMgt: Codeunit NoSeriesManagement;
        QualitySetup: Record "Quality Control Setup";
        Spec: Record "Specification Header";
        SpecLine: Record "Specification Line";
        PurchLine: Record "Purchase Line";
        InspectDataHeader: Record "Inspection Datasheet Header";
        Item: Record Item;
        Text002: Label 'The attachment is empty.';
        Text003: Label 'Attachment is already in use on this machine.';
        Text004: Label 'When you have saved your document, click Yes to import the document.';
        Text005: Label 'Export Attachment';
        Text006: Label 'Import Attachment';
        Text007: Label 'All Files (*.*)|*.*';
        Text008: Label 'Error during copying file.';
        Text009: Label 'Do you want to remove %1?';
        Text010: Label 'External file could not be removed.';
        Text012: Label '\Doc';
        Text013: Label 'Only Microsoft Word documents can be printed.';
        Text014: Label 'Only Microsoft Word documents can be faxed.';
        "--AS--": Integer;
        DefaultFileName: Text[250];
        Text015: Label 'You can not delete Specification %1 as Inspection Data Sheet exist.';
        Text016: Label 'You can not delete Specification %1 as Purchase Line exist.';
        Text017: Label 'No specification lines exist.';

    procedure AssistEdit(OldSpec: Record "Specification Header"): Boolean;
    begin
        with Spec do begin
            Spec := Rec;
            QualitySetup.GET;
            QualitySetup.TESTFIELD("Specification Nos.");
            if NoSeriesMgt.SelectSeries(QualitySetup."Specification Nos.", OldSpec."No. Series", "No. Series") then begin
                QualitySetup.GET;
                QualitySetup.TESTFIELD("Specification Nos.");
                NoSeriesMgt.SetSeries("Spec ID");
                Rec := Spec;
                exit(true);
            end;
        end;
    end;

    procedure TestStatus();
    var
        SpecLine2: Record "Specification Line";
        SpecIndent: Codeunit "Spec Line-Indent-1";
        SamplinPlan: Record "Sampling Plan Header";
        InspectGroupCode: Code[20];
        SamplingPlanCode: Code[20];
        EndCheck: Boolean;
        BeginCheck: Boolean;
    begin
        SpecIndent.ChangeStatus;
        SpecIndent.RUN(Rec);
        SpecLine2.SETRANGE("Spec ID", "Spec ID");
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
                    if SamplinPlan.GET(SamplingPlanCode) then begin
                        SamplinPlan.TESTFIELD(SamplinPlan.Status, SamplinPlan.Status::"Under Development");
                    end;
                end;
            until SpecLine2.NEXT = 0
        end else
            ERROR(Text017);
    end;

    procedure CopyAssay();
    var
        AssayHeader: Record "Assay Header";
        AssayLine: Record "Assay Line";
        SpecLine: Record "Specification Line";
        SpecLineNo: Integer;
    begin
        TESTFIELD("Spec ID");
        SpecLine.SETRANGE("Spec ID", "Spec ID");
        if SpecLine.FIND('+') then
            SpecLineNo := SpecLine."Line No." + 10000
        else
            SpecLineNo := 10000;
        if PAGE.RUNMODAL(0, AssayHeader) = ACTION::LookupOK then begin
            //AssayHeader.TESTFIELD(Status, AssayHeader.Status::"Under Development"); //REV-0001
            AssayLine.SETRANGE("Assay No.", AssayHeader."No.");
            if AssayLine.FIND('-') then begin
                SpecLine.INIT;
                SpecLine."Spec ID" := "Spec ID";
                SpecLine."Line No." := SpecLineNo;
                SpecLine."Character Type" := SpecLine."Character Type"::"Begin";
                SpecLine."Sampling Code" := AssayHeader."Sampling Plan Code";
                SpecLine."Inspection Group Code" := AssayHeader."Inspection Group Code";
                SpecLine.Description := AssayHeader.Description;
                SpecLine.INSERT;
                repeat
                    SpecLine.INIT;
                    SpecLineNo := SpecLineNo + 10000;
                    SpecLine."Spec ID" := "Spec ID";
                    SpecLine."Line No." := SpecLineNo;
                    SpecLine."Character Code" := AssayLine."Character Code";
                    SpecLine."Inspection Group Code" := AssayHeader."Inspection Group Code";
                    SpecLine.Description := AssayLine.Description;
                    SpecLine."Sampling Code" := AssayHeader."Sampling Plan Code";
                    SpecLine."Normal Value (Num)" := AssayLine."Normal Value (Num)";
                    SpecLine."Min. Value (Num)" := AssayLine."Min. Value (Num)";
                    SpecLine."Max. Value (Num)" := AssayLine."Max. Value (Num)";
                    SpecLine."Normal Value (Char)" := AssayLine."Normal Value (Char)";
                    SpecLine."Min. Value (Char)" := AssayLine."Min. Value (Char)";
                    SpecLine."Max. Value (Char)" := AssayLine."Max. Value (Char)";
                    SpecLine."Unit of Measure Code" := AssayLine."Unit of Measure Code";
                    SpecLine.Qualitative := AssayLine.Qualitative;
                    SpecLine."Character Type" := SpecLine."Character Type"::Standard;
                    SpecLine.INSERT;
                until AssayLine.NEXT = 0;

                SpecLine.INIT;
                SpecLine."Spec ID" := "Spec ID";
                SpecLine."Line No." := SpecLineNo + 10000;
                SpecLine."Character Type" := SpecLine."Character Type"::"End";
                SpecLine.Description := AssayHeader.Description;
                SpecLine.INSERT;
            end;
        end;
    end;

    procedure GetSpecVersion(SpecHeaderNo: Code[20]; Date: Date; OnlyCertified: Boolean): Code[10];
    var
        SpecVersion: Record "Specification Version";
    begin
        SpecVersion.SETCURRENTKEY("Specification No.", "Starting Date");
        SpecVersion.SETRANGE("Specification No.", SpecHeaderNo);
        SpecVersion.SETFILTER("Starting Date", '%1|..%2', 0D, Date);
        if OnlyCertified then
            SpecVersion.SETRANGE(Status, SpecVersion.Status::"Under Development");
        if not SpecVersion.FIND('+') then
            CLEAR(SpecVersion);

        exit(SpecVersion."Version Code");
    end;
}


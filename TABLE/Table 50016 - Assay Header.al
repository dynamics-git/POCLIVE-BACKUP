table 50416 "Assay Header"
{
    // version QC1.00

    //  Software Technologies
    // -----------------------------------------
    // Project : Quality Control Addon
    // QC1.00.00
    // No. Sign          Dev     Date            Description
    // --------------------------------------------------------------------------
    // 01   QC1.00.00    GB   07-20-09  New Table

    Caption = 'Assay Header';
    LookupPageID = "Assay List";
    DataClassification = CustomerContent;

    fields
    {
        field(1; "No."; Code[20])
        {
            Caption = 'No.';

            trigger OnValidate();
            begin
                if "No." <> xRec."No." then begin
                    QCSetup.GET;
                    NoSeriesMgt.TestManual(QCSetup."Assay Nos.");
                end;
            end;
        }
        field(2; Description; Text[30])
        {
            Caption = 'Description';
        }
        field(3; "Sampling Plan Code"; Code[20])
        {
            Caption = 'Sampling Plan Code';
            TableRelation = "Sampling Plan Header";
        }
        field(4; "Inspection Group Code"; Code[20])
        {
            Caption = 'Inspection Group Code';
            TableRelation = "Inspection Group";
        }
        field(5; Status; Option)
        {
            Caption = 'Status';
            OptionCaption = 'New,Certified,Under Development';
            OptionMembers = New,Certified,"Under Development";

            trigger OnValidate();
            begin
                if Status = Status::"Under Development" then begin
                    TESTFIELD(Description);
                    TESTFIELD("Sampling Plan Code");
                    TESTFIELD("Inspection Group Code");
                end;
            end;
        }
        field(6; "No. Series"; Code[10])
        {
            Caption = 'No. Series';
        }
        field(10; Comment; Boolean)
        {
            CalcFormula = Exist("Quality Comment Line" WHERE(Type = CONST(Assay),
                                                              "No." = FIELD("No.")));
            Caption = 'Comment';
            FieldClass = FlowField;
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

    trigger OnDelete();
    begin
        AssayLine.SETRANGE("Assay No.", "No.");
        AssayLine.DELETEALL;
    end;

    trigger OnInsert();
    begin
        QCSetup.GET;
        QCSetup.TESTFIELD("Assay Nos.");
        if "No." = '' then begin
            NoSeriesMgt.InitSeries(QCSetup."Assay Nos.", xRec."No. Series", 0D, "No.", "No. Series");
        end;
    end;

    var
        QCSetup: Record "Quality Control Setup";
        AssayHeader: Record "Assay Header";
        NoSeriesMgt: Codeunit NoSeriesManagement;
        AssayLine: Record "Assay Line";

    procedure AssistEdit(oldAssayNo: Record "Assay Header"): Boolean;
    begin
        with AssayHeader do begin
            AssayHeader := Rec;
            QCSetup.GET;
            QCSetup.TESTFIELD("Assay Nos.");
            if NoSeriesMgt.SelectSeries(QCSetup."Assay Nos.", oldAssayNo."No. Series", "No. Series") then begin
                QCSetup.GET;
                QCSetup.TESTFIELD("Assay Nos.");
                NoSeriesMgt.SetSeries("No.");
                Rec := AssayHeader;
                exit(true);
            end;
        end;
    end;
}


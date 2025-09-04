table 50202 "Job Plan Header"
{
    Caption = 'Job Plan Header';
    DataClassification = ToBeClassified;
    LookupPageId = "Job Plans";

    fields
    {
        field(1; "Job Plan No."; Code[20])
        {
            Caption = 'Job Plan No.';
            DataClassification = ToBeClassified;

            trigger OnValidate()
            begin
                if "Job Plan No." <> xRec."Job Plan No." then begin
                    JobSetup.get();
                    JobSetup.TestField("Job Plan Nos.");
                    NoSeriesMgt.TestManual(JobSetup."Job Plan Nos.");
                    "No.Series":='';
                end;
            end;
        }
        field(2; Description; Text[100])
        {
            Caption = 'Description';
            DataClassification = ToBeClassified;

            trigger OnValidate()
            var
                JobLineRec: Record "Job Plan Line";
            begin
                JobLineRec.SetRange("Job Plan No.", "Job Plan No.");
                JobLineRec.SetRange("Line No.", 0);
                if JobLineRec.FindFirst()then begin
                    JobLineRec.Description:=Description;
                    JobLineRec.Modify();
                end;
            end;
        }
        field(3; "Duration"; Duration)
        {
            Caption = 'Duration';
            FieldClass = FlowField;
            CalcFormula = sum("Job Plan Line".Duration where("Job Plan No."=field("Job Plan No.")));
        }
        field(4; "No.Series"; Code[20])
        {
            Caption = 'No.Series';
            DataClassification = ToBeClassified;
        }
    }
    keys
    {
        key(PK; "Job Plan No.")
        {
            Clustered = true;
        }
    }
    var JobSetup: Record "Jobs Setup";
    NoSeriesMgt: Codeunit NoSeriesManagement;
    procedure AssistEdit(OldJobPlanHeader: Record "Job Plan Header"): Boolean var
        IsHandled: Boolean;
    begin
        JobSetup.Get();
        JobSetup.TESTFIELD("Job Plan Nos.");
        if NoSeriesMgt.SelectSeries(JobSetup."Job Plan Nos.", OldJobPlanHeader."No.Series", "No.Series")then begin
            NoSeriesMgt.SetSeries("Job Plan No.");
            exit(true);
        end;
    end;
    trigger OnInsert()
    var
        JobLineRec: Record "Job Plan Line";
    begin
        JobLineRec.Init();
        JobLineRec."Job Plan No.":="Job Plan No.";
        JobLineRec.Insert();
        JobLineRec."Task No.":="Job Plan No.";
        JobLineRec.Modify();
    end;
}

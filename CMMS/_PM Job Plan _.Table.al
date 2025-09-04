table 50209 "PM Job Plan "
{
    Caption = 'PM Job Plan ';
    DataClassification = ToBeClassified;

    fields
    {
        field(1; "PM No."; Code[20])
        {
            Caption = 'PM No.';
            DataClassification = ToBeClassified;
        }
        field(2; "Job Plan No."; Code[20])
        {
            Caption = 'Job Plan No.';
            DataClassification = ToBeClassified;
            TableRelation = "Job Plan Header";

            trigger OnValidate()
            var
                JobPlanRec: Record "Job Plan Header";
            begin
                JobPlanRec.Get("Job Plan No.");
                "Job Plan Desc":=JobPlanRec.Description;
            end;
        }
        field(3; "Job Plan Desc"; Text[100])
        {
            Caption = 'Job Plan Desc';
            DataClassification = ToBeClassified;
        }
        field(4; "Sequence No."; Integer)
        {
            Caption = 'Sequence No.';
            DataClassification = ToBeClassified;
        }
    }
    keys
    {
        key(PK; "PM No.", "Job Plan No.", "Sequence No.")
        {
            Clustered = true;
        }
    }
}

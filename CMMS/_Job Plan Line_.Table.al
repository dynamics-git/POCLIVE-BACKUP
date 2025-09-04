table 50203 "Job Plan Line"
{
    Caption = 'Job Plan Line';
    DataClassification = ToBeClassified;

    fields
    {
        field(1; "Job Plan No."; Code[20])
        {
            Caption = 'Document No.';
            DataClassification = ToBeClassified;
        }
        field(2; "Line No."; Integer)
        {
            Caption = 'Line No.';
            DataClassification = ToBeClassified;
        }
        field(3; "Task No."; Code[20])
        {
            Caption = 'Task No.';
            DataClassification = ToBeClassified;
        }
        field(4; Description; Text[100])
        {
            Caption = 'Description';
            DataClassification = ToBeClassified;
        }
        field(5; "Sequence No."; Integer)
        {
            Caption = 'Sequence No.';
            DataClassification = ToBeClassified;
        }
        field(6; "Duration"; Duration)
        {
            Caption = 'Duration';
            DataClassification = ToBeClassified;
        }
    }
    keys
    {
        key(PK; "Job Plan No.", "Line No.")
        {
            Clustered = true;
        }
    }
}

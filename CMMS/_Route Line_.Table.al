table 50206 "Route Line"
{
    Caption = 'Route Line';
    DataClassification = ToBeClassified;

    fields
    {
        field(1; "Equipment No."; Code[20])
        {
            Caption = 'Equipment No.';
            DataClassification = ToBeClassified;
            TableRelation = "Fixed Asset" where(Equipment=filter(<>false));

            trigger OnValidate()
            var
                FARec: Record "Fixed Asset";
            begin
                FARec.Get("Equipment No.");
                "Equipment Description":=FARec.Description;
            end;
        }
        field(2; "Job Plan No."; Code[20])
        {
            Caption = 'Job Plan No.';
            DataClassification = ToBeClassified;
            TableRelation = "Job Plan Header";
        }
        field(3; "Equipment Description"; Text[100])
        {
            Caption = 'Equipment Description';
            DataClassification = ToBeClassified;
        }
        field(4; Sequence; Integer)
        {
            Caption = 'Sequence';
            DataClassification = ToBeClassified;
        }
        field(5; "Remarks"; Text[100])
        {
            Caption = 'Remarks';
            DataClassification = ToBeClassified;
        }
        field(6; "Route No."; Code[20])
        {
            Caption = 'Route No.';
            DataClassification = ToBeClassified;
        }
    }
    keys
    {
        key(PK; "Route No.", "Equipment No.", "Job Plan No.")
        {
            Clustered = true;
        }
    }
}

table 50011 "BOM Structure"
{
    Caption = 'BOM Structure';
    DataClassification = ToBeClassified;

    fields
    {
        field(1; "Code"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Code';
        }
        field(2; Description; Text[250])
        {
            DataClassification = CustomerContent;
            Caption = 'Description';
        }
        field(3; Certified; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Certified';
        }
        field(4; "Plant No."; Code[20])
        {
            DataClassification = ToBeClassified;
            Caption = 'Plant No.';
        }

    }
    keys
    {
        key(PK; "Code")
        {
            Clustered = true;
        }
    }
}

table 50069 "Project Element"
{
    Caption = 'Project Element';
    DataClassification = ToBeClassified;
    LookupPageId = "Project Element";

    fields
    {
        field(1; "Code"; Code[10])
        {
            Caption = 'Code';
        }
        field(2; Description; Text[100])
        {
            Caption = 'Description';
        }
        field(3; "% Value"; Integer)
        {
            Caption = '% Value';
        }
        field(4; "Rate Per MT"; Decimal)
        {
            Caption = 'Rate Per MT';
        }
    }
    keys
    {
        key(PK; "Code")
        {
            Clustered = true;
        }
    }
    fieldgroups
    {
        fieldgroup(Brick; code, Description, "% Value", "Rate Per MT")
        { }
    }
}

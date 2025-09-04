table 54001 "POC Other Comments Table"
{
    DataClassification = ToBeClassified;

    fields
    {
        field(1; "Document type"; Enum "Sales Document Type")
        {
            DataClassification = ToBeClassified;
        }
        field(2; "No."; code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(3; "Other Comment No"; Code[20])
        {
            Caption = 'Other Comment No';
        }
        field(4; "Line No"; Integer)
        {
            Caption = 'Line No';
        }
        field(5; "Detail"; Text[100])
        {
            Caption = 'Detail';
        }
        field(6; "Detail Value"; Text[100])
        {
            Caption = 'Detail Value';
        }
        field(7; "User ID"; code[20])
        {
            DataClassification = ToBeClassified;
        }
    }
    keys
    {
        key(Key1; "Document type", "No.", "Line No")
        {
            Clustered = true;
        }
    }
    trigger OnInsert()
    begin

    end;

    var

}



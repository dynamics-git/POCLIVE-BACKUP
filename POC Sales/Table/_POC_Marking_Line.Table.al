//TMY-ashik-1/7/2025
table 60301 "POC Marking Line"
{
    DataClassification = CustomerContent;
    fields
    {

        field(1; "Document Type"; Enum "Sales Document Type")
        {
            Caption = 'Document Type';
        }
        field(2; "No."; Code[20])
        {
            Caption = 'No.';
        }
        field(3; "Line No."; Integer)
        {
            Caption = 'Line No';
        }
        field(4; "Detail"; Text[100])
        {
            Caption = 'Detail';
        }
        field(5; "Value"; Text[100])
        {
            Caption = 'Detail Value';
        }
        field(6; Date; Date)
        {
            Caption = 'Date';
        }
        field(7; "User ID"; Code[50])
        {
            Caption = 'User ID';
        }
        field(8; "Marking No."; Code[20])
        {
            Caption = 'Marking No.';
        }
        field(9; "QC Marking"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(10; "Sales Marking"; Boolean)
        {
            DataClassification = ToBeClassified;
        }


    }
    keys
    {
        key(Key1; "Document Type", "No.", "Line No.")
        {
            Clustered = true;
        }
    }
}

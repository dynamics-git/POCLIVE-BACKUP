table 50145 "Selected Prod Calloffs"
{
    Caption = 'Selected Prod Calloffs';
    DataClassification = ToBeClassified;


    fields
    {
        field(1; "Call-off ID"; Code[20])
        {
            Caption = 'Call-off ID';
        }
        field(86; "Prod. Order No."; Code[20])
        {
            DataClassification = ToBeClassified;
            Caption = 'Prod. Order No.';
        }

    }
    keys
    {
        key(PK; "Call-off ID", "Prod. Order No.")
        {
            Clustered = true;
        }

    }

}

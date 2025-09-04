table 50253 "Port_POC-Log_Shp"
{
    Caption = 'Port';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Code"; Code[20])
        {
            Caption = 'Code';
        }
        field(2; Description; Text[50])
        {
            Caption = 'Description';
        }
        field(3; Country; Code[20])
        {
            Caption = 'Country';
            // TableRelation = "Country/Region".Code;
            // ValidateTableRelation = false;
        }
        field(4; Region; Code[20])
        {
            Caption = 'Region';
        }
        field(5; "Weighbrifdge Charges"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(6; "VGM Charges"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(7; "Currency Code"; Code[10])
        {
            DataClassification = ToBeClassified;
            TableRelation = Currency.Code;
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

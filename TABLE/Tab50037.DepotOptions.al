table 50037 "Depot Options"
{
    Caption = 'Depot Options';
    DataClassification = ToBeClassified;

    fields
    {
        field(1; Depot; Code[30])
        {
            Caption = 'Depot';
        }
        field(2; "Charges"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(3; "Currency Code"; Code[10])
        {
            DataClassification = ToBeClassified;
            TableRelation = Currency.Code;
        }
        field(4; "Depot Location"; Code[10])
        {
            DataClassification = ToBeClassified;
            TableRelation = "Port_POC-Log_Shp".Code;
        }
    }
    keys
    {
        key(PK; Depot)
        {
            Clustered = true;
        }
    }
}

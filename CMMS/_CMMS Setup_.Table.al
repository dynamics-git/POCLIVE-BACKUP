table 50207 "CMMS Setup"
{
    Caption = 'CMMS Setup';
    DataClassification = ToBeClassified;

    fields
    {
        field(1; "Primary Key"; Integer)
        {
        }
        field(2; "Route Nos."; Code[20])
        {
            Caption = 'Route Nos.';
            DataClassification = ToBeClassified;
            TableRelation = "No. Series";
        }
        field(3; "Preventive Maintenance Nos."; Code[20])
        {
            Caption = 'Preventive Maintenance Nos.';
            DataClassification = ToBeClassified;
            TableRelation = "No. Series";
        }
        field(4; "Work Order Nos."; Code[20])
        {
            Caption = 'Work Order Nos.';
            DataClassification = ToBeClassified;
            TableRelation = "No. Series";
        }
    }
    keys
    {
        key(PK; "Primary Key")
        {
            Clustered = true;
        }
    }
}

table 50039 "Forwarding agent"
{
    Caption = 'Forwarding agent';
    DataClassification = ToBeClassified;

    fields
    {
        field(1; "Currency Code"; Code[10])
        {
            Caption = 'Currency Code';
            TableRelation = Currency.Code;
        }
        field(2; "Forwarding Agent"; Code[100])
        {
            Caption = 'Forwarding Agent';
            TableRelation = Vendor."No.";

            trigger OnValidate()
            var
                vendor: Record Vendor;
            begin
                vendor.Reset();
                vendor.SetRange("No.", "Forwarding Agent");
                if vendor.FindFirst() then
                    "Forwarding Agent" := vendor.Name;
            end;
        }
        field(3; Charges; Decimal)
        {
            Caption = 'Charges';
        }
        field(4; "VGM Charges"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(7; "VGM Currency Code"; code[20])
        {
            DataClassification = ToBeClassified;
            TableRelation = Currency.Code;
        }
        field(5; "Weighbridge Charges"; Decimal)
        {
            DataClassification = ToBeClassified;

        }
        field(6; "Weighbridge Currency Code"; code[20])
        {
            DataClassification = ToBeClassified;
            TableRelation = Currency.Code;
        }
        field(9; "Port of Loading"; Code[20])
        {
            DataClassification = ToBeClassified;
            TableRelation = "Port_POC-Log_Shp".Code;
        }
    }
    keys
    {
        key(PK; "Currency Code","Forwarding Agent","Port of Loading")
        {
            Clustered = true;
        }
    }
}

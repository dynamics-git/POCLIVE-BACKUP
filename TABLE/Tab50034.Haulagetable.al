table 50034 "Haulage table"
{
    Caption = 'Haulage table';
    DataClassification = ToBeClassified;

    fields
    {
        // field(1; ID; Guid)
        // {
        //     Caption = 'ID';
        // }
        field(2; Haulage; Code[20])
        {
            Caption = 'Haulage';
            TableRelation = Vendor."No.";
        }
        field(3; "Port of Loading"; Code[20])
        {
            Caption = 'Port of Loading';
            TableRelation = "Port_POC-Log_Shp".Code;

        }
        field(4; "Depot "; Code[100])
        {
            Caption = 'Depot Location';
            TableRelation = "Port_POC-Log_Shp".Code;
        }

        field(5; "Currency Code"; Code[10])
        {
            Caption = 'Currency Code';
            TableRelation = Currency.Code;
        }
        field(6; Charges; Decimal)
        {
            Caption = 'Charges';
        }
        field(7; "Equipment Type"; Option)
        {
            DataClassification = ToBeClassified;
            OptionMembers = " ","20ft GP","20ft Flexibag","20ft Isotank","20ft Isotank by road","40ft GP","40ft HC","LCL Lorry","LCL Shipment","Air Freight","Unknown","Road Tanker","Chartered Lorry","Bulk Shipment";

        }
    }
    keys
    {
        key(PK; "Port of Loading", Haulage, "Depot ", "Currency Code", "Equipment Type")
        {
            Clustered = true;
        }
    }
    trigger OnInsert()
    var
    begin

    end;
}

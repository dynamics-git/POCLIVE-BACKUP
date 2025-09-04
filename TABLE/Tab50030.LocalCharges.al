table 50041 "Local Charges"
{
    Caption = 'Local Charges';
    LookupPageId = "Local Charges page";
    DrillDownPageId = "Local Charges page";
    fields
    {
        field(10; ID; Guid)
        {

        }
        field(1; Agent; Code[100])
        {
            Caption = 'Agent';
            TableRelation = Vendor."No.";
            DataClassification = ToBeClassified;
            trigger OnValidate()
            var
                Vendor: Record Vendor;
            begin
                Vendor.Reset();
                Vendor.SetRange("No.", Agent);
                if Vendor.FindFirst() then
                    Agent := Vendor.Name;
            end;
        }
        field(2; Carier; Code[100])
        {
            Caption = 'Carier';
            DataClassification = ToBeClassified;
            TableRelation = Vendor."No.";

            trigger OnValidate()
            var
                Vendor: Record Vendor;
            begin
                Vendor.Reset();
                Vendor.SetRange("No.", Carier);
                if Vendor.FindFirst() then
                    Carier := Vendor.Name;
            end;
        }
        field(3; "Port of Loading"; Code[20])
        {
            Caption = 'Port of Loading';
            DataClassification = ToBeClassified;

            TableRelation = "Port_POC-Log_Shp".Code;
        }
        field(4; "Vehicle/Equipment Type"; Option)
        {
            Caption = 'Vehicle/Equipment Type';
            DataClassification = ToBeClassified;

            OptionMembers = " ","20ft GP","20ft Flexibag","20ft Isotank","20ft Isotank by road","40ft GP","40ft HC","LCL Lorry","LCL Shipment","Air Freight","Unknown","Road Tanker","Chartered Lorry","Bulk Shipment";
        }
        field(5; "DG(Yes/No)"; Boolean)
        {
            Caption = 'DG(Yes/No)';
            DataClassification = ToBeClassified;

        }
        field(6; "Currency Code"; Code[10])
        {
            Caption = 'Currency Code';
            DataClassification = ToBeClassified;

            TableRelation = Currency.Code;
        }
        field(7; THC; Decimal)
        {
            DataClassification = ToBeClassified;

        }
        field(8; DOX; Decimal)
        {
            DataClassification = ToBeClassified;

        }
        field(9; Seal; Decimal)
        {
            DataClassification = ToBeClassified;

        }
        field(11; "Telex Charges"; code[30])
        {
            DataClassification = ToBeClassified;
        }
        field(12; "Telex Currency Code"; code[30])
        {
            DataClassification = ToBeClassified;
            TableRelation = Currency.Code;
        }
        field(15; "SEAL Currency Code"; Code[10])
        {
            Caption = 'Currency Code';
            DataClassification = ToBeClassified;

            TableRelation = Currency.Code;
        }
        field(13; "THC Currency Code"; Code[10])
        {
            Caption = 'Currency Code';
            DataClassification = ToBeClassified;

            TableRelation = Currency.Code;
        }
        field(14; "DOX Currency Code"; Code[10])
        {
            Caption = 'Currency Code';
            DataClassification = ToBeClassified;

            TableRelation = Currency.Code;
        }
        field(17; "Telex Charges Applicable"; Boolean)
        {
            DataClassification = ToBeClassified;
        }

    }
    keys
    {
        key(PK; ID)
        {
            Clustered = true;
        }
    }
}

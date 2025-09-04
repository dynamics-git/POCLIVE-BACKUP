// New req add stuffing charges for the Shipment reports // TMY / ADARSH 30-5-25
table 50051 "Stuffing Charges"
{
    DataClassification = ToBeClassified;

    fields
    {
        field(1; "Currency Code"; code[10])
        {
            DataClassification = ToBeClassified;
            TableRelation = Currency.Code;
        }
        field(2; "Stuffer"; code[100])
        {
            TableRelation = Vendor."No.";
            DataClassification = ToBeClassified;
            trigger OnValidate()
            var
                vendor: Record Vendor;
            begin
                vendor.Reset();
                vendor.SetRange("No.", Stuffer);
                if vendor.FindFirst() then
                    Stuffer := vendor.Name;
            end;
        }
        field(4; "Equipment Type"; option)
        {
            DataClassification = ToBeClassified;
            OptionMembers = " ","20ft GP","20ft Flexibag","20ft Isotank","20ft Isotank by road","40ft GP","40ft HC","LCL Lorry","LCL Shipment","Air Freight","Unknown","Road Tanker","Chartered Lorry","Bulk Shipment";

        }
        field(5; "Amount"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
    }

    keys
    {
        key(Key1; "Currency Code",Stuffer,"Equipment Type")
        {
            Clustered = true;
        }
    }


    fieldgroups
    {
        // Add changes to field groups here
    }

    var
        myInt: Integer;
        InspeDataheader: Record "Inspection Datasheet Header";

    trigger OnModify()
    begin

    end;

    trigger OnDelete()
    begin

    end;

    trigger OnRename()
    begin

    end;

}
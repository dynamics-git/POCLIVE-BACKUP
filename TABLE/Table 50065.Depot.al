table 50065 "Depot"
{
    DataClassification = ToBeClassified;

    fields
    {
        field(1; "Booking No."; code[20])
        {
            DataClassification = ToBeClassified;
            // TableRelation = "Inspection Datasheet Header"."No.";
            // NotBlank = true;
        }
        field(2; "Depot"; code[30])
        {
            DataClassification = ToBeClassified;


        }
        field(3; "Line No."; Integer)
        {
            DataClassification = ToBeClassified;
        }
        field(4; "Container No."; code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(5; "Sales Call off"; code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(6; "Charges"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(7; "Depot Location"; code[20])
        {
            DataClassification = ToBeClassified;
            TableRelation = "Port_POC-Log_Shp".Code;
        }
        field(8; "Currency Code"; code[10])
        {
            DataClassification = ToBeClassified;
            TableRelation = Currency.Code;
        }



    }

    keys
    {
        key(Key1; "Booking No.", "Line No.")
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

    trigger OnInsert()
    var
        Depot: Record Depot;
        Depot2: Record Depot;

    begin
        Depot.Reset();
        Depot.SetRange("Booking No.", rec."Booking No.");
        // Addbatch.SetRange();
        if Depot.FindLast() then
            "Line No." := rec."Line No."
        else
            "Line No." := 10000;
        Depot2.Reset();
        Depot2.SetRange("Booking No.", rec."Booking No.");
        if Depot2.FindSet() then
            repeat
                if Depot2."Booking No." = rec."Booking No." then Error('Depot %1 already exists', rec.Depot);
            until Depot2.Next() = 0;
    end;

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
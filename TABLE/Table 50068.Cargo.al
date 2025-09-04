table 50068 "Cargo"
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

        field(9; "Location Code"; code[20])
        {
            DataClassification = ToBeClassified;
            TableRelation = Location.Code;
        }
        field(3; "Cargo Location"; code[20])
        {
            DataClassification = ToBeClassified;
            TableRelation = Bin.Code;
            trigger OnValidate()
            var
                Cargo2: Record Cargo;
            begin
                Cargo2.Reset();
                Cargo2.SetRange("Location Code", rec."Location Code");
                Cargo2.SetRange("Cargo Location", rec."Cargo Location");
                Cargo2.SetRange("Sales Call off", "Sales Call off");
                if Cargo2.FindSet() then
                    // repeat
                    Error('Cargo %1 already exists', rec."Cargo Location");
            end;

        }

        field(4; "Number of Equipments"; Decimal)
        {
            DataClassification = ToBeClassified;
            // TableRelation = "Inspection Datasheet Header"."Item No.";
            // NotBlank = true;
        }
        field(6; "Line No."; Integer)
        {
            DataClassification = ToBeClassified;
        }
        field(7; "Container No."; code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(8; "Sales Call off"; code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(2; "ID"; GUID)
        {
            DataClassification = ToBeClassified;
        }
        field(10; "Bin Code"; code[10])
        {
            DataClassification = ToBeClassified;
            TableRelation = Bin.Code;
        }

    }

    keys
    {
        key(Key1; ID, "Booking No.", "Line No.")
        {
            Clustered = true;
        }
    }


    fieldgroups
    {
    }

    var
        myInt: Integer;
        InspeDataheader: Record "Inspection Datasheet Header";

    trigger OnInsert()
    var
        Cargo: Record Cargo;
        Cargo2: Record Cargo;

    begin
        Cargo.Reset();
        Cargo.SetRange("Booking No.", rec."Booking No.");
        if Cargo.FindLast() then
            "Line No." := rec."Line No."
        else
            "Line No." := 10000;

        // until Cargo2.Next() = 0;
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
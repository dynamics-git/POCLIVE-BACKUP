table 50062 "Other Charges"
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
        field(2; "Other Charges"; Text[50])
        {
            DataClassification = ToBeClassified;

        }
        field(3; "Line No."; Integer)
        {
            DataClassification = ToBeClassified;
        }
        field(6; "Charges"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(7; "Currency Code"; code[10])
        {
            DataClassification = ToBeClassified;
            TableRelation = Currency.Code;
        }
        field(8; "Calc_Unit"; Code[10])
        {
            DataClassification = ToBeClassified;
        }
        field(9; "Call Off ID"; Code[20])
        {
            DataClassification = ToBeClassified;
            TableRelation = "SalesCall-offHdr_POC-Log_Shp"."Call-off ID" WHERE("Booking No." = field("Booking No."));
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
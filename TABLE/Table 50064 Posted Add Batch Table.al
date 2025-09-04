table 50064 "Posted Add Batch No Table"
{
    DataClassification = ToBeClassified;

    fields
    {
        field(50070; "Document No."; code[20])
        {
            DataClassification = ToBeClassified;
            TableRelation = "Inspection Datasheet Header";
            // NotBlank = true;
        }
        field(50076; "Item No."; code[20])
        {
            DataClassification = ToBeClassified;
            // TableRelation = "Inspection Datasheet Header"."Item No.";
            // NotBlank = true;
        }
        field(50071; "Line No."; Integer)
        {
            DataClassification = ToBeClassified;
        }
        field(50072; "Batch Quantity"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(50073; "Batch UOM"; code[10])
        {
            DataClassification = ToBeClassified;
        }
        field(50074; "Inspection No."; code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(50075; "Batch No."; Text[50])
        {
            DataClassification = ToBeClassified;
            // TableRelation = "Inspection Datasheet Header".
        }
        field(50078; "Posted Inspection No."; code[20])
        {
            DataClassification = ToBeClassified;
        }

    }

    keys
    {
        key(Key1; "Document No.", "Line No.")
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

    // trigger OnInsert()
    // var
    //     Addbatch: Record "Add Batch No Table";

    // begin
    //     Addbatch.Reset();
    //     Addbatch.SetRange("Document No.", rec."Document No.");
    //     // Addbatch.SetRange();
    //     if Addbatch.FindLast() then
    //         "Line No." := rec."Line No."
    //     else
    //         "Line No." := 10000;
    // end;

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
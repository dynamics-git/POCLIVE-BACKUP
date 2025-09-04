table 50410 "Vendor Item Quality Approval"
{
    // version QC1.00

    //  Software Technologies
    // -----------------------------------------
    // Project : Quality Control Addon
    // QC1.00.00
    // No. Sign          Dev     Date            Description
    // --------------------------------------------------------------------------
    // 01  QC1.00.00     GB   07-20-09  New Table

    Caption = 'Vendor Item Quality Approval';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Vendor No."; Code[20])
        {
            Caption = 'Vendor No.';
            TableRelation = Vendor;
        }
        field(2; "Item No."; Code[20])
        {
            Caption = 'Item No.';
            TableRelation = Item WHERE("QC Enabled" = CONST(true));
        }
        field(3; "Starting Date"; Date)
        {
            Caption = 'Starting Date';

            trigger OnValidate();
            begin
                if ("Starting Date" > "Ending Date") and ("Ending Date" <> 0D) then
                    ERROR(Text000, FIELDCAPTION("Starting Date"), FIELDCAPTION("Ending Date"));
            end;
        }
        field(4; "Ending Date"; Date)
        {
            Caption = 'Ending Date';

            trigger OnValidate();
            begin
                VALIDATE("Starting Date");
            end;
        }
        field(5; "Certified Agency"; Text[30])
        {
            Caption = 'Certified Agency';
        }
        field(6; Attachment; BLOB)
        {
            Caption = 'Attachment';
        }
        field(7; "File Extension"; Text[50])
        {
            Caption = 'File Extension';
        }
        field(8; "Spec ID"; Code[20])
        {
            Caption = 'Spec ID';
            TableRelation = "Specification Header";
        }
    }

    keys
    {
        key(Key1; "Vendor No.", "Item No.")
        {
        }
    }

    fieldgroups
    {
    }

    trigger OnInsert();
    begin
        TESTFIELD("Item No.");
    end;

    var
        Text000: Label '%1 cannot be after %2.';
}


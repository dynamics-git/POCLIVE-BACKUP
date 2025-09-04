table 50434 "Quality Supervisor Cue"
{
    // version QC1.00

    //  Software Technologies
    // -----------------------------------------
    // Project : Quality Control Addon
    // QC1.00.00
    // No.  Sign         Date          Description
    // -----------------------------------------
    // 01  QC1.00.00     GB   07-20-09  New Table

    Caption = 'Quality Supervisor Cue';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Primary Key"; Code[10])
        {
            Caption = 'Primary Key';
        }
        field(2; "Inspection Receipt"; Integer)
        {
            CalcFormula = Count("Inspection Receipt Header" WHERE(Status = FILTER(false)));
            Caption = 'Inspection Receipt';
            Editable = false;
            FieldClass = FlowField;
        }
        field(3; "Posted Inspection Datasheet"; Integer)
        {
            CalcFormula = Count("Posted Inspect DatasheetHeader");
            Caption = 'Posted Inspection Datasheet';
            Editable = false;
            FieldClass = FlowField;
        }
        field(4; "Posted Inspection Receipt"; Integer)
        {
            CalcFormula = Count("Inspection Receipt Header" WHERE(Status = FILTER(true)));
            Caption = 'Posted Inspection Receipt';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5; "Purchase Order - Open"; Integer)
        {
            CalcFormula = Count("Purchase Header" WHERE("Document Type" = FILTER(Order)));
            Caption = 'Purchase Order - Open';
            Editable = false;
            FieldClass = FlowField;
        }
        field(20; "Date Filter"; Date)
        {
            Caption = 'Date Filter';
            Editable = false;
            FieldClass = FlowFilter;
        }
    }

    keys
    {
        key(Key1; "Primary Key")
        {
        }
    }

    fieldgroups
    {
    }
}


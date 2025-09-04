table 50432 "Quality Planner Cue"
{
    // version QC1.00

    //  Software Technologies
    // -----------------------------------------
    // Project : Quality Control Addon
    // QC1.00.00
    // No.  Sign         Date          Description
    // -----------------------------------------
    // 01  QC1.00.00     GB   07-20-09  New Table

    Caption = 'Quality Planner Cue';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Primary Key"; Code[10])
        {
            Caption = 'Primary Key';
        }
        field(2; "Certified Specifications"; Integer)
        {
            CalcFormula = Count("Specification Header" WHERE(Status = FILTER("Under Development")));
            Caption = 'Certified Specifications';
            Editable = false;
            FieldClass = FlowField;
        }
        field(3; "Certified Sampling Plan"; Integer)
        {
            CalcFormula = Count("Sampling Plan Header" WHERE(Status = FILTER("Under Development")));
            Caption = 'Certified Sampling Plan';
            Editable = false;
            FieldClass = FlowField;
        }
        field(4; "Sub Assembly"; Integer)
        {
            CalcFormula = Count("Sub Assembly" WHERE(Block = FILTER(false)));
            Caption = 'Sub Assembly';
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


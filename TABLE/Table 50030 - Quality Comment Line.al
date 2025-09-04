table 50430 "Quality Comment Line"
{
    // version QC1.00

    //  Software Technologies
    // -----------------------------------------
    // Project : Quality Control Addon
    // QC1.00.00
    // No. Sign          Dev     Date            Description
    // --------------------------------------------------------------------------
    // 01  QC1.00.00     GB   07-20-09  New Table
    // 02  QC1.00.00                  Added Type(,Calibration)

    Caption = 'Quality Comment Line';
    DrillDownPageID = "Quality Comment List";
    LookupPageID = "Quality Comment List";
    DataClassification = CustomerContent;

    fields
    {
        field(1; Type; Option)
        {
            Caption = 'Type';
            OptionCaption = 'Inspection Data Sheets,Posted Inspection Data Sheets,Inspection Receipt,Specification,Assay,Calibration';
            OptionMembers = "Inspection Data Sheets","Posted Inspection Data Sheets","Inspection Receipt",Specification,Assay,Calibration;
        }
        field(2; "No."; Code[20])
        {
            Caption = 'No.';
            NotBlank = true;
            TableRelation = IF (Type = CONST("Inspection Data Sheets")) "Inspection Datasheet Header"."No."
            ELSE
            IF (Type = CONST("Posted Inspection Data Sheets")) "Posted Inspect DatasheetHeader"."No."
            ELSE
            IF (Type = CONST("Inspection Receipt")) "Inspection Receipt Header"."No.";
        }
        field(3; "Line No."; Integer)
        {
            Caption = 'Line No.';
        }
        field(4; Date; Date)
        {
            Caption = 'Date';
        }
        field(5; "Code"; Code[10])
        {
            Caption = 'Code';
        }
        field(6; Comment; Text[80])
        {
            Caption = 'Comment';
        }
    }

    keys
    {
        key(Key1; Type, "No.", "Line No.")
        {
        }
    }

    fieldgroups
    {
    }

    procedure SetUpNewLine();
    var
        QualityCommentLine: Record "Quality Comment Line";
    begin
        QualityCommentLine.SETRANGE(Type, Type);
        QualityCommentLine.SETRANGE("No.", "No.");
        if not QualityCommentLine.FIND('-') then
            Date := WORKDATE;
    end;
}


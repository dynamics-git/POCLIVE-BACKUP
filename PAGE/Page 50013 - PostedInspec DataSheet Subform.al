page 50413 "PostedInspec DataSheet Subform"
{
    // version QC1.00

    //  Software Technologies
    // -----------------------------------------
    // Project : Quality Control Addon
    // QC1.00.00
    // No. Sign          Dev     Date            Description
    // --------------------------------------------------------------------------
    // 01  QC1.00.00     GB   07-20-09  New Page.

    Caption = 'Lines';
    Editable = true;
    PageType = ListPart;
    SourceTable = "Posted Inspect Datasheet Line";

    layout
    {
        area(content)
        {
            repeater(Control1000000000)
            {
                IndentationColumn = DescriptionIndent;
                IndentationControls = Description;
                field("Line No."; "Line No.")
                {
                    Editable = false;
                    ApplicationArea = All;
                }
                field("Character Code"; "Character Code")
                {
                    Editable = false;
                    ApplicationArea = All;
                }
                field(Description; Description)
                {
                    Editable = false;
                    ApplicationArea = All;
                }
                field("Sampling Plan Code"; "Sampling Plan Code")
                {
                    Editable = false;
                    ApplicationArea = All;
                }
                field("Unit of Measure Code"; "Unit of Measure Code")
                {
                    Editable = false;
                    ApplicationArea = All;
                }
                field("Normal Value (Num)"; "Normal Value (Num)")
                {
                    Editable = false;
                    ApplicationArea = All;
                }
                field("Min. Value (Num)"; "Min. Value (Num)")
                {
                    Editable = false;
                    ApplicationArea = All;
                }
                field("Max. Value (Num)"; "Max. Value (Num)")
                {
                    Editable = false;
                    ApplicationArea = All;
                }
                field("Actual Value (Num)"; "Actual Value (Num)")
                {
                    ApplicationArea = All;
                }
                field("Normal Value (Text)"; "Normal Value (Text)")
                {
                    Editable = false;
                    ApplicationArea = All;
                }
                field("Min. Value (Text)"; "Min. Value (Text)")
                {
                    Editable = false;
                    ApplicationArea = All;
                }
                field("Max. Value (Text)"; "Max. Value (Text)")
                {
                    Editable = false;
                    ApplicationArea = All;
                }
                field("Actual  Value (Text)"; "Actual  Value (Text)")
                {
                    ApplicationArea = All;
                }
                field(Accept; Accept)
                {
                    ApplicationArea = All;
                }
                field("Reason Code"; "Reason Code")
                {
                    ApplicationArea = All;
                }
                field("Inspection Persons"; "Inspection Persons")
                {
                    ApplicationArea = All;
                }
                field(Remarks; Remarks)
                {
                    ApplicationArea = All;
                }
            }
        }
    }

    actions
    {
    }

    trigger OnAfterGetRecord();
    begin
        DescriptionIndent := 0;
        CharacterCodeOnFormat;
        DescriptionOnFormat;
    end;

    var
        [InDataSet]
        "Character CodeEmphasize": Boolean;
        [InDataSet]
        DescriptionEmphasize: Boolean;
        [InDataSet]
        DescriptionIndent: Integer;

    local procedure CharacterCodeOnFormat();
    begin
        "Character CodeEmphasize" := "Character Type" <> "Character Type"::Standard;
    end;

    local procedure DescriptionOnFormat();
    begin
        DescriptionEmphasize := "Character Type" <> "Character Type"::Standard;
        DescriptionIndent := Indentation;
    end;
}


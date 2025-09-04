page 50419 "Inspection Receipt Subform"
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
    DelayedInsert = true;
    DeleteAllowed = false;
    InsertAllowed = false;
    PageType = ListPart;
    SourceTable = "Inspection Receipt Line";

    layout
    {
        area(content)
        {
            repeater(Control1000000000)
            {
                IndentationColumn = DescriptionIndent;
                IndentationControls = Description;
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
                field("Unit of Measure Code"; "Unit of Measure Code")
                {
                    Editable = false;
                    ApplicationArea = All;
                }
                field("Lot Size - Min"; "Lot Size - Min")
                {
                    Editable = false;
                    ApplicationArea = All;
                }
                field("Lot Size - Max"; "Lot Size - Max")
                {
                    Editable = false;
                    ApplicationArea = All;
                }
                field("Allowable Defects - Max"; "Allowable Defects - Max")
                {
                    Editable = false;
                    ApplicationArea = All;
                }
                field("Total Qty"; "Total Qty")
                {
                    Editable = false;
                    ApplicationArea = All;
                }
                field("Accepted Qty"; "Accepted Qty")
                {
                    Editable = false;
                    ApplicationArea = All;
                }
                field("Rejected Qty"; "Rejected Qty")
                {
                    Editable = false;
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


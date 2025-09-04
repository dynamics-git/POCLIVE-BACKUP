page 50404 "Specification Subform"
{

    AutoSplitKey = true;
    Caption = 'Lines';
    DelayedInsert = true;
    PageType = ListPart;
    SourceTable = "Specification Line";
    ApplicationArea = All;
    UsageCategory = Administration;
    layout
    {
        area(content)
        {
            repeater(Control1000000000)
            {
                IndentationColumn = DescriptionIndent;
                IndentationControls = Description;
                field("Sequence No"; Rec."Sequence No")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Sequence No field.';
                }
                field("Character Code"; "Character Code")
                {
                    Caption = 'Character Code';
                    ApplicationArea = All;
                }
                field("Character Type"; "Character Type")
                {
                    ApplicationArea = All;
                }
                field(Description; Description)
                {
                    Caption = 'Description';
                    ApplicationArea = All;
                }
                field("Inspection Group Code"; "Inspection Group Code")
                {
                    Caption = 'Inspection Group Code';
                    ApplicationArea = All;
                }
                field("Sampling Code"; "Sampling Code")
                {
                    Caption = 'Sampling Code';
                    ApplicationArea = All;
                }
                field("Test Method"; rec."Test Method")
                {
                    ApplicationArea = all;
                    trigger OnValidate()
                    begin
                        if rec."Character Type" = rec."Character Type"::"Begin" then Error('Cannot insert Test Method is Character Type is %1', rec."Character Type");
                        if Rec."Character Type" = rec."Character Type"::"End" then Error('Cannot insert Test Method is Character Type is %1', rec."Character Type");
                    end;
                }
                field("Unit of Measure Code"; "Unit of Measure Code")
                {
                    Caption = 'Unit Of Measure Code';
                    ApplicationArea = All;
                }
                field(Qualitative; Qualitative)
                {
                    ApplicationArea = All;
                }
                field("Normal Value (Num)"; "Normal Value (Num)")
                {
                    Caption = 'Normal Value (Num)';
                    ApplicationArea = All;
                }
                field("Min. Value (Num)"; "Min. Value (Num)")
                {
                    Caption = 'Min. Value (Num)';
                    ApplicationArea = All;
                }
                field("Max. Value (Num)"; "Max. Value (Num)")
                {
                    Caption = 'Max. Value (Num)';
                    ApplicationArea = All;
                }
                field("Normal Value (Char)"; "Normal Value (Char)")
                {
                    Caption = 'Normal Value (Char)';
                    ApplicationArea = All;
                }
                field("Min. Value (Char)"; "Min. Value (Char)")
                {
                    Caption = 'Min. Value (Char)';
                    ApplicationArea = All;
                    Visible = false;
                }
                field("Max. Value (Char)"; "Max. Value (Char)")
                {
                    Caption = 'Max. Value (Char)';
                    ApplicationArea = All;
                    Visible = false;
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


page 50428 "Assay Subform"
{
    // version QC1.00

    //  Software Technologies
    // -----------------------------------------
    // Project : Quality Control Addon
    // QC1.00.00
    // No. Sign          Dev     Date            Description
    // --------------------------------------------------------------------------
    // 01  QC1.00.00     GB   07-20-09  New Page.

    AutoSplitKey = true;
    Caption = 'Lines';
    DelayedInsert = true;
    PageType = ListPart;
    SourceTable = "Assay Line";
    ApplicationArea = All;
    UsageCategory = Administration;

    layout
    {
        area(content)
        {
            repeater(Control1000000000)
            {
                field("Character Code"; "Character Code")
                {
                    ApplicationArea = All;
                }
                field(Description; Description)
                {
                    ApplicationArea = All;
                }
                field("Normal Value (Num)"; "Normal Value (Num)")
                {
                    ApplicationArea = All;
                }
                field("Min. Value (Num)"; "Min. Value (Num)")
                {
                    ApplicationArea = All;
                }
                field("Max. Value (Num)"; "Max. Value (Num)")
                {
                    ApplicationArea = All;
                }
                field("Normal Value (Char)"; "Normal Value (Char)")
                {
                    ApplicationArea = All;
                }
                field("Min. Value (Char)"; "Min. Value (Char)")
                {
                    ApplicationArea = All;
                }
                field("Max. Value (Char)"; "Max. Value (Char)")
                {
                    ApplicationArea = All;
                }
                field("Unit of Measure Code"; "Unit of Measure Code")
                {
                    ApplicationArea = All;
                }
                field(Qualitative; Qualitative)
                {
                    ApplicationArea = All;
                }
            }
        }
    }

    actions
    {
    }
}


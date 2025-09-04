page 50411 "Sampling Line Subform"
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
    SourceTable = "Sampling Plan Line";
    ApplicationArea = all;
    UsageCategory = Administration;

    layout
    {
        area(content)
        {
            repeater(Control1000000000)
            {
                field("Lot Size - Min"; "Lot Size - Min")
                {
                    Editable = false;
                    ApplicationArea = All;
                }
                field("Lot Size - Max"; "Lot Size - Max")
                {
                    ApplicationArea = All;
                }
                field("Sampling Size"; "Sampling Size")
                {
                    ApplicationArea = All;
                }
                field("Allowable Defects - Max"; "Allowable Defects - Max")
                {
                    ApplicationArea = All;
                }
            }
        }
    }

    actions
    {
    }

    var
        SamplePlanline: Record "Sampling Plan Line";
}


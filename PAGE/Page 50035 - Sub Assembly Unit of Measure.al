page 50435 "Sub Assembly Unit of Measure"
{
    // version QC1.00

    //  Software Technologies
    // -----------------------------------------
    // Project : Quality Control Addon
    // QC1.00.00
    // No. Sign          Dev     Date            Description
    // --------------------------------------------------------------------------
    // 01  QC1.00.00     GB   07-20-09  New Page.

    Caption = 'Sub Assembly Unit of Measure';
    PageType = List;
    SourceTable = "Sub Assembly Unit of Measure";
    ApplicationArea = All;
    UsageCategory = Administration;

    layout
    {
        area(content)
        {
            repeater(Control1000000000)
            {
                field("Sub Assembly No."; "Sub Assembly No.")
                {
                    Caption = 'Sub Assembly No.';
                    ApplicationArea = All;
                }
                field("Code"; Code)
                {
                    ApplicationArea = All;
                }
                field("Qty. per Unit of Measure"; "Qty. per Unit of Measure")
                {
                    ApplicationArea = All;
                }
                field(Length; Length)
                {
                    ApplicationArea = All;
                }
                field(Width; Width)
                {
                    ApplicationArea = All;
                }
                field(Height; Height)
                {
                    ApplicationArea = All;
                }
                field(Cubage; Cubage)
                {
                    ApplicationArea = All;
                }
                field(Weight; Weight)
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


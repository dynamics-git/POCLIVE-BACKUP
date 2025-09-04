page 50421 "Posted Inspect. DS Details"
{
    // version QC1.00

    //  Software Technologies
    // -----------------------------------------
    // Project : Quality Control Addon
    // QC1.00.00
    // No. Sign          Dev     Date            Description
    // --------------------------------------------------------------------------
    // 01  QC1.00.00     GB   07-20-09  New Page.

    Caption = 'Posted Inspect. DS Details';
    Editable = false;
    PageType = List;
    SourceTable = "Posted Inspect DatasheetHeader";
    ApplicationArea = All;
    UsageCategory = Administration;

    layout
    {
        area(content)
        {
            repeater(Control1000000000)
            {
                field("No."; "No.")
                {
                    ApplicationArea = All;
                }
                field("Posted By"; "Posted By")
                {
                    ApplicationArea = All;
                }
                field("Posted Date"; "Posted Date")
                {
                    ApplicationArea = All;
                }
                field("Posted Time"; "Posted Time")
                {
                    ApplicationArea = All;
                }
            }
        }
    }

    actions
    {
        area(processing)
        {
            action("&Show")
            {
                Caption = '&Show';
                Image = View;
                Promoted = true;
                PromotedCategory = Process;
                RunObject = Page "Posted Inspection Data Sheet";
                RunPageLink = "No." = FIELD("No.");
                ApplicationArea = All;
            }
        }
    }
}


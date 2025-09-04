page 50442 "Quality Planner Activities"
{
    // version QC1.00

    //  Software Technologies
    // -----------------------------------------
    // Project : Quality Control Addon
    // QC1.00.00
    // No.  Sign         Date          Description
    // -----------------------------------------
    // 01  QC1.00.00     GB   07-20-09  New Page

    Caption = 'Quality Planner Activities';
    PageType = CardPart;
    SourceTable = "Quality Planner Cue";
    ApplicationArea = All;
    UsageCategory = Administration;

    layout
    {
        area(content)
        {
            cuegroup(Certified)
            {
                Caption = 'Certified';
                field("Certified Specifications"; "Certified Specifications")
                {
                    DrillDownPageID = "Specification List";
                    ApplicationArea = All;
                }
                field("Certified Sampling Plan"; "Certified Sampling Plan")
                {
                    DrillDownPageID = "Sampling Plan List";
                    ApplicationArea = All;
                }
                field("Sub Assembly"; "Sub Assembly")
                {
                    DrillDownPageID = "Sub Assembly List";
                    ApplicationArea = All;
                }

                actions
                {
                    action("<Action3>")
                    {
                        Caption = 'New Specification';
                        RunObject = Page Specifications;
                        RunPageMode = Create;
                        ApplicationArea = All;
                    }
                    action("<Action8>")
                    {
                        Caption = 'New Sampling Plan';
                        RunObject = Page "Sampling Plan";
                        RunPageMode = Create;
                        ApplicationArea = All;
                    }
                    action("<Action7>")
                    {
                        Caption = 'New Sub Assembly';
                        RunObject = Page "Sub Assembly Card";
                        ApplicationArea = All;
                    }
                    action(Routing)
                    {
                        Caption = 'Routing';
                        RunObject = Page "Routing List";
                        ApplicationArea = All;
                    }
                    action("<Action1102154001>")
                    {
                        Caption = 'Items';
                        RunObject = Page "Item List";
                        ApplicationArea = All;
                    }
                }
            }
        }
    }

    actions
    {
    }

    trigger OnOpenPage();
    begin
        RESET;
        if not GET then begin
            INIT;
            INSERT;
        end;

        SETFILTER("Date Filter", '>=%1', WORKDATE);
    end;
}


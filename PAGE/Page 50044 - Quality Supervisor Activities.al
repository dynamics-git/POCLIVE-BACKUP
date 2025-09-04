page 50444 "Quality Supervisor Activities"
{
    // version QC1.00

    //  Software Technologies
    // -----------------------------------------
    // Project : Quality Control Addon
    // QC1.00.00
    // No.  Sign         Date          Description
    // -----------------------------------------
    // 01  QC1.00.00     GB   07-20-09  New Page

    Caption = 'Quality Supervisor Activities';
    PageType = CardPart;
    SourceTable = "Quality Supervisor Cue";
    ApplicationArea = All;
    UsageCategory = Administration;

    layout
    {
        area(content)
        {
            cuegroup("For Post")
            {
                Caption = 'For Post';
                field("Inspection Receipt"; "Inspection Receipt")
                {
                    DrillDownPageID = "Inspection Receipt List";
                    ApplicationArea = All;
                }

                actions
                {
                    action("<Action8>")
                    {
                        Caption = 'New Purchase Order';
                        RunObject = Page "Purchase Order";
                        RunPageMode = Create;
                        Visible = false;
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


page 50443 "Quality Inspector Activities"
{
    // version QC1.00

    //  Software Technologies
    // -----------------------------------------
    // Project : Quality Control Addon
    // QC1.00.00
    // No.  Sign         Date          Description
    // -----------------------------------------
    // 01  QC1.00.00     GB   07-20-09  New Page

    Caption = 'Quality Inspector Activities';
    PageType = CardPart;
    SourceTable = "Quality Inspector Cue";
    ApplicationArea = All;
    UsageCategory = Administration;

    layout
    {
        area(content)
        {
            cuegroup("For Release")
            {
                Caption = 'For Release';
                field("Inspection Datasheet - Open"; "Inspection Datasheet - Open")
                {
                    DrillDownPageID = "Inspection Data Sheet List";
                    ApplicationArea = All;
                }

                actions
                {
                    action("<Action3>")
                    {
                        Caption = 'New Inspection Data sheet';
                        RunObject = Page "Inspection Data Sheet";
                        RunPageMode = Create;
                        Visible = false;
                        ApplicationArea = All;
                    }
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
            cuegroup("For Post")
            {
                Caption = 'For Post';
                field("Inspection Datasheet - Release"; "Inspection Datasheet - Release")
                {
                    Caption = 'Inspection Datasheet - Release';
                    DrillDownPageID = "Inspection Data Sheet List";
                    ApplicationArea = All;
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


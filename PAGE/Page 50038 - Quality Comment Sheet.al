page 50438 "Quality Comment Sheet"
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
    Caption = 'Quality Comment Sheet';
    DelayedInsert = true;
    LinksAllowed = false;
    MultipleNewLines = true;
    PageType = List;
    SourceTable = "Quality Comment Line";
    ApplicationArea = All;
    UsageCategory = Administration;

    layout
    {
        area(content)
        {
            repeater(Control1)
            {
                field(Date; Date)
                {
                    ApplicationArea = All;
                }
                field(Comment; Comment)
                {
                    ApplicationArea = All;
                }
                field("Code"; Code)
                {
                    Visible = false;
                    ApplicationArea = All;
                }
            }
        }
    }

    actions
    {
        area(navigation)
        {
            //Caption = '<Action1102154000>';
            group("<Action1102154001>")
            {
                Caption = '&Comment';
                action("<Action1102154002>")
                {
                    Caption = 'List';
                    RunObject = Page "Quality Comment List";
                    RunPageLink = Type = FIELD(Type),
                                  "No." = FIELD("No.");
                    ShortCutKey = 'Shift+Ctrl+L';
                    ApplicationArea = All;
                }
            }
        }
    }

    trigger OnNewRecord(BelowxRec: Boolean);
    begin
        SetUpNewLine;
    end;
}


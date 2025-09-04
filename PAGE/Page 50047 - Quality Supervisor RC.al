page 50447 "Quality Supervisor RC"
{
    // version QC1.00

    //  Software Technologies
    // -----------------------------------------
    // Project : Quality Control Addon
    // QC1.00.00
    // No.  Sign         Date          Description
    // -----------------------------------------
    // 01  QC1.00.00     GB   07-20-09  New Page

    PageType = RoleCenter;
    //ApplicationArea = All;
    //UsageCategory = Administration;

    layout
    {
        area(rolecenter)
        {
            group(Control1102154011)
            {
                part(Control1102154010; "Quality Supervisor Activities")
                {
                    ApplicationArea = All;
                }
                systempart(Control1102154009; Outlook)
                {
                    ApplicationArea = All;
                }
            }
            group(Control1102154008)
            {
                part(Control1102154007; "My Vendors")
                {
                    ApplicationArea = All;
                }
                part(Control1102154000; "My Items")
                {
                    ApplicationArea = All;
                }
                systempart(Control1102154002; MyNotes)
                {
                    ApplicationArea = All;
                }
            }
        }
    }

    actions
    {
        area(reporting)
        {
            action("<Action1102154006>")
            {
                Caption = 'Inspection Receipts';
                RunObject = Report "Inspection Receipt";
                ApplicationArea = All;
            }
            action("<Action1102154014>")
            {
                Caption = 'Inspection Data Sheet';
                RunObject = Report "Inspection Data Sheet";
                ApplicationArea = All;
            }
        }
        area(embedding)
        {
            action("<Action1102154003>")
            {
                Caption = 'Inspection Receipts';
                RunObject = Page "Inspection Receipt List";
                ApplicationArea = All;
            }
        }
        area(sections)
        {
            group("Posted Documents")
            {
                Caption = 'Posted Documents';
                action("<Action1102154004>")
                {
                    Caption = 'Posted Inspection Receipts';
                    RunObject = Page "Posted Inspect. Receipt List";
                    ApplicationArea = All;
                }
                action("<Action1102154005>")
                {
                    Caption = 'Posted Inspection Data Sheets';
                    RunObject = Page "Posted Inspect Data Sheet List";
                    ApplicationArea = All;
                }
            }
        }
    }
}


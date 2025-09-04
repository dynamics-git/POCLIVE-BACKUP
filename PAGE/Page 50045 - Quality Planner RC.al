page 50445 "Quality Planner RC"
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
            group(Control1102154001)
            {
                part(Control1102154015; "Quality Planner Activities")
                {
                    ApplicationArea = All;
                }
                systempart(Control1102154010; Outlook)
                {
                    ApplicationArea = All;
                }
            }
            group(Control1102154011)
            {
                part(Control1102154013; "My Vendors")
                {
                    ApplicationArea = All;
                }
                part(Control1102154012; "My Items")
                {
                    ApplicationArea = All;
                }
                systempart(Control1102154014; MyNotes)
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
            action(Specifications)
            {
                Caption = 'Specifications';
                RunObject = Report Specification;
                ApplicationArea = All;
            }
        }
        area(embedding)
        {
            action("<Action1102154002>")
            {
                Caption = 'Specification';
                RunObject = Page "Specification List";
                ApplicationArea = All;
            }
            action("Sub Assembly")
            {
                Caption = 'Sub Assembly';
                RunObject = Page "Sub Assembly List";
                ApplicationArea = All;
            }
            action("<Action1102154004>")
            {
                Caption = 'Sampling Plan';
                RunObject = Page "Sampling Plan List";
                ApplicationArea = All;
            }
            action("<Action1102154005>")
            {
                Caption = 'Inspection Groups';
                RunObject = Page "Inspection Groups";
                ApplicationArea = All;
            }
            action("<Action1102154006>")
            {
                Caption = 'Characterstics';
                RunObject = Page Characteristics;
                ApplicationArea = All;
            }
            action("<Action1102154007>")
            {
                Caption = 'Quality Reasion Codes';
                RunObject = Page "Quality Reason Codes";
                ApplicationArea = All;
            }
            action("<Action1102154008>")
            {
                Caption = 'Acceptance Levels';
                RunObject = Page "Acceptance Levels";
                ApplicationArea = All;
            }
        }
        area(sections)
        {
        }
        area(processing)
        {
            separator(New)
            {
                Caption = 'New';
                IsHeader = true;
            }
            action("<Action1102154040>")
            {
                Caption = 'Specification';
                RunObject = Page Specifications;
                ApplicationArea = All;
            }
            action("<Action1102154041>")
            {
                Caption = 'Sub Assembly';
                RunObject = Page "Sub Assembly Card";
                ApplicationArea = All;
            }
            action("<Action1102154043>")
            {
                Caption = 'Sampling Plan';
                RunObject = Page "Sampling Plan";
                ApplicationArea = All;
            }
        }
    }
}


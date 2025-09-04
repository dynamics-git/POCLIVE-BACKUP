page 50405 "Specification List"
{
    // version QC1.00

    //  Software Technologies
    // -----------------------------------------
    // Project : Quality Control Addon
    // QC1.00.00
    // No. Sign          Dev     Date            Description
    // --------------------------------------------------------------------------
    // 01  QC1.00.00     GB   07-20-09  New Page.

    Caption = 'Specification List';
    CardPageID = Specifications;
    Editable = false;
    PageType = List;
    SourceTable = "Specification Header";
    ApplicationArea = All;
    UsageCategory = Administration;

    layout
    {
        area(content)
        {
            repeater(Control1000000000)
            {
                field("Spec ID"; "Spec ID")
                {
                    ApplicationArea = All;
                }
                field(Description; Description)
                {
                    ApplicationArea = All;
                }
            }
        }
        area(factboxes)
        {
            systempart(Control1102154004; Notes)
            {
                Visible = true;
                ApplicationArea = All;
            }
        }
    }

    actions
    {
        area(navigation)
        {
            group("&Specification")
            {
                Caption = '&Specification';
                action("<Action1102154000>")
                {
                    Caption = 'Co&mments';
                    Image = ViewComments;
                    RunObject = Page "Comment Sheet";
                    //RunPageLink = "Table Name" = CONST(6), "No." = FIELD("Spec ID");
                    RunPageLink = "No." = FIELD("Spec ID");
                    ApplicationArea = All;
                }
                action("<Action1102154001>")
                {
                    Caption = '&Specification Version';
                    Image = BOMVersions;
                    RunObject = Page "Specification Version List";
                    RunPageLink = "Specification No." = FIELD("Spec ID");
                    RunPageOnRec = false;
                    ApplicationArea = All;
                }
            }
        }
        area(reporting)
        {
            action("<Action1901845606>")
            {
                Caption = 'Specification';
                Promoted = true;
                PromotedCategory = "Report";
                RunObject = Report Specification;
                ApplicationArea = All;
            }
        }
    }
}


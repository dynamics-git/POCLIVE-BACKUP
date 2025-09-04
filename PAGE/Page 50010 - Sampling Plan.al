page 50410 "Sampling Plan"
{
    // version QC1.00

    //  Software Technologies
    // -----------------------------------------
    // Project : Quality Control Addon
    // QC1.00.00
    // No. Sign          Dev     Date            Description
    // --------------------------------------------------------------------------
    // 01  QC1.00.00     GB   07-20-09  New Page.

    Caption = 'Sampling Plan';
    PageType = ListPlus;
    SourceTable = "Sampling Plan Header";
    ApplicationArea = All;
    UsageCategory = Administration;

    layout
    {
        area(content)
        {
            group(General)
            {
                Caption = 'General';
                field("Code"; Code)
                {
                    ApplicationArea = All;
                }
                field(Description; Description)
                {
                    ApplicationArea = All;
                }
                field(Status; Status)
                {
                    ApplicationArea = All;
                }
                field("Standard Reference"; "Standard Reference")
                {
                    ApplicationArea = All;
                }
                field("AQL Percentage"; "AQL Percentage")
                {
                    ApplicationArea = All;
                }
                field("Sampling Type"; "Sampling Type")
                {
                    ApplicationArea = All;
                }
                field("Fixed Quantity"; "Fixed Quantity")
                {
                    ApplicationArea = All;
                }
                field("Lot Percentage"; "Lot Percentage")
                {
                    ApplicationArea = All;
                }
            }
            part(Control1000000006; "Sampling Line Subform")
            {
                SubPageLink = "Sampling Code" = FIELD(Code);
                ApplicationArea = All;
            }
        }
    }

    actions
    {
    }
}


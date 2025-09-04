page 50437 "Prod. Order Inspect Components"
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
    Caption = 'Prod. Order Components';
    DataCaptionExpression = Caption;
    DelayedInsert = true;
    MultipleNewLines = true;
    PageType = List;
    SourceTable = "Rework Component";
    ApplicationArea = All;
    UsageCategory = Administration;

    layout
    {
        area(content)
        {
            repeater(Control1)
            {
                field("Item No."; "Item No.")
                {
                    ApplicationArea = All;
                }
                field(Description; Description)
                {
                    ApplicationArea = All;
                }
                field("Calculation Formula"; "Calculation Formula")
                {
                    Visible = false;
                    ApplicationArea = All;
                }
                field(Length; Length)
                {
                    Visible = false;
                    ApplicationArea = All;
                }
                field(Width; Width)
                {
                    Visible = false;
                    ApplicationArea = All;
                }
                field(Weight; Weight)
                {
                    Visible = false;
                    ApplicationArea = All;
                }
                field(Depth; Depth)
                {
                    Visible = false;
                    ApplicationArea = All;
                }
                field("Unit of Measure Code"; "Unit of Measure Code")
                {
                    ApplicationArea = All;
                }
                field("Expected Quantity"; "Expected Quantity")
                {
                    ApplicationArea = All;
                }
                field("Remaining Quantity"; "Remaining Quantity")
                {
                    ApplicationArea = All;
                }
                field("Location Code"; "Location Code")
                {
                    Visible = false;
                    ApplicationArea = All;
                }
                field("Quantity Consumed"; "Quantity Consumed")
                {
                    Editable = false;
                    ApplicationArea = All;
                }
                field("Unit Cost"; "Unit Cost")
                {
                    Visible = false;
                    ApplicationArea = All;
                }
                field("Cost Amount"; "Cost Amount")
                {
                    Visible = false;
                    ApplicationArea = All;
                }
                field(Position; Position)
                {
                    Visible = false;
                    ApplicationArea = All;
                }
                field("Position 2"; "Position 2")
                {
                    Visible = false;
                    ApplicationArea = All;
                }
                field("Position 3"; "Position 3")
                {
                    Visible = false;
                    ApplicationArea = All;
                }
                field("Production Lead Time"; "Production Lead Time")
                {
                    Visible = false;
                    ApplicationArea = All;
                }
            }
        }
    }

    actions
    {
    }

    var
        Text000: Label 'You cannot reserve components with status %1.';
        ShortcutDimCode: array[8] of Code[20];
}


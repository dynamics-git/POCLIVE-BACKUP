page 50212 "Routes Setup"
{
    Caption = 'CMMS Setup';
    PageType = Card;
    SourceTable = "CMMS Setup";
    UsageCategory = Administration;
    DeleteAllowed = false;
    InsertAllowed = false;
    // ApplicationArea = All;

    layout
    {
        area(content)
        {
            group(General)
            {
                field("Route Nos."; Rec."Route Nos.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Route Nos. field.';
                }
                field("Preventive Maintenance Nos."; Rec."Preventive Maintenance Nos.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Preventive Maintenance Nos. field.';
                }
                field("Work Order Nos."; Rec."Work Order Nos.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Work Order Nos. field.';
                }
            }
        }
    }
}

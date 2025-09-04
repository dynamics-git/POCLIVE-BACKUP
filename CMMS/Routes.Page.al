page 50209 Routes
{
    ApplicationArea = All;
    Caption = 'CMMS Routes';
    PageType = List;
    SourceTable = "Route Header";
    UsageCategory = Lists;
    CardPageId = "Route Document";

    layout
    {
        area(content)
        {
            repeater(General)
            {
                field("Route No."; Rec."Route No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Route No. field.';
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Description field.';
                }
            }
        }
    }
}

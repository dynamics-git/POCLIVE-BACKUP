page 50010 "Cost Sheets"
{
    // ApplicationArea = All;
    Caption = 'Cost Sheets';
    PageType = List;
    SourceTable = "Cost Sheet Header";
    // UsageCategory = Administration;
    CardPageId = "Cost Sheet";
    Editable = false;
    layout
    {
        area(content)
        {
            repeater(General)
            {
                field("No."; Rec."No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the No. field.';
                }
                field("From Date"; Rec."From Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the From Date field.';
                }
                field("To Date"; Rec."To Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the To Date field.';
                }
            }
        }
    }
}

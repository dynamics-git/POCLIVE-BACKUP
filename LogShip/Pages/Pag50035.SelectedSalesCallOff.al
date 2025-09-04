page 50035 "Selected Sales Call-Off"
{
    // ApplicationArea = All;
    Caption = 'Selected Sales Call-Off';
    PageType = List;
    SourceTable = "SalesCall-offHdr_POC-Log_Shp";
    UsageCategory = Lists;
    Editable = false;

    layout
    {
        area(content)
        {
            repeater(General)
            {
                field("Call-off ID"; Rec."Call-off ID")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Call-off ID field.';
                }
                field("Call-off Date"; Rec."Call-off Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Call-off Date field.';
                }
                field("Sales Order No."; Rec."Sales Order No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Sales Order No. field.';
                }
                field("Prod. Order No."; Rec."Prod. Order No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Prod. Order No. field.';
                }
            }
        }
    }
}

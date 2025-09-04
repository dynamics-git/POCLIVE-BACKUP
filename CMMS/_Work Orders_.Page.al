page 50216 "Work Orders"
{
    Caption = 'CMMS Work Orders';
    PageType = List;
    SourceTable = "Work Order Header";
    UsageCategory = Lists;
    // ApplicationArea = All;
    CardPageId = "Work Order Document";

    layout
    {
        area(content)
        {
            repeater(General)
            {
                field("Work Order No."; Rec."Work Order No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Work Order No. field.';
                }
                field(Plant; Rec.Plant)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Plan field.';
                }
                field(Section; Rec.Section)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Section field.';
                }
                field("Equipment No."; Rec."Equipment No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Equipment No. field.';
                }
                field("Job Plan No."; Rec."Job Plan No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Job Plan No. field.';
                }
                field("Route No."; Rec."Route No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Route No. field.';
                }
                field("Requester (Name)"; Rec."Requester (Name)")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Requester (Name)  field.';
                }
                field("Status "; Rec."Status ")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Requester (Name)  field.';
                }
                field("Grand Total"; Rec."Grand Total")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Grand Total field.';
                    Editable = false;
                }
            }
        }
    }
}

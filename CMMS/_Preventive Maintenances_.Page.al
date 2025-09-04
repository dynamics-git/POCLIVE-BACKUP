page 50213 "Preventive Maintenances"
{
    ApplicationArea = All;
    Caption = 'CMMS Preventive Maintenances';
    PageType = List;
    SourceTable = "Preventive Maintenance Header";
    UsageCategory = Lists;
    CardPageId = "PreventiveMaintenance Document";

    layout
    {
        area(content)
        {
            repeater(General)
            {
                field("PM No."; Rec."PM No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the PM No. field.';
                }
                field("PM Desc"; Rec."PM Desc")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the PM Description field.';
                }
                field("Equipment No."; Rec."Equipment No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Equipment No. field.';
                }
                field("Route No."; Rec."Route No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Route No. field.';
                }
                field("Next Due Date"; Rec."Next Due Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Next Due Date field.';
                }
            }
        }
    }
// trigger OnOpenPage()
// var
//     Expr1: Text[30];
//     RefDate: Date;
//     Date1: Date;
// begin
//     Expr1 := '<1M+1W>';
//     RefDate := Today;
//     Date1 := CalcDate(Expr1, RefDate);
//     Message('Result: %1', Date1);
// end;
}

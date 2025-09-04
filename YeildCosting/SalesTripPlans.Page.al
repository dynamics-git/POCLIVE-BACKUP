page 50021 "Sales Trip Plans"
{
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = "Sales Trip Plan Header";
    CardPageId = "Trip Plan Card";
    Editable = false;
    Caption = 'Sales Trip Plan List';

    layout
    {
        area(Content)
        {
            repeater(GroupName)
            {

                field("Code"; Rec."Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Code field.';
                }
                field("Booking No"; Rec."Booking No")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Booking No field.';
                }
                field("Document Date"; Rec."Document Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Document Date field.';
                }
                field("Agent Booking No."; Rec."Agent Booking No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Agent Booking No. field.';
                }
                field("Carrier Booking No."; Rec."Carrier Booking No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Carrier Booking No. field.';
                }
                field("Total Booking Qty."; Rec."Total Booking Qty.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Total Booking Qty. field.';
                }
                field("Total Out Standing Qty."; Rec."Total Out Standing Qty.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Total Out Standing Qty. field.';
                }
            }
        }

    }
}
page 50023 "Sales Trip Planners List"
{
    PageType = List;
    SourceTable = "Sales_Trip_Planner_POC-Log_Shp";
    Editable = false;
    layout
    {
        area(Content)
        {
            repeater(GroupName)
            {

                field("No. of Trips/Equipment"; Rec."No. of Trips/Equipment")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the No. of Trips/Equipment field.';
                }
                field("Call-Off No."; Rec."Call-Off No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Call-Off No. field.';
                }
                field("Sales Order No."; Rec."Sales Order No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Sales Order No. field.';
                }
                field("Sales Order Line No."; Rec."Sales Order Line No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Sales Order Line No. field.';
                }
                field("Customer PO No."; Rec."Customer PO No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Customer PO No. field.';
                }
                field("Booking No."; Rec."Booking No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Booking No. field.';
                }
                field("Booking Line No."; Rec."Booking Line No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Booking Line No. field.';
                }
            }
        }

    }

}
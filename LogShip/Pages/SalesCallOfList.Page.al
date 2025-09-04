page 50017 "Sales CallOff List"
{
    PageType = List;
    SourceTable = "SalesCall-offHdr_POC-Log_Shp";
    Editable = false;
    layout
    {
        area(Content)
        {
            repeater(GroupName)
            {

                field("Call-off ID"; Rec."Call-off ID")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Call-off ID field.';
                }
                field("Booking No."; Rec."Booking No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Booking No. field.';
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Description field.';
                }
                field("Ship To"; Rec."Ship To")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Ship To field.';
                }
                field("Shipping Type"; Rec."Shipping Type")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Shipping Type field.';
                }
                field("Shipping Method"; Rec."Shipping Method")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Shipping Method field.';
                }
                field("Remarks for Shipping"; Rec."Remarks for Shipping")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Remarks for Shipping field.';
                }
                field("Vessel Closing (Shipping)"; Rec."Vessel Closing (Shipping)")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Vessel Closing (Shipping) field.';
                }
                field("Vessel ETA (Shipping)"; Rec."Vessel ETA (Shipping)")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Vessel ETA (Shipping) field.';
                }
                field("Shipping Code"; Rec."Shipping Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Shipping Code field.';
                }
                field("Shipping Agent Code"; Rec."Shipping Agent Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Shipping Agent Code field.';
                }
                field("Agent Service"; Rec."Agent Service")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Agent Service field.';
                }
                field("Package Tracking No"; Rec."Package Tracking No")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Package Tracking No field.';
                }

            }
        }

    }
}
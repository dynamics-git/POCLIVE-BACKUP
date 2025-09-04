page 50211 "Route Document"
{
    Caption = 'Route Document';
    PageType = Document;
    SourceTable = "Route Header";

    layout
    {
        area(content)
        {
            group(General)
            {
                field("Route No."; Rec."Route No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Route No. field.';

                    trigger OnAssistEdit()
                    begin
                        rec.AssistEdit(xRec);
                        CurrPage.Update();
                    end;
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Description field.';
                }
            }
            part("Route"; "Route Lines")
            {
                SubPageLink = "Route No."=field("Route No.");
                ApplicationArea = All;
            }
        }
    }
}

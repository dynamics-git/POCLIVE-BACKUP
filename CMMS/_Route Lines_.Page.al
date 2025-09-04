page 50210 "Route Lines"
{
    Caption = 'Route Lines';
    PageType = ListPart;
    SourceTable = "Route Line";

    layout
    {
        area(content)
        {
            repeater(General)
            {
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
                field("Equipment Description"; Rec."Equipment Description")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Equipment Description field.';
                }
                field(Sequence; Rec.Sequence)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Sequence field.';
                }
                field("Remarks "; Rec."Remarks")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Remarks  field.';
                }
            }
        }
    }
}

page 50215 "PM Job Plans"
{
    Caption = 'Job Plan';
    PageType = ListPart;
    SourceTable = "PM Job Plan ";

    layout
    {
        area(content)
        {
            repeater(General)
            {
                field("Job Plan No."; Rec."Job Plan No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Job Plan No. field.';
                }
                field("Job Plan Desc"; Rec."Job Plan Desc")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Job Plan Desc field.';
                }
                field("Sequence No."; Rec."Sequence No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Sequence No. field.';
                }
            }
        }
    }
}

page 50205 "Job Plans"
{
    Caption = 'CMMS Job Plans';
    PageType = List;
    SourceTable = "Job Plan Header";
    CardPageId = "Job Plan Document";
    UsageCategory = Lists;
    ApplicationArea = All;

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
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Description field.';
                }
                field("Duration"; Rec."Duration")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Duration field.';
                }
            }
        }
    }
}

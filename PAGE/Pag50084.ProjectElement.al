page 50084 "Project Element"
{
    ApplicationArea = All;
    Caption = 'Project Element';
    PageType = List;
    SourceTable = "Project Element";
    UsageCategory = Lists;

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field("Code"; Rec."Code")
                {
                    ToolTip = 'Specifies the value of the Code field.', Comment = '%';
                }
                field(Description; Rec.Description)
                {
                    ToolTip = 'Specifies the value of the Description field.', Comment = '%';
                }
                field("% Value"; Rec."% Value")
                {
                    ToolTip = 'Specifies the value of the % Value field.', Comment = '%';
                }
                field("Rate Per MT"; Rec."Rate Per MT")
                {
                    ToolTip = 'Specifies the value of the Rate Per MT field.', Comment = '%';
                }
            }
        }
    }
}

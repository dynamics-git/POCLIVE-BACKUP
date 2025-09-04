page 50026 Region
{
    ApplicationArea = All;
    Caption = 'Region';
    PageType = List;
    SourceTable = Region;
    UsageCategory = Administration;
    
    layout
    {
        area(content)
        {
            repeater(General)
            {
                field("Code"; Rec."Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Code field.';
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Description field.';
                }
                field(Buffering; Rec.Buffering)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Buffering field.';
                }
            }
        }
    }
}

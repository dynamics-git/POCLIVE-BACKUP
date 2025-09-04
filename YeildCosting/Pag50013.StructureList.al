page 50013 "Structure List"
{
    ApplicationArea = All;
    Caption = 'Structure List';
    PageType = List;
    SourceTable = "BOM Structure";
    UsageCategory = Lists;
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
                field("Plant No."; Rec."Plant No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Plant No. field.';
                }
            }
        }
    }
    actions
    {
        area(Processing)
        {
            action(CostStr)
            {
                ApplicationArea = All;
                Caption = 'Create Cost Sheet Structure';
                Promoted = true;
                PromotedIsBig = true;
                PromotedCategory = Process;
                Image = Create;
                RunObject = Page "Cost Sheet Structure";
                RunPageLink = "Structure Code" = field(Code);
                RunPageMode = Edit;
            }
        }
    }
}

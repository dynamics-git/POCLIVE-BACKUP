page 50022 "Freight Charge List"
{
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = "Freight Charge Header";
    Caption = 'Freight Charge List';
    CardPageId = "Freight Charge";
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
                field("Trip Plan No"; Rec."Trip Plan No")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Trip Plan No field.';
                }
                field("Document Date"; Rec."Document Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Document Date field.';
                }
            }
        }

    }

}
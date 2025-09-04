page 50081 "Surveyor List Page"
{
    ApplicationArea = All;
    Caption = 'Surveyor List Page';
    PageType = List;
    SourceTable = Surveyor;
    UsageCategory = Administration;
    
    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field(Surveyor;rec.Surveyor)
                {
                    ToolTip = 'Specifies the value of the Forwarding Agent field.', Comment = '%';
                }
                field("Currency Code"; Rec."Currency Code")
                {
                    ToolTip = 'Specifies the value of the Currency Code field.', Comment = '%';
                }
                field(Charges; Rec.Charges)
                {
                    ToolTip = 'Specifies the value of the Charges field.', Comment = '%';
                }
            }
        }
    }
}

page 50702 "OtherCommentSubpage_POC-Purch"
{
    AutoSplitKey = true;
    Caption = 'Lines';
    MultipleNewLines = true;
    PageType = ListPart;
    SourceTable = "Other Comment Line_POC-Purch";

    layout
    {
        area(Content)
        {
            repeater(control1)
            {
                field("Line No"; Rec."Line No")
                {
                    ApplicationArea = All;
                }
                field(Detail; Rec.Detail)
                {
                    ApplicationArea = All;
                }
                field("Detail Value"; Rec."Detail Value")
                {
                    ApplicationArea = All;
                }
            }
        }
    }
}

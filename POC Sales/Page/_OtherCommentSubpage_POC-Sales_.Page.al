page 50005 "OtherCommentSubpage_POC-Sales"
{
    AutoSplitKey = true;
    Caption = 'Lines';
    MultipleNewLines = true;
    PageType = ListPart;
    SourceTable = "Other Comment Line_POC-Sales ";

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

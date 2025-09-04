page 50705 "Marking Subpage_POC-Purchase"
{
    AutoSplitKey = true;
    Caption = 'Lines';
    MultipleNewLines = true;
    PageType = ListPart;
    SourceTable = "Marking Line_POC-Purchase";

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

page 50002 "Marking Subpage_POC-Sales"
{
    AutoSplitKey = true;
    Caption = 'Lines';
    MultipleNewLines = true;
    PageType = ListPart;
    SourceTable = "Marking Line_POC-Sales";
    InsertAllowed = true;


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
    actions
    {
        
    }



}

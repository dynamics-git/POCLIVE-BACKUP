page 50701 "Other Comments_POC-Purch"
{
    PageType = Document;
    ApplicationArea = All;
    UsageCategory = Administration;
    SourceTable = "Other Comment Header_POC-Purch";
    Caption = 'Other Comments POC-Purch';

    layout
    {
        area(Content)
        {
            Group(General)
            {
                field("Other comment No"; Rec."Other comment No")
                {
                    ApplicationArea = All;
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                }
                field("Blanket Order No"; Rec."Blanket Order No")
                {
                    ApplicationArea = All;
                }
            }
            part(OtherCommentLine; "OtherCommentSubpage_POC-Purch")
            {
                ApplicationArea = Basic, Suite;
                SubPageLink = "Other Comment No" = FIELD("Other Comment No");
                UpdatePropagation = Both;
            }
        }
    }
}

page 50004 "Other Comments_POC-Sales"
{
    PageType = Document;
    ApplicationArea = All;
    UsageCategory = Administration;
    SourceTable = "Other Comment Header_POC-Sales";
    Caption = 'Other Comments';

    layout
    {
        area(Content)
        {
            Group(General)
            {
                field("Other comment No"; Rec."Other comment No")
                {
                    ApplicationArea = All;
                    trigger OnAssistEdit();
                    begin
                        if AssistEdit(xRec) then
                            CurrPage.UPDATE;
                    end;
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                }
                // field("Blanket Order No"; Rec."Blanket Order No")
                // {
                //     ApplicationArea = All;
                // }
            }
            part(OtherCommentLine; "OtherCommentSubpage_POC-Sales")
            {
                ApplicationArea = Basic, Suite;
                SubPageLink = "Other Comment No" = FIELD("Other Comment No");
                UpdatePropagation = Both;
            }
        }
    }
}

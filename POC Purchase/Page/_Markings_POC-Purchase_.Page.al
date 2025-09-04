page 50704 "Markings_POC-Purchase"
{
    PageType = Document;
    ApplicationArea = All;
    UsageCategory = Administration;
    SourceTable = "Marking Header_POC-Purchase";
    Caption = 'Purchase Marking';

    layout
    {
        area(Content)
        {
            Group(General)
            {
                field("Marking No."; Rec."Marking No.")
                {
                    ApplicationArea = All;
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                }
            }
            part(MarkingLine; "Marking Subpage_POC-Purchase")
            {
                ApplicationArea = Basic, Suite;
                SubPageLink = "Marking No." = FIELD("Marking No.");
                UpdatePropagation = Both;
            }
        }
    }
}

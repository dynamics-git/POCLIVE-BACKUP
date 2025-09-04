page 50001 "Markings_POC-Sales"
{
    PageType = Document;
    ApplicationArea = All;
    UsageCategory = Administration;
    SourceTable = "Marking Header_POC-Sales";
    Caption = 'Markings';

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
            part(MarkingLine; "Marking Subpage_POC-Sales")
            {
                ApplicationArea = Basic, Suite;
                SubPageLink = "Marking No." = FIELD("Marking No.");
                UpdatePropagation = Both;
            }
        }
    }
}

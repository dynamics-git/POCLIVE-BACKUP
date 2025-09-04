page 50000 "Marking List_POC-Sales"
{
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Administration;
    SourceTable = "Marking Header_POC-Sales";
    Caption = 'Marking List';
    CardPageID = "Markings_POC-Sales";
    Editable = false;

    layout
    {
        area(Content)
        {
            repeater(List)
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
        }
    }
    // procedure GetSelectionFilter(): Text
    // var
    //     Marking: Record "Marking Header_POC-Sales";
    // begin
    //     CurrPage.SetSelectionFilter(Marking);
    //     exit(GetSelectionFilterForMarking(Marking));
    // end;
    // procedure GetSelectionFilterForMarking(var Marking: Record "Marking Header_POC-Sales"): Text
    // var
    //     RecRef: RecordRef;
    //     SelectionFilterManagement: Codeunit SelectionFilterManagement;
    // begin
    //     RecRef.GetTable(Marking);
    //     exit(SelectionFilterManagement.GetSelectionFilter(RecRef, Marking.FieldNo("Marking No.")));
    // end;
}

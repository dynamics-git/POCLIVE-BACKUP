page 50043 "Marking Table API"
{
    APIGroup = 'poc';
    APIPublisher = 'tecsa';
    APIVersion = 'v1.0';
    Caption = 'markingTableAPI';
    DelayedInsert = true;
    EntityName = 'MarkingList';
    EntitySetName = 'MarkingLists';
    PageType = API;
    SourceTable = "Marking Header_POC-Sales";
    ODataKeyFields = SystemId;

    layout
    {
        area(content)
        {
            repeater(General)
            {
                field(systemId; Rec.SystemId)
                {
                    Caption = 'SystemId';
                }
                field(description; Rec.Description)
                {
                    Caption = 'Description';
                }
                field(markingNo; Rec."Marking No.")
                {
                    Caption = 'Marking No.';
                }


            }
            part("MarkingLines"; "Marking Subpage_POC-Sales")
            {
                SubPageLink = "Marking No." = field("Marking No.");
                ApplicationArea = All;
                EntityName = 'MarkingLine';
                EntitySetName = 'MarkingLines';
            }
        }
    }
}

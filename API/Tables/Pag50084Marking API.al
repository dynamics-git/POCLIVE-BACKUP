page 50085 "Marking API"
{
    APIGroup = 'poc';
    APIPublisher = 'tecsa';
    APIVersion = 'v1.0';
    Caption = 'MarkingAPI';
    DelayedInsert = true;
    EntityName = 'Marking';
    EntitySetName = 'Markings';
    PageType = API;
    SourceTable = "POC Marking Line";
    ODataKeyFields = SystemId;

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field(ID; Rec.SystemId)
                {
                    Caption = 'SystemId';
                }
                field(no; Rec."No.")
                {
                    Caption = 'No.';
                }
                field("MarkingNo"; rec."Marking No.") { }

                field("DocumentType"; rec."Document Type")
                {

                }
                field(Detail; Detail) { }
                field(DetailValue; Value) { }
                field("UserID"; "User ID") { }


            }
        }
    }
}

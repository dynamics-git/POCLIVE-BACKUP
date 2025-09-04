page 60203 "Closed Purchase Requisition"
{
    // ApplicationArea = All;
    Caption = 'Closed Purchase Requisition';
    PageType = List;
    SourceTable = "Purchase Requisition Header";
    UsageCategory = Lists;
    InsertAllowed = false;
    DeleteAllowed = false;
    ModifyAllowed = false;
    Editable = false;
    CardPageId = "Purchase Requisition Document";
    SourceTableView = sorting("No.") order(ascending) where(Status = filter(= 'CLOSED'));



    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field("No."; Rec."No.")
                {
                }
                field(Status; Rec.Status)
                {
                }
                field("Requisition Date"; Rec."Requisition Date")
                {
                }
            }
        }
    }
}

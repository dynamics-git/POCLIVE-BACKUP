pageextension 50408 "Posted Whse. Receipt Subform" extends "Posted Whse. Receipt Subform"
{
    layout
    {
        addafter(Quantity)
        {
            field("Quantity Accepted"; "Quantity Accepted") { ApplicationArea = all; }
            field("Quantity Rework"; "Quantity Rework") { ApplicationArea = all; }
            field("Quantity Rejected"; "Quantity Rejected") { ApplicationArea = all; }
            field("WB Ticket No."; "WB Ticket No.") { ApplicationArea = all; }
            field("Vehicle/Equipment No."; "Vehicle/Equipment No.") { ApplicationArea = all; }
        }
    }
    actions
    {
        addafter("&Line")
        {
            action("Detailed Description")
            {
                ApplicationArea = all;
                Caption = 'Show Detailed Description';
                Image = ShowList;

                trigger OnAction()
                var
                    Item: Record Item;
                begin
                    Item.Reset();
                    Item.SetRange("No.", rec."Item No.");
                    if Item.FindFirst() then begin
                        Dialog.Message(Item."Detailed Description");
                    end;
                end;
            }
        }
    }

}
pageextension 50409 "Warehouse Activity Lines" extends "Warehouse Activity Lines"
{
    layout
    {
        addafter("Location Code")
        {
            field("Quantity Accepted"; "Quantity Accepted") { ApplicationArea = all; }
            field("Quantity Rework"; "Quantity Rework") { ApplicationArea = all; }
            field("Quantity Rejected"; "Quantity Rejected") { ApplicationArea = all; }
            field("Qty. Sending to Quality"; "Qty. Sending to Quality") { ApplicationArea = all; }
            field("Qty. Sent to Quality"; "Qty. Sent to Quality") { ApplicationArea = all; }
        }
    }

}
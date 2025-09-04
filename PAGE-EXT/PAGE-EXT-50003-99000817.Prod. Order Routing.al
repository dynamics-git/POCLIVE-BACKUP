pageextension 50403 "Prod. Order Routing" extends "Prod. Order Routing"
{
    layout
    {
        addafter("Location Code")
        {
            field("Sub Assembly"; "Sub Assembly") { ApplicationArea = all; }
            field("Quantity"; "Quantity") { ApplicationArea = all; }
            field("Spec ID"; "Spec ID") { ApplicationArea = all; }
            field("QC Enabled"; "QC Enabled") { ApplicationArea = all; }
            field("Sub Assembly UOM Code"; "Sub Assembly UOM Code") { ApplicationArea = all; }
            field("Qty. to Produce"; "Qty. to Produce") { ApplicationArea = all; }
            field("Quantity Produced"; "Quantity Produced") { ApplicationArea = all; }
            field("Sub Assembly Description"; "Sub Assembly Description") { ApplicationArea = all; }
            field("Spec Version Code"; "Spec Version Code") { ApplicationArea = all; }
            field("Quantity Sent to Quality"; "Quantity Sent to Quality") { ApplicationArea = all; }
            field("Quantity Accepted"; "Quantity Accepted") { ApplicationArea = all; }
            field("Quantity Rejected"; "Quantity Rejected") { ApplicationArea = all; }
            field("Quantity Rework"; "Quantity Rework") { ApplicationArea = all; }
            field("Newly Added Opearation"; "Newly Added Opearation") { ApplicationArea = all; }
            field("Prev. Qty"; "Prev. Qty") { ApplicationArea = all; }
        }
    }

}
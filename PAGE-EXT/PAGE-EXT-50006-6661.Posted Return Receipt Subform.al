pageextension 50406 "Posted Return Receipt Subform" extends "Posted Return Receipt Subform"
{
    layout
    {
        addafter("Location Code")
        {
            field("Spec ID"; "Spec ID") { ApplicationArea = all; }
            field("Quantity Accepted"; "Quantity Accepted") { ApplicationArea = all; }
            field("Quantity Rework"; "Quantity Rework") { ApplicationArea = all; }
            field("QC Enabled"; "QC Enabled") { ApplicationArea = all; }
            field("Quantity Rejected"; "Quantity Rejected") { ApplicationArea = all; }
            field("Quality Before Receipt"; "Quality Before Receipt") { ApplicationArea = all; }
            field("Qty. Sending To Quality"; "Qty. Sending To Quality") { ApplicationArea = all; }
            field("Qty. Sent To Quality"; "Qty. Sent To Quality") { ApplicationArea = all; }
            field("Qty. Sending To Quality(R)"; "Qty. Sending To Quality(R)") { ApplicationArea = all; }
            field("Spec Version"; "Spec Version") { ApplicationArea = all; }
        }
    }

}
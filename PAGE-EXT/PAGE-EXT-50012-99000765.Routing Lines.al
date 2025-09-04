pageextension 50412 "Routing Lines" extends "Routing Lines"
{
    layout
    {
        addafter("Unit Cost per")
        {
            field("Sub Assembly"; "Sub Assembly") { ApplicationArea = all; }
            field("Qty. Produced"; "Qty. Produced") { ApplicationArea = all; }
            field("Sub Assembly UOM Code"; "Sub Assembly UOM Code") { ApplicationArea = all; }
            field("Spec ID"; "Spec ID") { ApplicationArea = all; }
            field("QC Enabled"; "QC Enabled") { ApplicationArea = all; }
            field("Sub Assembly Description"; "Sub Assembly Description") { ApplicationArea = all; }
            field("Hourly Sample"; "Hourly Sample") { ApplicationArea = all; }
        }
    }

}
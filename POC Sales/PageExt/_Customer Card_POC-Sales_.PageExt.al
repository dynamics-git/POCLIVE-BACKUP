pageextension 50004 "Customer Card_POC-Sales" extends "Customer Card"
{
    layout
    {
        addafter(General)
        {
            group("POC-Sales")
            {
                field("Spec ID"; Rec."Spec ID")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Spec ID field.';
                }
                field("To Buy Export Credit Insurance"; Rec."To Buy Export Credit Insurance")
                {
                    ApplicationArea = All;
                }
                field("Proposed Amount"; Rec."Proposed Amount")
                {
                    ApplicationArea = All;
                }
                field("Agent/Broker"; Rec."Agent/Broker")
                {
                    ApplicationArea = All;
                }
                field("Broker Commission Rate"; Rec."Broker Commission Rate")
                {
                    ApplicationArea = All;
                }
                field(Status; Rec.Status)
                {
                    ApplicationArea = All;
                }
                field("Customer Loyalty"; Rec."Customer Loyalty")
                {
                    ApplicationArea = All;
                }
                field("Exemption Certificate Number"; "Exemption Certificate Number")
                {
                    ApplicationArea = all;
                }
                field("Exemption Certificate Valid Date From"; "Exemption Certificate Valid Date From")
                {
                    ApplicationArea = all;
                }
                field("Exemption Certificate Valid Date to"; "Exemption Certificate Valid Date to")
                {
                    ApplicationArea = all;
                }
                field("SST No."; "SST No.")
                {
                    ApplicationArea = all;
                }

            }
        }
        //TMY / AYAN / 091224 / adding boolean to input cust. qty in over shipment.
        addafter("Combine Shipments")
        {

            field("Over Shipment "; Rec."Over Shipment")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the value of the Over Shipment  field.', Comment = '%';
            }
        }
    }
}

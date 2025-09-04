pageextension 50007 "Sales & Rcbl Stp_POC-Sales" extends "Sales & Receivables Setup"
{
    layout
    {
        addafter("Direct Debit Mandate Nos.")
        {
            field("Sales Call-Off Nos."; Rec."Sales Call-Off Nos.")
            {
                ApplicationArea = All;
            }
            field("Booking_POC-Shp_Log Nos."; Rec."Booking_POC-Shp_Log Nos.")
            {
                ApplicationArea = All;
            }
            field("Freight Charge Nos."; Rec."Freight Charge Nos.")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the value of the Freight Charge Nos. field.';
            }
            field("Trip Plan Nos."; Rec."Trip Plan Nos.")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the value of the Trip Plan Nos. field.';
            }
            //TMY/Samia//210923
            field("Other Comment Nos."; Rec."Other Comment Nos.")
            {
                ApplicationArea = All;
            }

            //TMY/Samia//241023//As per Kenny's email
            field("Freight Comparision Nos."; Rec."Freight Comparision Nos.")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the value of the Freight Comparision Nos. field.';
            }
        }
        //TMY/ AYAN / 281124 / adding boolean for overshipment.
        addafter("Credit Warnings")
        {
            field("Overshipment Enable"; "Overshipment Enable")
            {
                ApplicationArea = all;
                ToolTip = 'Specifies the ablity of overshipment in sales line and warehouse shipment.';
            }

            // TMY / AYAN / 210125 / adding disable auto Inspect
            field("Disable Auto Inspect"; Rec."Disable Auto Inspect")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the value of the Disable Auto Inspect field.', Comment = '%';
            }
        }
    }
}

tableextension 50006 "Sales & Rcbl Stp_POC-Sales" extends "Sales & Receivables Setup"
{
    fields
    {
        field(50000; "Sales Call-Off Nos."; Code[20])
        {
            Caption = 'Sales Call-Off Nos.';
            DataClassification = CustomerContent;
            TableRelation = "No. Series";
        }
        field(50001; "Booking_POC-Shp_Log Nos."; Code[20])
        {
            Caption = 'Booking_POC-Shp_Log Nos.';
            DataClassification = CustomerContent;
            TableRelation = "No. Series";
        }
        //TMY/Samia//210923
        field(50002; "Other Comment Nos."; Code[20])
        {
            Caption = 'Other Comment Nos.';
            DataClassification = CustomerContent;
            TableRelation = "No. Series";
        }
        field(50003; "Freight Charge Nos."; Code[20])
        {
            Caption = 'Freight Charge Nos.';
            DataClassification = CustomerContent;
            TableRelation = "No. Series";
        }
        field(50004; "Trip Plan Nos."; Code[20])
        {
            Caption = 'Trip Plan Nos.';
            DataClassification = CustomerContent;
            TableRelation = "No. Series";
        }

        //TMY/Samia//241023//As per Kenny's email
        field(50005; "Freight Comparision Nos."; Code[20])
        {
            Caption = 'Freight Comparision Nos.';
            DataClassification = CustomerContent;
            TableRelation = "No. Series";
        }

        //TMY/ AYAN / 281124 / adding boolean for overshipment.
        field(50006; "Overshipment Enable"; Boolean)
        {
            Caption = 'Overshipment Enable';
            DataClassification = CustomerContent;
        }

        // TMY / AYAN / 210125 / adding disable auto Inspect
        field(50007; "Disable Auto Inspect"; Boolean)
        {
            Caption = 'Disable Auto Inspect';
            DataClassification = CustomerContent;
        }
    }
}

tableextension 60000 "Purchases & Payable Setup Ext" extends "Purchases & Payables Setup"
{
    fields
    {
        field(60000; "Requisition Nos."; Code[20])
        {
            Caption = 'Requisition Nos.';
            DataClassification = CustomerContent;
            TableRelation = "No. Series";
        }
        field(50000; "Purchase Call-Off Nos."; Code[20])
        {
            Caption = 'Sales Call-Off Nos.';
            DataClassification = CustomerContent;
            TableRelation = "No. Series";
        }
        field(50001; "Purch. Trip Planner Nos."; Code[20])
        {
            Caption = 'Purch. Trip Planner Nos.';
            DataClassification = CustomerContent;
            TableRelation = "No. Series";
        }

    }
}

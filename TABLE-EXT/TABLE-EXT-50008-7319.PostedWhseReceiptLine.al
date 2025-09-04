tableextension 50408 "Posted Whse. Receipt Line" extends "Posted Whse. Receipt Line"
{
    fields
    {
        field(27003100; "Quantity Accepted"; Decimal)
        {
            Description = 'QC1.00';
            DataClassification = CustomerContent;
        }
        field(27003101; "Quantity Rework"; Decimal)
        {
            Description = 'QC1.00';
            DataClassification = CustomerContent;
        }
        field(27003102; "Quantity Rejected"; Decimal)
        {
            Description = 'QC1.00';
            DataClassification = CustomerContent;
        }
        field(50005; "WB Ticket No."; code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(5006; "Vehicle/Equipment No."; Code[20])
        {
            Caption = 'Vehicle/Equipment No.';
        }
        field(60000; "PR No."; Code[20])
        {
            Caption = 'PR No.';
            DataClassification = CustomerContent;
        }
    }
}

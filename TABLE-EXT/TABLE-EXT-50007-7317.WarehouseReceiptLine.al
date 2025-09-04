tableextension 50407 "Warehouse Receipt Line" extends "Warehouse Receipt Line"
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
        field(27003103; "Qty. Sending to Quality"; Decimal)
        {
            Description = 'QC1.00';
            MinValue = 0;
            DataClassification = CustomerContent;
        }
        field(27003104; "Qty. Sent to Quality"; Decimal)
        {
            Description = 'QC1.00';
            Editable = false;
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

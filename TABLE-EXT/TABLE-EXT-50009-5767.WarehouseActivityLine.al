tableextension 50409 "Warehouse Activity Line" extends "Warehouse Activity Line"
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
    }
}

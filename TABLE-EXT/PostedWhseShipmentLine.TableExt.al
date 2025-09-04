tableextension 50005 "Posted Whse. Shipment Line" extends "Posted Whse. Shipment Line"
{
    fields
    {
        field(50000; "Quantity Accepted"; Decimal)
        {
            Description = 'QC1.00';
            DataClassification = CustomerContent;
        }
        field(50001; "Quantity Rework"; Decimal)
        {
            Description = 'QC1.00';
            DataClassification = CustomerContent;
        }
        field(50002; "Quantity Rejected"; Decimal)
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

        //TMY/ AYAN / 281124 / adding fields for overshipment.
        field(27003119; "Original Qty"; Decimal)
        {
            DataClassification = ToBeClassified;
            DecimalPlaces = 0 : 5;
            Editable = false;
        }
        field(27003120; "Overship Qty"; Decimal)
        {
            DataClassification = ToBeClassified;
            DecimalPlaces = 0 : 5;
            Editable = false;
        }
        field(27003121; "Overshiped"; Boolean)
        {
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(27003122; "Original Qty (Base)"; Decimal)
        {
            DataClassification = ToBeClassified;
            DecimalPlaces = 0 : 5;
            Editable = false;
        }
        field(27003123; "POC WB Qty"; Decimal)
        {
            DataClassification = ToBeClassified;
            DecimalPlaces = 0 : 5;
            Editable = true;
        }
        field(27003124; "Cust WB Qty"; Decimal)
        {
            DataClassification = ToBeClassified;
            DecimalPlaces = 0 : 5;
            Editable = true;
        }
    }
}
table 50407 "Quality Control Setup"
{

    Caption = 'Quality Control Setup';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Primary Key"; Code[20])
        {
            Caption = 'Primary Key';
        }
        field(2; "Specification Nos."; Code[20])
        {
            Caption = 'Specification Nos.';
            TableRelation = "No. Series".Code;
        }
        field(3; "Inspection Datasheet Nos."; Code[20])
        {
            Caption = 'Inspection Datasheet Nos.';
            TableRelation = "No. Series".Code;
        }
        field(4; "Posted Inspect. Datasheet Nos."; Code[20])
        {
            Caption = 'Posted Inspect. Datasheet Nos.';
            TableRelation = "No. Series".Code;
        }
        field(5; "Inspection Receipt Nos."; Code[20])
        {
            Caption = 'Inspection Receipt Nos.';
            TableRelation = "No. Series".Code;
        }
        field(6; "Sampling Plan Warning"; Boolean)
        {
            Caption = 'Sampling Plan Warning';
        }
        field(7; "Invoice After Inspection Only"; Boolean)
        {
            Caption = 'Invoice After Inspection Only';
        }
        field(8; "Sampling Rounding"; Option)
        {
            Caption = 'Sampling Rounding';
            OptionMembers = Nearest,Up,Down;
        }
        field(9; "Production Batch No."; Code[20])
        {
            Caption = 'Production Batch No.';
            TableRelation = "No. Series".Code;
        }
        field(10; "Sub Assembly Nos."; Code[20])
        {
            Caption = 'Sub Assembly Nos.';
            TableRelation = "No. Series".Code;
        }
        field(11; "Rating Per Accepted Qty."; Decimal)
        {
            Caption = 'Rating Per Accepted Qty.';
        }
        field(12; "Rating Per Accepted UD Qty."; Decimal)
        {
            Caption = 'Rating Per Accepted UD Qty.';
        }
        field(13; "Rating Per Rework Qty."; Decimal)
        {
            Caption = 'Rating Per Rework Qty.';
        }
        field(14; "Rating Per Rejected Qty."; Decimal)
        {
            Caption = 'Rating Per Rejected Qty.';
        }
        field(15; "Quality Before Receipt"; Boolean)
        {
            Caption = 'Quality Before Receipt';
        }
        field(16; "Purchase Consignment No."; Code[20])
        {
            Caption = 'Purchase Consignment No.';
            TableRelation = "No. Series".Code;
        }
        field(17; "Assay Nos."; Code[20])
        {
            Caption = 'Assay Nos.';
            TableRelation = "No. Series".Code;
        }
        field(20; "Test Nos."; Code[20])
        {
            TableRelation = "No. Series";
        }
        field(25; "Posted IDS. No. is IDS No."; Boolean)
        {
            Caption = 'Posted IDS. No. is IDS No.';
        }
        field(26; "Rejection Location"; Code[20])
        {
            TableRelation = Location;
        }
        field(34; "Equipment No."; Code[20])
        {
            Description = 'Cal1.0';
            TableRelation = "No. Series".Code;
        }
        field(35; "Calibration Procedure No."; Code[20])
        {
            Description = 'Cal1.0';
            TableRelation = "No. Series".Code;
        }
        field(36; "Quality Before Shipment"; Boolean)
        {
            Caption = 'Quality Before Shipment';
        }
        field(37; "Inspection Receipt Post"; Boolean)
        {
            
        }
    }

    keys
    {
        key(Key1; "Primary Key")
        {
        }
    }

    fieldgroups
    {
    }
}


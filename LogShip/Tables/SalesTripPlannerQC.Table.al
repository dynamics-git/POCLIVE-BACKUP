table 50017 "Sales Trip Planner QC"
{
    Caption = 'Sales Trip Planner';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "No. of Trips/Equipment"; Integer)
        {
            Caption = 'No. of Trips/Equipment';
        }
        field(2; "Ship to Party"; Text[100])
        {
            Caption = 'Ship to Party';
        }
        field(3; "Contract No."; Code[20])
        {
            Caption = 'Contract No.';
        }
        field(4; "Call-Off No."; Code[20])
        {
            Caption = 'Call-Off No.';
            TableRelation = "SalesCall-offHdr_POC-Log_Shp";
        }
        field(5; "Sales Order No."; Code[20])
        {
            Caption = 'Sales Order No.';
        }
        field(6; "Sales Order Line No."; Integer)
        {
            Caption = 'Sales Order Line No.';
        }
        field(7; "Blanket Order Line No."; Integer)
        {
            Caption = 'Blanket Order Line No.';
        }
        field(8; "Entry No."; Integer)
        {
            Caption = 'Entry No.';
        }
        field(9; "Customer PO No."; Code[35])
        {
            Caption = 'Customer PO No.';
        }
        field(10; "HS Code"; Code[20])
        {
            Caption = 'HS Code';
        }
        field(11; Description; Text[100])
        {
            Caption = 'Description';
        }
        field(12; "Description 2 "; Text[50])
        {
            Caption = 'Description 2 ';
        }
        field(13; "Product Type"; Option)
        {
            Caption = 'Product Type';
            OptionMembers = "DG","Non-DG";
        }
        field(14; "Packaging Description "; Text[35])
        {
            Caption = 'Packaging Description ';
        }
        field(15; "Quantity to Load"; Decimal)
        {
            Caption = 'Quantity to Load';
            trigger OnValidate()
            var
            // TripPlanner: Record "Sales_Trip_Planner_POC-Log_Shp";
            begin
                // if "Quantity to Load" <> 0 then begin
                //     TripPlanner.Reset();
                //     TripPlanner.SetRange("Call-Off No.", "Call-Off No.");
                //     if TripPlanner.FindLast() then begin
                //         "No. of Trips/Equipment" := "No. of Trips/Equipment" + 1;
                //     end else
                //         "No. of Trips/Equipment" := 1;
                // end;
            end;
        }
        // field(16; "Units of Packages"; Decimal)
        // {
        //     Caption = 'Units of Packages';
        //     DataClassification = ToBeClassified;
        // }
        field(17; "Contract/Requested Quantity"; Decimal)
        {
            Caption = 'Contract/Requested Quantity';
        }
        field(18; "Delivered Quantity"; Decimal)
        {
            Caption = 'Delivered Quantity';
        }
        field(19; "Undelivered Quantity"; Decimal)
        {
            Caption = 'Undelivered Quantity';
        }
        field(20; "Loading Location"; Code[20])
        {
            Caption = 'Loading Location';
        }
        field(21; Bulkers; Text[50])
        {
            Caption = 'Bulkers';
        }
        field(22; "FJB Tank No."; Code[20])
        {
            Caption = 'FJB Tank No.';
        }
        field(23; "MPOB Status "; Text[20])
        {
            Caption = 'MPOB Status ';
        }
        field(24; Transporter; Code[20])
        {
            Caption = 'Transporter';
        }
        field(25; "Vehicle/Equipment No."; Code[20])
        {
            Caption = 'Vehicle/Equipment No.';
        }
        field(26; "Seal No."; Code[20])
        {
            Caption = 'Seal No.';
        }
        field(27; "Trips Arrangement "; Integer)
        {
            Caption = 'Trips Arrangement ';
        }
        field(28; "Forwarding Agent"; Code[20])
        {
            Caption = 'Forwarding Agent';
        }
        field(29; "PI Status"; Text[20])
        {
            Caption = 'PI Status';
        }
        field(30; "K2 No."; Code[20])
        {
            Caption = 'K2 No.';
        }
        field(31; "Date Receipt Original K2"; Date)
        {
            Caption = 'Date Receipt Original K2';
        }
        field(32; "CCP Agent"; Code[20])
        {
            Caption = 'CCP Agent';
        }
        field(33; "CCP No. Status"; Text[20])
        {
            Caption = 'CCP No. Status';
        }
        field(34; "Finance Approval Status"; Text[20])
        {
            Caption = 'Finance Approval Status';
        }
        field(35; "Sales Costing (Trans&Serv)"; Decimal)
        {
            Caption = 'Sales Costing (Transport & Service)';
        }
        field(36; "Estimated Costing (Trans&Serv)"; Decimal)
        {
            Caption = 'Estimated Costing (Transport & Service)';
        }
        field(37; "Actual Costing "; Decimal)
        {
            Caption = 'Actual Costing ';
        }
        field(38; "WB Ticket No."; Code[20])
        {
            Caption = 'WB Ticket No.';
        }
        field(39; "Actual Date Truck In"; Date)
        {
            Caption = 'Actual Date Truck In';
        }
        field(40; "Date Loaded"; Date)
        {
            Caption = 'Date Loaded';
        }
        field(41; "Actual Date Truck Out"; Date)
        {
            Caption = 'Actual Date Truck Out';
        }
        field(42; "Planned Date Truck In"; Date)
        {
            Caption = 'Planned Date Truck In';
        }
        field(43; "Planned Date Truck Out"; Date)
        {
            Caption = 'Planned Date Truck Out';
        }
        field(44; "Quantity Loaded"; Decimal)
        {
            Caption = 'Quantity Loaded';
        }
        field(45; "Pre-Advise Status to Frwd Agt"; Text[20])
        {
            Caption = 'Pre-Advise Status to Forwarding Agent';
        }
        field(46; "VGM Cut Off Time"; Time)
        {
            Caption = 'VGM Cut Off Time';
        }
        field(47; "VGM Status to Port or Frwd Agt"; Text[20])
        {
            Caption = 'VGM Status to Port or Forwarding Agent';
        }
        field(48; "VGM Status to Carr or Frht Agt"; Text[20])
        {
            Caption = 'VGM Status to Carrier or Freight Agent';
        }
        field(49; "Flexibag Tare Weight"; Decimal)
        {
            Caption = 'Flexibag Tare Weight';
        }
        field(50; "Gross Weight"; Decimal)
        {
            Caption = 'Gross Weight';
        }
        field(51; "Net Weight"; Decimal)
        {
            Caption = 'Net Weight';
        }
        field(52; "Tare Weight"; Decimal)
        {
            Caption = 'Tare Weight';
        }
        field(53; "No. of Pallets"; Integer)
        {
            Caption = 'No. of Pallets';
        }
        field(54; "No. of Packages"; Integer)
        {
            Caption = 'No. of Packages';
        }
        field(55; "Equipment Type"; Option)
        {
            // Caption = 'Equipment Type';
            //TMY/Samia//021023//Sales call off equipment type is changed to option
            Caption = 'Vehicle/Equipment Type';
            OptionMembers = " ","Lorry","Tanker","Isotank","Container","Flexibags";
        }
        field(66; "Booking No."; Code[20])
        {
            Caption = 'Booking No.';
            DataClassification = ToBeClassified;
        }
        field(67; "Booking Line No."; Integer)
        {
            Caption = 'Booking Line No.';
            DataClassification = ToBeClassified;
        }
        field(16; "No. of Inspection"; Integer)
        {
            Caption = 'No. of Inspection';
            Editable = false;
        }
        field(56; "Document No."; Code[20])
        {
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(57; "Spec ID"; Code[20])
        {
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(58; "Qty. Sending To Quality"; Decimal)
        {
            Description = 'QC1.00';
            DataClassification = CustomerContent;
            BlankZero = true;
            MinValue = 0;
        }
        field(59; "Qty. Sent To Quality"; Decimal)
        {
            Description = 'QC1.00';
            DataClassification = CustomerContent;
            BlankZero = true;
            MinValue = 0;
            Editable = false;
        }
        field(60; "Qty. Sending To Quality(R)"; Decimal)
        {
            Description = 'QC1.00';
            DataClassification = CustomerContent;
            BlankZero = true;
            MinValue = 0;
        }
        field(64; "Quantity Accepted"; Decimal)
        {
            Description = 'QC1.00';
            FieldClass = FlowField;
            CalcFormula = Sum("Quality Ledger Entry".Quantity WHERE("Order No." = FIELD("Sales Order No."), "Sales Line No" = FIELD("Sales Order Line No."), "Entry Type" = FILTER(Accepted)));
            BlankZero = true;
            Editable = false;
        }
        field(65; "Quantity Rework"; Decimal)
        {
            Description = 'QC1.00';
            FieldClass = FlowField;
            CalcFormula = Sum("Quality Ledger Entry"."Remaining Quantity" WHERE("Order No." = FIELD("Sales Order No."), "Sales Line No" = FIELD("Sales Order Line No."), "Entry Type" = FILTER(Rework)));
            BlankZero = true;
            Editable = false;
        }
        field(63; "QC Enabled"; Boolean)
        {
            Description = 'QC1.00';
            DataClassification = CustomerContent;
        }
        field(62; "Quantity Rejected"; Decimal)
        {
            Description = 'QC1.00';
            FieldClass = FlowField;
            CalcFormula = Sum("Quality Ledger Entry".Quantity WHERE("Order No." = FIELD("Sales Order No."), "Sales Line No" = FIELD("Sales Order Line No."), "Entry Type" = FILTER(Reject)));
            BlankZero = true;
            Editable = false;
        }
        field(61; "Quality Before Receipt"; Boolean)
        {
            Description = 'QC1.00';
            DataClassification = CustomerContent;
        }
    }
    keys
    {
        key(PK; "Document No.", "Booking No.", "Call-Off No.", "Entry No.")
        {
            Clustered = true;
        }
        key(PK2; "Document No.", "Booking Line No.")
        {

        }
    }

}


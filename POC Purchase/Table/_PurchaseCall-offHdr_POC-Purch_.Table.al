table 50704 "PurchaseCall-offHdr_POC-Purch"
{
    Caption = 'Purchase Call-off Hdr_POC-Purch';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Call-off No."; Code[20])
        {
            Caption = 'Purchase Call-off Header';
        }
        field(2; "Call-off Date"; Date)
        {
            Caption = 'Call-off Date';
        }
        field(3; "Purchase PIC"; Code[20])
        {
            Caption = 'Purchase PIC';
        }
        field(4; "Receive From"; Text[100])
        {
            Caption = 'Receive From (Address 1)';
        }
        field(5; "Pay To"; Text[100])
        {
            Caption = 'Pay To';
        }
        field(6; "Lot No"; Code[20])
        {
            Caption = 'Lot No';
        }
        field(7; "Contract No."; Code[20])
        {
            Caption = 'Contract/Blanket PO No.';
        }
        field(8; "Vendor Name"; Text[100])
        {
            Caption = 'Vendor Name';
        }
        // field(9; "Combined Quantity per Shipment"; Decimal)
        // {
        //     Caption = 'Combined Quantity per Shipment';
        // }
        field(10; "Vendor PO"; Text[35])
        {
            Caption = 'Vendor PO';
        }
        field(11; "Vendor PO Date"; Date)
        {
            Caption = 'Vendor PO Date';
        }
        field(12; "Item No"; Code[20])
        {
            Caption = 'Item No';
        }
        field(13; Description; Text[100])
        {
            Caption = 'Description';
        }
        field(14; "Description 2"; Text[50])
        {
            Caption = 'Description 2';
        }
        field(15; Quantity; Decimal)
        {
            Caption = 'Quantity';
        }
        field(16; "Shipping Method"; Code[20])
        {
            Caption = 'Shipping Method';
        }
        field(17; "Equipment type"; Code[20])
        {
            Caption = 'Equipment type';
        }
        field(18; "Number of Equipment"; Integer)
        {
            Caption = 'Number of Equipment';
        }
        // field(19; "Freight Costing(per Equipment)"; Integer)
        // {
        //     Caption = 'Freight Costing (per Equipment)';
        // }
        field(20; Destination; Text[35])
        {
            Caption = 'Destination';
        }
        field(21; "Requested Delivery Date"; Date)
        {
            Caption = 'Requested Delivery Date';
        }
        field(22; "Requested Arrival Date"; Date)
        {
            Caption = 'Requested Arrival Date';
        }
        field(23; "Payment Terms"; Code[20])
        {
            Caption = 'Payment Terms';
        }
        field(24; "Payment Status"; Text[20])
        {
            Caption = 'Payment Status';
            //TableRelation = "Payment Status_POC-Purchase".Code;
        }
        // field(25; "Cargo Readiness (LTO)"; Date)
        // {
        //     Caption = 'Cargo Readiness (LTO)';
        // }
        field(26; Remarks; Text[150])
        {
            Caption = 'Remarks';
        }
        field(27; "Purchase Order No."; Code[20])
        {
            Caption = 'Purchase Order No.';
        }
        field(28; "Purchase Line No."; Integer)
        {
            Caption = 'Purchase Line No.';
        }
        // field(29; "Booking No"; Code[20])
        // {
        //     Caption = 'Booking No';
        // }
        // field(30; "Booking Line No"; Integer)
        // {
        //     Caption = 'Booking Line No';
        // }
        field(31; "Responsible Department"; Code[20])
        {
            Caption = 'Responsible Department';
        }
        field(32; "Marking No"; Code[20])
        {
            Caption = 'Marking No';
        }
        field(33; "Other Comments No"; Code[20])
        {
            Caption = 'Other Comments No';
        }
        field(34; "Packing Description"; Text[35])
        {
            Caption = 'Packing Description';
        }
        field(35; "Specification ID"; Code[20])
        {
            Caption = 'Specification ID';
        }
        // field(36; "Incoterm Destination"; Text[50])
        // {
        //     Caption = 'Incoterm Destination';
        // }
        // field(37; "HS Code"; Code[20])
        // {
        //     Caption = 'HS Code';
        // }
        field(38; "Type"; Option)
        {
            Caption = 'Type';
            OptionMembers = "Export","Local";
        }
        // field(39; "Final Destination"; Text[50])
        // {
        //     Caption = 'Final Destination';
        // }
        // field(40; "Port of Loading"; Text[50])
        // {
        //     Caption = 'Port of Loading';
        // }
        // field(41; "Port of discharge"; Text[50])
        // {
        //     Caption = 'Port of discharge';
        // }
        field(42; Acknowledge; Boolean)
        {
            Caption = 'Acknowledge';
        }
        field(43; Department; Code[20])
        {
            Caption = 'Department';
        }
        field(44; Updated; Boolean)
        {
            Caption = 'Updated';
        }
        field(45; "Last Updated"; DateTime)
        {
            Caption = 'Last Updated';
        }
        field(46; "Address 2"; Text[50])
        {
            Caption = 'Address 2';
        }
        field(47; "City"; Text[30])
        {
            Caption = 'City';
        }
        field(48; "State"; Text[30])
        {
            Caption = 'State';
        }
        field(49; "Postcode"; Code[20])
        {
            Caption = 'Postcode';
        }
        field(50; "Vendor No."; Code[20])
        {
            Caption = 'Vendor No.';
        }
        field(51; "Balance Quantity"; Decimal)
        {
            Caption = 'Balance Quantity';
        }
        field(52; "Warehouse Location"; Code[20])
        {
            Caption = 'Warehouse Location';
        }
        field(9; "Ready for Trip"; Boolean)
        {
            DataClassification = ToBeClassified;
            Caption = 'Ready for Trip';
            Editable = false;
        }
        field(19; "Purch. Trip Planner No."; Code[20])
        {
            DataClassification = ToBeClassified;
            Caption = 'Purch. Trip Planner No.';
            Editable = false;
        }
        field(25; "Trip Plan Status"; Enum "Trip Plan Status")
        {
            DataClassification = ToBeClassified;
            Caption = 'Trip Plan Status';
        }
        field(29; "No. of Inspection"; Integer)
        {
            Caption = 'No. of Inspection';
            Editable = false;
        }
    }
    keys
    {
        key(PK; "Call-off No.")
        {
            Clustered = true;
        }
    }
    trigger OnDelete()
    var
        PurchLine: Record "Purchase Line";
        PurchTripPlanner: Record "PurchaseTripPlanner_POC-Purch";
    begin
        PurchLine.SetRange("Call-Off No", Rec."Call-off No.");
        if PurchLine.FindFirst() then begin
            Clear(PurchLine."Call-Off No");
            PurchLine."Call-Off Created" := false;
            PurchLine.Modify();
        end;
        PurchTripPlanner.SetRange("Call Off No", Rec."Call-off No.");
        if PurchTripPlanner.FindSet() then PurchTripPlanner.DeleteAll();
    end;
}

table 50705 "PurchaseTripPlanner_POC-Purch"
{
    Caption = 'PurchaseTripPlanner_POC-Purch';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "No. of Trips/ Equipment"; Integer)
        {
            Caption = 'No. of Trips/ Equipment';
            Editable = false;
        }
        field(2; "Receive From"; Text[100])
        {
            Caption = 'Receive From(Address 1)';
        }
        field(3; "Contract No"; Code[20])
        {
            Caption = 'Contract/Blanket PO No.';
        }
        field(4; "Call Off No"; Code[20])
        {
            Caption = 'Call Off No';
        }
        field(5; "Purchase Order No."; Code[20])
        {
            Caption = 'Purchase Order No.';
        }
        field(6; "Purchase Order Line No."; Integer)
        {
            Caption = 'Purchase Order Line No.';
        }
        field(7; "Blanket Purchase Line No."; Integer)
        {
            Caption = 'Blanket Purchase Order Line No.';
        }
        field(8; "Entry No"; Integer)
        {
            Caption = 'Entry No';
        }
        field(9; "Vendor PO No."; Code[20])
        {
            Caption = 'Vendor PO No.';
        }
        field(10; "HS Code"; Code[20])
        {
            Caption = 'HS Code';
        }
        field(11; Description; Text[100])
        {
            Caption = 'Description';
        }
        field(12; "Description 2"; Text[50])
        {
            Caption = 'Description 2';
        }
        field(13; "Product Type"; Option)
        {
            Caption = 'Product Type';
            OptionMembers = "DG","Non-DG";
        }
        field(14; "Packaging Description"; Text[35])
        {
            Caption = 'Packaging Description';
        }
        field(15; "Quantity to Un-load"; Decimal)
        {
            Caption = 'Quantity to Un-load';

            trigger OnValidate()
            var
            //CallOff: record "PurchaseCall-offHdr_POC-Purch";
            begin
                if Rec."Quantity to Un-load" = 0.00 then
                    Error('The Quantity to Un-load cannot be 0.00')
                else begin
                    CallOff.Reset();
                    CallOff.SetRange("Call-off No.", Rec."Call Off No");
                    if CallOff.FindFirst() then begin
                        if TotalQuantity > CallOff.Quantity then //Error('Cannot exceed the quantity in header');
                            Rec.FieldError("Quantity to Un-load", 'Cannot exceed the quantity in header');
                    end;
                end;
            end;
        }
        field(16; "Units of Packages"; Decimal)
        {
            Caption = 'Units of Packages';
        }
        field(17; "Contract/  Requested Quantity"; Decimal)
        {
            Caption = 'Contract/  Requested Quantity';
        }
        field(18; "Delivered Quantity"; Decimal)
        {
            Caption = 'Delivered Quantity';
        }
        field(19; "Undelivered Quantity"; Decimal)
        {
            Caption = 'Undelivered Quantity';
        }
        field(20; "Unloading Location"; Code[20])
        {
            Caption = 'Unloading Location';
        }
        field(21; Bulkers; Text[50])
        {
            Caption = 'Bulkers';
        }
        field(22; "FJB Tank No"; Code[20])
        {
            Caption = 'FJB Tank No';
        }
        field(23; "MPOB Status"; Text[20])
        {
            Caption = 'MPOB Status';
        }
        field(24; Transporter; Code[20])
        {
            Caption = 'Transporter';
        }
        field(25; "Vehicle/ Equipment No"; Code[20])
        {
            Caption = 'Vehicle/ Equipment No';
        }
        field(26; "Seal No"; Code[20])
        {
            Caption = 'Seal No';
        }
        field(27; "Trips Arrangement"; Integer)
        {
            Caption = 'Trips Arrangement';
        }
        field(28; "Forwarding Agent"; Code[20])
        {
            Caption = 'Forwarding Agent';
        }
        field(29; "PI Status"; Text[20])
        {
            Caption = 'PI Status';
        }
        field(30; "K2 No"; Code[20])
        {
            Caption = 'K2 No';
        }
        field(31; "Date Receipt Original K2"; Date)
        {
            Caption = 'Date Receipt Original K2';
        }
        field(32; "CCP Agent"; Code[20])
        {
            Caption = 'CCP Agent';
        }
        field(33; "CCP No Status"; Text[20])
        {
            Caption = 'CCP No Status';
        }
        field(34; "Finance Approval Status"; Text[20])
        {
            Caption = 'Finance Approval Status';
        }
        field(35; "PurchCosting(Trnsprt&Service)"; Decimal)
        {
            Caption = 'Purchase Costing (Transport & Service)';
        }
        field(36; "EstimatedCosting(Trnsprt&Srvc)"; Decimal)
        {
            Caption = 'Estimated Costing (Transport & Service)';
        }
        field(37; "Actual Costing "; Decimal)
        {
            Caption = 'Actual Costing ';
        }
        field(38; "WB Ticket No"; Code[20])
        {
            Caption = 'WB Ticket No';
        }
        field(39; "Actual Date Truck in"; Date)
        {
            Caption = 'Actual Date Truck in';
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
        field(45; "Pre-AdviseStatustoForwardAgent"; Text[20])
        {
            Caption = 'Pre-Advise Status to Forwarding Agent';
        }
        field(46; "VGM Cut Off Time"; Time)
        {
            Caption = 'VGM Cut Off Time';
        }
        field(47; "VGMStatustoPort/ForwardAgent"; Text[20])
        {
            Caption = 'VGM Status to Port or Forwarding Agent';
        }
        field(48; "VGMStatustoCarrier/FreightAgnt"; Text[20])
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
        field(55; "Equipment Type"; Code[20])
        {
            Caption = 'Equipment Type';
        }
        field(56; "Address 2"; Text[50])
        {
            Caption = 'Address 2';
        }
        field(57; "City"; Text[30])
        {
            Caption = 'City';
        }
        field(58; "State"; Text[30])
        {
            Caption = 'State';
        }
        field(59; "Postcode"; Code[20])
        {
            Caption = 'Postcode';
        }
        field(60; "Bin Code"; Code[20])
        {
            Caption = 'Bin Code';
        }
        field(61; "Release"; Boolean)
        {
            Caption = 'Release';
            Editable = false;
        }
        field(62; "Status"; Option)
        {
            Caption = 'Status';
            OptionMembers = "Pending","Complete";
            trigger OnValidate()
            begin
                if Status = Status::Complete then
                    Release := true
                else
                    Release := false;
            end;
        }
        field(63; "No. of Inspection"; Integer)
        {
            Caption = 'No. of Inspection';
            Editable = false;
        }
    }
    keys
    {
        key(PK; "Call Off No", "Entry No")
        {
            Clustered = true;
        }
        //key(Key1; "No. of Trips/ Equipment") { }
    }
    var
        PurchTripPlanner: Record "PurchaseTripPlanner_POC-Purch";
        CallOff: Record "PurchaseCall-offHdr_POC-Purch";
        TotalQuantity: Decimal;
        "Un-loadQuantityError": Label 'Quantity to Un-load exceed the quantity in call-off';

    trigger OnInsert()
    begin
        //nak kira total
        Clear(TotalQuantity);
        PurchTripPlanner.SetRange("Call Off No", Rec."Call Off No");
        if PurchTripPlanner.FindFirst() then begin
            repeat
                TotalQuantity += PurchTripPlanner."Quantity to Un-load";
            until PurchTripPlanner.Next() = 0;
            TotalQuantity += "Quantity to Un-load";
        end;
        //validate quantity
        if "Quantity to Un-load" = 0 then
            rec.Validate("Quantity to Un-load")
        else
            rec.Validate("Quantity to Un-load");
        CallOff.SetRange("Call-off No.", Rec."Call Off No");
        if CallOff.FindFirst() then begin
            PurchTripPlanner.Reset();
            PurchTripPlanner.SetCurrentKey("No. of Trips/ Equipment");
            PurchTripPlanner.SetRange("Call Off No", CallOff."Call-off No.");
            if PurchTripPlanner.FindLast() then begin
                "No. of Trips/ Equipment" := PurchTripPlanner."No. of Trips/ Equipment" + 1;
                CallOff."Number of Equipment" := PurchTripPlanner.Count() + 1;
                CallOff.Modify();
            end
            else begin
                "No. of Trips/ Equipment" := 1;
                CallOff."Number of Equipment" := 1;
                CallOff.Modify();
            end;
        end;
    end;

    trigger OnModify()
    var
        TotalDeliveredQuantity: Decimal;
    begin
        Clear(TotalQuantity);
        PurchTripPlanner.SetRange("Call Off No", Rec."Call Off No");
        if PurchTripPlanner.FindFirst() then begin
            repeat
                TotalQuantity += PurchTripPlanner."Quantity to Un-load";
            until PurchTripPlanner.Next() = 0;
            TotalQuantity += "Quantity to Un-load" - xRec."Quantity to Un-load";
        end;
        if "Quantity to Un-load" = 0 then
            rec.Validate("Quantity to Un-load")
        else
            rec.Validate("Quantity to Un-load");
        // CallOff.SetRange("Call-off No.", Rec."Call Off No");
        // if CallOff.FindFirst() then begin
        //     if CallOff."Number of Equipment" = 0 then begin
        //         Rec."No. of Trips/ Equipment" := 1;
        //         CallOff."Number of Equipment" := PurchTripPlanner.Count();
        //         CallOff.Modify();
        //     end;
        // end;
        if Rec."Delivered Quantity" <> xRec."Delivered Quantity" then begin
            TotalDeliveredQuantity := 0;
            PurchTripPlanner.Reset();
            PurchTripPlanner.SetRange("Call Off No", Rec."Call Off No");
            if PurchTripPlanner.FindFirst() then begin
                repeat
                    TotalDeliveredQuantity += PurchTripPlanner."Delivered Quantity";
                until PurchTripPlanner.Next() = 0;
                TotalDeliveredQuantity += "Delivered Quantity" - xRec."Delivered Quantity";
                CallOff.Reset();
                CallOff.SetRange("Call-off No.", Rec."Call Off No");
                if CallOff.FindFirst() then begin
                    if TotalDeliveredQuantity > CallOff.Quantity then
                        Error('Total Delivered Quantity exceed the quantity in Purchase call-Off Header.')
                    else begin
                        CallOff."Balance Quantity" := CallOff.Quantity - TotalDeliveredQuantity;
                        CallOff.Modify();
                    end;
                end;
            end;
        end;
    end;

    trigger OnDelete()
    begin
        CallOff.Reset();
        CallOff.SetRange("Call-off No.", Rec."Call Off No");
        if CallOff.FindFirst() then begin
            PurchTripPlanner.SetRange("Call Off No", CallOff."Call-off No.");
            if PurchTripPlanner.FindFirst() then begin
                CallOff."Number of Equipment" := PurchTripPlanner.Count() - 1;
                CallOff.Modify();
            end
            else begin
                CallOff."Number of Equipment" := 0;
                CallOff.Modify();
            end
        end;
    end;
}

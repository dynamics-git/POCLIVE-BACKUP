tableextension 50007 "Whse. Shipment Line Ext" extends "Warehouse Shipment Line"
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
        field(50023; "Freight"; Decimal) //ask : for text length, is flowfield from sales header?
        {
            Caption = 'Freight';
            DataClassification = ToBeClassified;
        }
        field(27003118; "Insurance"; Decimal) //TMY/Samia//260923
        {
            // Caption = 'Insurance';
            Caption = 'Insurance'; //TMY/Samia//210923
            DataClassification = ToBeClassified;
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
            Editable = true;
            trigger OnValidate()
            begin

                If Rec."Overship Qty" = 0 then begin
                    if Confirm('Would you like to reset it back to the original quantity?', true) then begin
                        UpdateOvershipmentQty();
                    end;
                end
                else begin
                    if Confirm('Do you continue Over Shipment on this line?', true) then begin
                        UpdateOvershipmentQty();
                    end;
                end;


            end;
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


    procedure UpdateOvershipmentQty()
    var
        SalesAndRecivables: Record "Sales & Receivables Setup";
    begin
        SalesAndRecivables.get();
        If Not SalesAndRecivables."Overshipment Enable" then Error('Overshipent not enabled in Sales & Receivables Setup.');
        If not Overshiped then begin
            Rec."Original Qty" := Rec.Quantity;
            Rec."Original Qty (Base)" := Rec."Qty. (Base)";
        end;
        OnBeforeOverShipment();


        Rec.Overshiped := true;

        UpdateShipmentLine();

        UpdateReservationEntry();

        OnAfterOverShipment();

    end;


    local procedure OnBeforeOverShipment()
    var
        AllowedRange: Decimal;
        SalesLine: Record "Sales Line";
        Customer: Record Customer;
    begin

        //Checking cust qty required or not.
        SalesLine.SetRange("Document Type", SalesLine."Document Type"::Order);
        Salesline.SetRange("Document No.", Rec."Source No.");
        Salesline.SetRange("Line No.", Rec."Source Line No.");
        IF SalesLine.FindFirst() then begin
            If SalesLine."Sell-to Customer No." <> '' then begin
                Customer.Reset();
                Customer.SetRange("No.", SalesLine."Sell-to Customer No.");
                If Customer.FindFirst() then begin
                    If Customer."Over Shipment" then begin
                        If Rec."Cust WB Qty" = 0 then Error('Cust. WB Qty must have value for this customer.');
                    end;
                end;
            end;
        end;



        Clear(AllowedRange);
        If Rec."Overship Qty" < 0 then begin

            AllowedRange := Rec."Qty. Shipped";
            //18 + -8 = 10 <= 10
            If (Rec.Quantity + Rec."Overship Qty") <= Rec."Qty. Shipped" then Error('You cannot have a quantity less than the quantity already shipped.');
        end;



    end;

    local procedure UpdateShipmentLine()
    var
        UOM: Record "Item Unit of Measure";
    begin
        UOM.Get(Rec."Item No.", Rec."Unit of Measure Code");

        If Rec."Overship Qty" = 0 then begin
            Rec."Qty. Outstanding" := ((Rec."Original Qty" + Rec."Overship Qty") - Rec."Qty. Shipped");
            Rec."Qty. Outstanding (Base)" := "Qty. Outstanding" * UOM."Qty. per Unit of Measure";

            // IF Rec.Quantity >= Rec."Original Qty" then begin
            Rec.Quantity := (Rec."Original Qty" + Rec."Overship Qty");
            Rec."Qty. (Base)" := Rec.Quantity * UOM."Qty. per Unit of Measure";
            // end;

        end else begin
            Rec."Qty. Outstanding" := ((Rec.Quantity + Rec."Overship Qty") - Rec."Qty. Shipped");
            Rec."Qty. Outstanding (Base)" := "Qty. Outstanding" * UOM."Qty. per Unit of Measure";


            // IF Rec.Quantity >= Rec."Original Qty" then begin
            Rec.Quantity := (Rec.Quantity + Rec."Overship Qty");
            Rec."Qty. (Base)" := Rec.Quantity * UOM."Qty. per Unit of Measure";
            // end;

            // rec.Validate("Qty. Outstanding");
            // rec.Validate("Qty. Outstanding (Base)");
            // rec.Validate(Quantity);
            // rec.Validate("Qty. (Base)");
        end;

        // Rec.Validate("Qty. to Ship", Rec."Qty. Outstanding");

        Rec.Modify();
    end;

    local procedure UpdateReservationEntry()
    var
        ReservEntr: Record "Reservation Entry";
    begin
        ReservEntr.Reset();
        ReservEntr.SetRange("Source ID", Rec."Source No.");
        ReservEntr.SetRange("Source Ref. No.", Rec."Source Line No.");
        ReservEntr.SetRange("Item No.", Rec."Item No.");
        If ReservEntr.FindSet() then begin
            repeat
                ReservEntr.Validate("Quantity (Base)", -Rec."Qty. Outstanding (Base)");
                ReservEntr.Modify();
            until ReservEntr.Next() = 0;
        end;
    end;

    local procedure OnAfterOverShipment()
    begin
        IF Rec."Original Qty" = Rec.Quantity then
            Rec.Overshiped := false;
        Rec.Modify();
        AdjustSalesLine();

    end;

    local procedure AdjustSalesLine()
    var
        SalesLine: Record "Sales Line";
        SalesHdr: Record "Sales Header";
        UOM: Record "Item Unit of Measure";
    begin
        SalesLine.Reset();
        SalesLine.SetRange("Document Type", SalesLine."Document Type"::Order);
        SalesLine.SetRange("Document No.", Rec."Source No.");
        SalesLine.SetRange("Line No.", Rec."Source Line No.");
        if SalesLine.FindFirst() then begin
            SalesHdr.Reset();
            SalesHdr.SetRange("No.", salesLine."Document No.");
            if SalesHdr.FindFirst() then begin
                SalesHdr.PerformManualReopen(salesHdr);

                SalesLine."Original Qty" := Rec."Original Qty";
                SalesLine."Original Qty (Base)" := Rec."Original Qty (Base)";

                SalesLine.Quantity := Rec.Quantity;
                SalesLine."Quantity (Base)" := Rec."Qty. (Base)";
                SalesLine."Outstanding Quantity" := Rec."Qty. Outstanding";
                SalesLine."Outstanding Qty. (Base)" := Rec."Qty. Outstanding (Base)";
                SalesLine."Whse. Outstanding Qty." := Rec."Qty. Outstanding";
                SalesLine."Whse. Outstanding Qty. (Base)" := Rec."Qty. Outstanding (Base)";

                SalesLine."Overship Qty" := Rec."Overship Qty";
                SalesLine.Overshiped := Rec.Overshiped;

                SalesLine.Modify();


                SalesHdr.PerformManualRelease();
            End;
        End;

    end;

}
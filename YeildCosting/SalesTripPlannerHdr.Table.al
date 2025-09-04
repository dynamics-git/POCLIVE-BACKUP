table 50015 "Sales Trip Plan Header"
{
    DataClassification = ToBeClassified;

    fields
    {
        field(1; Code; Code[20])
        {
            DataClassification = ToBeClassified;
            Caption = 'No.';

        }
        field(2; "Booking No"; Code[20])
        {
            DataClassification = ToBeClassified;
            Caption = 'Booking No.';
            TableRelation = "Booking Header_POC-Log_Shp";

            trigger OnValidate()
            var
                bookingHdr: Record "Booking Header_POC-Log_Shp";
                TripPlan: Record "Sales Trip Plan Header";
                tripline: Record "Sales_Trip_Planner_POC-Log_Shp";

            begin
                TripPlan.Reset();
                TripPlan.SetRange("Booking No", rec."Booking No");
                if TripPlan.FindFirst() then begin
                    Error('This booking No. is already used in another Trip Plan');
                end;
                bookingHdr.Reset();
                bookingHdr.SetRange("Booking No.", Rec."Booking No");
                if bookingHdr.FindFirst() then begin
                    rec."GMP+" := bookingHdr."GMP+";
                    rec.Modify();
                end;
                tripline.Reset();
                tripline.SetRange("Booking No.", rec."Booking No");
                if tripline.FindFirst() then
                    bookingHdr.Reset();
                bookingHdr.SetRange("Booking No.", tripline."Booking No.");
                if bookingHdr."Dangerous Goods" = true then
                    repeat
                        tripline."Product Type" := tripline."Product Type"::DG;
                    until tripline.Next() = 0;
            end;
        }
        field(3; "Document Date"; Date)
        {
            DataClassification = ToBeClassified;
            Caption = 'Document Date';
        }
        field(4; "Carrier Booking No."; Text[50])
        {
            DataClassification = ToBeClassified;
            Caption = 'Carrier Booking No.';
        }
        field(5; "Agent Booking No."; Text[50])
        {
            DataClassification = ToBeClassified;
            Caption = 'Agent Booking No.';
        }
        field(6; "Total Booking Qty."; Decimal)
        {
            Caption = 'Total Booking Qty.';
            FieldClass = FlowField;
            CalcFormula = sum("Sales_Trip_Planner_POC-Log_Shp"."Quantity Loaded" where("Booking No." = field("Booking No")));
        }
        field(7; "Total Out Standing Qty."; Decimal)
        {
            Caption = 'Total Out Standing Qty.';
            FieldClass = FlowField;
            CalcFormula = sum("Sales_Trip_Planner_POC-Log_Shp"."Undelivered Quantity" where("Booking No." = field("Booking No")));
        }

        //TMY / AYAN / 200225 / adding boolean fields for report
        field(60118; "GMP+"; Boolean)
        {
            Caption = 'GMP +';
            DataClassification = ToBeClassified;
        }
    }

    keys
    {
        key(Key1; Code)
        {
            Clustered = true;
        }
    }

    var
        myInt: Integer;

    trigger OnInsert()
    var
        SalesRcvSetup: Record "Sales & Receivables Setup";
        NoSeriesMgt: Codeunit NoSeriesManagement;
    begin
        SalesRcvSetup.Get();
        SalesRcvSetup.TestField("Trip Plan Nos.");
        if Code = '' then begin
            Code := NoSeriesMgt.GetNextNo(SalesRcvSetup."Trip Plan Nos.", WorkDate(), true);
            "Document Date" := WorkDate();
        end;
    end;

    trigger OnModify()
    begin

    end;

    trigger OnDelete()
    begin

    end;

    trigger OnRename()
    begin

    end;


}
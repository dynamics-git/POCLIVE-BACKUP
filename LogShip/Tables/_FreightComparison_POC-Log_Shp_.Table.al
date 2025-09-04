table 50256 "FreightComparison_POC-Log_Shp"
{
    Caption = 'FreightComparison_POC-Log_Shp';
    DataClassification = CustomerContent;

    fields
    {
        field(1; Department; Text[20])
        {
            Caption = 'Department';
        }
        field(2; "Equipment Type"; Code[20])
        {
            Caption = 'Equipment Type';
            TableRelation = "Equipment Type_POC-Log_Shp";
        }
        field(3; Rate; Decimal)
        {
            Caption = 'Rate';
        }
        field(4; "Date Quote"; Date)
        {
            Caption = 'Date Quote';
        }
        field(5; "Tank Operator/Agent"; Text[100])
        {
            Caption = 'Tank Operator/Agent';
        }
        field(6; Liner; Text[100])
        {
            Caption = 'Liner';
        }
        field(7; "Port of Loading"; Code[50])
        {
            Caption = 'Port of Loading';
        }
        field(8; "Port of Discharge"; Code[50])
        {
            Caption = 'Port of Discharge';
        }
        field(9; "Final Destination/Terminal"; Code[50])
        {
            Caption = 'Final Destination/Terminal';
        }
        field(10; Country; Text[50])
        {
            Caption = 'Country';
        }
        field(11; "Valid From"; Date)
        {
            Caption = 'Valid From';
        }
        field(12; "Valid To"; Date)
        {
            Caption = 'Valid To';
        }
        field(13; "MISC Surcharge"; Text[50])
        {
            Caption = 'MISC Surcharge';
        }
        field(14; Remarks; Text[50])
        {
            Caption = 'Remarks';
        }
        field(15; "Vendor No."; Code[20])
        {
            Caption = 'Vendor No.';
        }
        field(16; "Archieve"; Boolean)
        {
            Caption = 'Archieve';
        }
        field(17; Code; Code[20])
        {
            Caption = 'Code';
            DataClassification = ToBeClassified;

        }
        field(18; "Vendor Name"; Text[100])
        {
            Caption = 'Vendor Name';
            DataClassification = ToBeClassified;
        }
        field(19; Buffering; Integer)
        {
            Caption = 'Buffering';
            DataClassification = ToBeClassified;
        }
        field(20; Region; Code[20])
        {
            Caption = 'Region';
            DataClassification = ToBeClassified;
        }
        field(21; "No. Series"; Code[20])
        {
            Caption = 'No. Series';
        }

    }
    keys
    {
        key(PK; Code)
        {
            Clustered = true;
        }
    }
    // var
    //     NoSeriesMgt: Codeunit NoSeriesManagement;
    //     NoSeries: Record "No. Series";
    //     Newnoseries: Code[20];

    // trigger OnInsert()
    // var
    // begin
    //     if Code = '' then begin
    //         NoSeriesMgt.InitSeries('POC-LOG_SHP_FC', '', Today(), Code, Newnoseries);
    //     end;
    // end;

    procedure AssistEdit(OldFreightComparision: Record "FreightComparison_POC-Log_Shp"): Boolean
    var
        IsHandled: Boolean;
    begin
        SalesSetup.get();
        SalesSetup.TESTFIELD("Freight Comparision Nos.");
        if NoSeriesMgt.SelectSeries(SalesSetup."Freight Comparision Nos.", OldFreightComparision."No. Series", "No. Series") then begin
            NoSeriesMgt.SetSeries(Code);
            exit(true);
        end;
    end;

    trigger OnInsert()
    var
    begin
        if Code = '' then begin
            SalesSetup.Get();
            SalesSetup.TestField("Booking_POC-Shp_Log Nos.");
            NoSeriesMgt.InitSeries(SalesSetup."Freight Comparision Nos.", SalesSetup."Booking_POC-Shp_Log Nos.", 0D, Code, SalesSetup."Freight Comparision Nos.");
        end;
    end;

    var
        SalesSetup: Record "Sales & Receivables Setup";
        NoSeriesMgt: Codeunit NoSeriesManagement;
}

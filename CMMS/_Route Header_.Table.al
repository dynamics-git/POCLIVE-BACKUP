table 50205 "Route Header"
{
    Caption = 'Route Header';
    DataClassification = ToBeClassified;
    LookupPageId = Routes;

    fields
    {
        field(1; "Route No."; Code[20])
        {
            Caption = 'Route No.';
            DataClassification = ToBeClassified;

            trigger OnValidate()
            begin
                if "Route No." <> xRec."Route No." then begin
                    CMMSSetup.get();
                    CMMSSetup.TestField("Route Nos.");
                    NoSeriesMgt.TestManual(CMMSSetup."Route Nos.");
                    "No.Series":='';
                end;
            end;
        }
        field(2; Description; Text[100])
        {
            Caption = 'Description';
            DataClassification = ToBeClassified;
        }
        field(3; "No.Series"; Code[20])
        {
            Caption = 'No.Series';
            DataClassification = ToBeClassified;
        }
    }
    keys
    {
        key(PK; "Route No.")
        {
            Clustered = true;
        }
    }
    var CMMSSetup: Record "CMMS Setup";
    NoSeriesMgt: Codeunit NoSeriesManagement;
    procedure AssistEdit(OldRoutesHeader: Record "Route Header"): Boolean var
        IsHandled: Boolean;
    begin
        CMMSSetup.Get();
        CMMSSetup.TESTFIELD("Route Nos.");
        if NoSeriesMgt.SelectSeries(CMMSSetup."Route Nos.", OldRoutesHeader."No.Series", "No.Series")then begin
            NoSeriesMgt.SetSeries("Route No.");
            exit(true);
        end;
    end;
}

table 50208 "Preventive Maintenance Header"
{
    Caption = 'Preventive Maintenance Header';
    DataClassification = ToBeClassified;

    fields
    {
        field(1; "PM No."; Code[20])
        {
            Caption = 'PM No.';
            DataClassification = ToBeClassified;

            trigger OnValidate()
            begin
                if "PM No." <> xRec."PM No." then begin
                    CMMSSetup.get();
                    CMMSSetup.TestField("Preventive Maintenance Nos.");
                    NoSeriesMgt.TestManual(CMMSSetup."Preventive Maintenance Nos.");
                    "No.Series":='';
                end;
            end;
        }
        field(2; "No.Series"; Code[20])
        {
            Caption = 'No.Series';
            DataClassification = ToBeClassified;
        }
        field(3; "PM Desc"; Text[100])
        {
            Caption = 'PM Description';
            DataClassification = ToBeClassified;
        }
        field(4; "Equipment No."; Code[20])
        {
            Caption = 'Equipment No.';
            DataClassification = ToBeClassified;
            TableRelation = "Fixed Asset" where(Equipment=filter(<>false));

            trigger OnValidate()
            var
                FARec: Record "Fixed Asset";
            begin
                FARec.Get("Equipment No.");
                "Equipment Desc":=FARec.Description;
            end;
        }
        field(5; "Equipment Desc"; Text[100])
        {
            Caption = 'Equipment Description';
            DataClassification = ToBeClassified;
        }
        field(6; "Route No."; Code[20])
        {
            Caption = 'Route No.';
            DataClassification = ToBeClassified;
            TableRelation = "Route Header";

            trigger OnValidate()
            var
                RouteRec: Record "Route Header";
            begin
                RouteRec.Get("Route No.");
                "Route Desc":=RouteRec.Description;
            end;
        }
        field(7; "Route Desc"; Text[100])
        {
            Caption = 'Route Desc';
            DataClassification = ToBeClassified;
        }
        field(8; "Next Job Plan"; Code[20])
        {
            Caption = 'Next Job Plan';
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(9; "Next Due Date"; Date)
        {
            Caption = 'Next Due Date';
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(10; "Work Order Status"; Option)
        {
            Caption = 'Work Order Status';
            DataClassification = ToBeClassified;
            OptionMembers = "WSCH";
        }
        field(11; "Work Order Type"; Option)
        {
            Caption = 'Work Order Type';
            DataClassification = ToBeClassified;
            OptionMembers = "Preventive";
        }
        field(12; "PM Posting Group"; Option)
        {
            Caption = 'PM Posting Group';
            DataClassification = ToBeClassified;
            OptionMembers = "A";
        }
        field(13; "Work Order Priority"; Option)
        {
            Caption = 'Work Order Priority';
            DataClassification = ToBeClassified;
            OptionMembers = "1", "2", "3";
        }
        field(14; Supervisor; Option)
        {
            Caption = 'Supervisor';
            DataClassification = ToBeClassified;
            OptionMembers = "", "LAB-000004";
        }
        field(15; Craft; Option)
        {
            Caption = 'Craft';
            DataClassification = ToBeClassified;
            OptionMembers = "ENG";
        }
        field(16; "No. Of Work Orders Generated"; Integer)
        {
            Caption = 'No. Of Work Orders Generated';
            DataClassification = ToBeClassified;
        }
        field(17; "Frequency In Hours"; Duration)
        {
            Caption = 'Frequency In Days and Hours';
            DataClassification = ToBeClassified;
        }
        field(18; "Frequency"; Text[30])
        {
            Caption = 'Frequency(Days,Weeks,Months,Qtr,Years)';
            DataClassification = ToBeClassified;
        }
        field(19; "First Start Date"; Date)
        {
            Caption = 'First Start Date';
            DataClassification = ToBeClassified;
        }
        field(20; "Last WO Target Start Date"; Date)
        {
            Caption = 'Last WO Target Start Date';
            DataClassification = ToBeClassified;
        }
        field(21; "Last WO Completion Date"; Date)
        {
            Caption = 'Last WO Completion Date';
            DataClassification = ToBeClassified;
        }
        field(22; "Use Target Start Date"; Boolean)
        {
            Caption = 'Use Target Start Date';
            DataClassification = ToBeClassified;
        }
        field(23; "Override Next Due Date"; Date)
        {
            Caption = 'Override Next Due Date';
            DataClassification = ToBeClassified;
        }
    }
    keys
    {
        key(PK; "PM No.")
        {
            Clustered = true;
        }
    }
    var CMMSSetup: Record "CMMS Setup";
    NoSeriesMgt: Codeunit NoSeriesManagement;
    procedure AssistEdit(OldPMHeader: Record "Preventive Maintenance Header"): Boolean var
        IsHandled: Boolean;
    begin
        CMMSSetup.Get();
        CMMSSetup.TESTFIELD("Preventive Maintenance Nos.");
        if NoSeriesMgt.SelectSeries(CMMSSetup."Preventive Maintenance Nos.", OldPMHeader."No.Series", "No.Series")then begin
            NoSeriesMgt.SetSeries("PM No.");
            exit(true);
        end;
    end;
    trigger OnInsert()
    begin
        "No. Of Work Orders Generated":=0;
    end;
}

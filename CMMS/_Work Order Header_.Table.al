table 50201 "Work Order Header"
{
    Caption = 'Work Order Header';
    DataClassification = ToBeClassified;
    DrillDownPageId = "Work Orders";
    LookupPageId = "Work Orders";

    fields
    {
        field(1; "Work Order No."; Code[50])
        {
            Caption = 'Work Order No.';
            DataClassification = ToBeClassified;

            trigger OnValidate()
            begin
                if "Work Order No." <> xRec."Work Order No." then begin
                    CMMSSetup.get();
                    CMMSSetup.TestField("Work Order Nos.");
                    NoSeriesMgt.TestManual(CMMSSetup."Work Order Nos.");
                    "No.Series":='';
                end;
            end;
        }
        field(2; "Equipment No."; Code[20])
        {
            Caption = 'Equipment No.';
            DataClassification = ToBeClassified;
            TableRelation = "Fixed Asset" where(Equipment=filter(<>false));

            trigger OnValidate()
            var
                FARec: Record "Fixed Asset";
            begin
                FARec.Get("Equipment No.");
                "Equipment Description ":=FARec.Description;
            end;
        }
        field(3; "Job Plan No."; Code[20])
        {
            Caption = 'Job Plan No.';
            DataClassification = ToBeClassified;
        }
        field(4; "Route No."; Code[20])
        {
            Caption = 'Route No.';
            DataClassification = ToBeClassified;
            TableRelation = "Route Header";

            trigger OnValidate()
            var
                RouteRec: Record "Route Header";
            begin
                RouteRec.Get("Route No.");
                "Route Description ":=RouteRec.Description;
            end;
        }
        field(5; "Requested By "; Code[20])
        {
            Caption = 'Requested By ';
            DataClassification = ToBeClassified;
        }
        field(6; "Location "; Code[20])
        {
            Caption = 'Location ';
            DataClassification = ToBeClassified;
        }
        field(7; "WO Type"; Option)
        {
            OptionMembers = "CORRECTIVE";
            Caption = 'WO Type';
            DataClassification = ToBeClassified;
        }
        field(8; Supervisor; Code[50])
        {
            Caption = 'Supervisor';
            DataClassification = ToBeClassified;
        }
        field(9; "WO Scheduled Start Date "; Date)
        {
            Caption = 'WO Scheduled Start Date ';
            DataClassification = ToBeClassified;
        }
        field(10; "Actual Start Date"; Date)
        {
            Caption = 'Actual Start Date';
            DataClassification = ToBeClassified;
        }
        field(11; "MoC Required"; Boolean)
        {
            Caption = 'MoC Required';
            DataClassification = ToBeClassified;
        }
        field(12; "MoC Approved"; Boolean)
        {
            Caption = 'MoC Approved';
            DataClassification = ToBeClassified;
        }
        field(13; "Primary Discipline"; Option)
        {
            OptionMembers = "ENG";
            Caption = 'Primary Discipline';
            DataClassification = ToBeClassified;
        }
        field(14; "Description of WO"; Text[100])
        {
            Caption = 'Description of WO';
            DataClassification = ToBeClassified;
        }
        field(15; "Observation and Action"; Text[100])
        {
            Caption = 'Observation and Action';
            DataClassification = ToBeClassified;
        }
        field(16; "WO Date "; Date)
        {
            Caption = 'WO Date ';
            DataClassification = ToBeClassified;
        }
        field(17; "Equipment Description "; Text[100])
        {
            Caption = 'Equipment Description ';
            DataClassification = ToBeClassified;
        }
        field(18; "Job Plan Description"; Text[100])
        {
            Caption = 'Job Plan Description';
            DataClassification = ToBeClassified;
        }
        field(19; "Route Description "; Text[100])
        {
            Caption = 'Route Description ';
            DataClassification = ToBeClassified;
        }
        field(20; "Priority "; Option)
        {
            OptionMembers = "1", "2", "3";
            Caption = 'Priority ';
            DataClassification = ToBeClassified;
        }
        field(21; "Area"; Option)
        {
            OptionMembers = "PROD";
            Caption = 'Area';
            DataClassification = ToBeClassified;
        }
        field(22; "Equipment Warranty Date "; Date)
        {
            Caption = 'Equipment Warranty Date ';
            DataClassification = ToBeClassified;
        }
        field(23; "PM No."; Code[20])
        {
            Caption = 'PM No.';
            DataClassification = ToBeClassified;
        }
        field(24; "WO Schedule EndDate"; Date)
        {
            Caption = 'WO Schedule End Date';
            DataClassification = ToBeClassified;
        }
        field(25; "WO Close Date"; Date)
        {
            Caption = 'WO Close Date';
            DataClassification = ToBeClassified;
        }
        field(26; "Status "; Option)
        {
            OptionMembers = "OPEN", "PENDING APPROVAL", "APPROVED", "REJECTED", "CLOSED";
            Caption = 'Status ';
            DataClassification = ToBeClassified;
        }
        field(27; "Last Status Change Date"; Date)
        {
            Caption = 'Last Status Change Date';
            DataClassification = ToBeClassified;
        }
        field(28; "No.Series"; Code[20])
        {
            Caption = 'No. Series';
            DataClassification = ToBeClassified;
        }
        field(29; Plant; Code[10])
        {
            Caption = 'Plant';
            DataClassification = ToBeClassified;
        }
        field(30; Section; Code[10])
        {
            Caption = 'Section';
            DataClassification = ToBeClassified;
        }
        field(31; "Requester (Name)"; Code[50])
        {
            Caption = 'Requester (Name)';
            DataClassification = ToBeClassified;
        }
        field(32; Department; Code[50])
        {
            Caption = 'Department';
            DataClassification = ToBeClassified;
        }
        field(33; DocumentType; Option)
        {
            OptionMembers = "Work Order";
            DataClassification = ToBeClassified;
        }
        field(34; "Grand Total"; Decimal)
        {
            Caption = 'Grand Total';
            CalcFormula = Sum("Work Order Task Line".Total WHERE("Work Order No."=FIELD("Work Order No.")));
            FieldClass = flowfield;
        }
    }
    keys
    {
        key(PK; "Work Order No.", "Equipment No.")
        {
            Clustered = true;
        }
    }
    var CMMSSetup: Record "CMMS Setup";
    NoSeriesMgt: Codeunit NoSeriesManagement;
    trigger OnInsert()
    begin
        "Requester (Name)":=Database.UserId;
    end;
    procedure AssistEdit(OldWOHeader: Record "Work Order Header"): Boolean var
        IsHandled: Boolean;
    begin
        CMMSSetup.Get();
        CMMSSetup.TESTFIELD("Work Order Nos.");
        if NoSeriesMgt.SelectSeries(CMMSSetup."Work Order Nos.", OldWOHeader."No.Series", "No.Series")then begin
            NoSeriesMgt.SetSeries("Work Order No.");
            exit(true);
        end;
    end;
}

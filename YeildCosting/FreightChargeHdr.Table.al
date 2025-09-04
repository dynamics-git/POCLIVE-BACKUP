table 50016 "Freight Charge Header"
{
    DataClassification = ToBeClassified;

    fields
    {
        field(1; Code; Code[20])
        {
            DataClassification = ToBeClassified;
            Caption = 'No.';

        }
        field(2; "Trip Plan No"; Code[20])
        {
            DataClassification = ToBeClassified;
            Caption = 'Trip Plan No.';
            TableRelation = "Sales Trip Plan Header";
        }
        field(3; "Document Date"; Date)
        {
            DataClassification = ToBeClassified;
            Caption = 'Document Date';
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
        SalesRcvSetup.TestField("Freight Charge Nos.");
        if Code = '' then begin
            Code := NoSeriesMgt.GetNextNo(SalesRcvSetup."Freight Charge Nos.", WorkDate(), true);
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
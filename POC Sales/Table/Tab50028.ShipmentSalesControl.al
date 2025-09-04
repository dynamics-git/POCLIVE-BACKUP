table 50028 "Shipment Sales Control"
{
    Caption = 'Shipment Sales Control';
    DataClassification = ToBeClassified;



    fields
    {

        field(1; "Sales Order No"; Code[20])
        {
            Caption = 'Sales Order No';
            TableRelation = "Sales Header"."No.";

            trigger OnValidate()
            begin
                SyncDoc();
            end;
        }

        field(2; "Credit Limit Exceeded"; Boolean)
        {
            Caption = 'Credit Limit Exceeded';
        }
        field(3; "LC Received"; Boolean)
        {
            Caption = 'LC Recived';
        }
        field(4; "LC No."; Text[100])
        {
            Caption = 'LC No.';
        }
        field(5; "Overdue Shipment"; Boolean)
        {
            Caption = 'Overdue Shipment';
        }
        field(6; "Document Type"; Option)
        {
            OptionMembers = Order;
        }
    }
    keys
    {
        key(PK; "Document Type", "Sales Order No")
        {
            Clustered = true;
        }

    }

    trigger OnInsert()
    begin
        SyncDoc();
    end;

    procedure SyncDoc()
    var
        SalesHeader: Record "Sales Header";
        SalesLine: Record "Sales Line";
    begin
        SalesHeader.Reset();
        SalesHeader.SetRange("No.", rec."Sales Order No");
        IF SalesHeader.FindFirst() then begin
            rec."Credit Limit Exceeded" := SalesHeader."Credit Limit Exceeded";
            rec."LC Received" := SalesHeader."LC Received";
            rec."LC No." := SalesHeader."LC No.";
            rec."Overdue Shipment" := SalesHeader."Overdue Shipment";
        end;

    end;

}

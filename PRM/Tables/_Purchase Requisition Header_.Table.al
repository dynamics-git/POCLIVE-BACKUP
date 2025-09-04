table 60000 "Purchase Requisition Header"
{
    Caption = 'Purchase Requisition Header';
    DataClassification = CustomerContent;
    LookupPageId = 60000;

    fields
    {
        field(1; "No."; Code[20])
        {
            Caption = 'No.';

            trigger OnValidate()
            begin
                if "No." <> xRec."No." then begin
                    PurchSetup.Get();
                    PurchSetup.TestField("Requisition Nos.");
                    NoSeriesMgt.TestManual(PurchSetup."Requisition Nos.");
                    "No. Series" := ''
                end;
            end;
        }
        field(2; "Document Type"; Option)
        {
            Caption = 'Document Type';
            OptionMembers = "Requisition";
        }
        field(3; "Requisition Date"; Date)
        {
            Caption = 'Requisition Date';
        }
        field(4; "Status"; Enum "Purchase Document Status")
        {
            Caption = 'Status';

            trigger OnValidate()
            var
                PRLine: Record "Purchase Requisition Line";
            begin
                PRLine.Reset();
                PRLine.SetRange("Document No.", "No.");
                IF PRLine.FindSet() then
                    repeat
                        PRLine.Status := rec.Status;
                        PRLine.Modify();
                    until PRLine.Next() = 0;
            end;
        }
        field(5; "No. Series"; Code[20])
        {
        }
        field(6; "Total Amount"; Decimal)
        {
            FieldClass = FlowField;
            CalcFormula = sum("Purchase Requisition Line".Amount where("Document No." = field("No.")));
        }
        field(7; "Created By"; Code[50])
        {
            Caption = 'Created By';
        }
        field(8; "Next Approver Id"; Code[50])
        {
            Caption = 'Next Approver Id';
        }
        field(9; "Conversion Type"; Option)
        {
            Caption = 'Conversion Type';
            OptionMembers = "PO","PQ","Claim";
        }
        field(10; "PR Doc Status"; Text[20])
        {
            Caption = 'PR Doc Status';
        }
        //ija 180723
        field(11; "Purchase Type"; Option)
        {
            OptionMembers = "Local","Export";
        }
        field(12; "Department Code"; Code[20])
        {
            Caption = 'Department Code';
            DataClassification = ToBeClassified;
        }
        field(13; "Assigned User Id"; Code[50])
        {
            DataClassification = ToBeClassified;
        }
        field(14; "Creation No Series"; Code[20])
        {
            DataClassification = ToBeClassified;
        }


    }
    keys
    {
        key(PK; "No.")
        {
            Clustered = true;
        }
    }
    var
        NoSeriesMgt: Codeunit NoSeriesManagement;
        PurchSetup: Record "Purchases & Payables Setup";

    trigger OnInsert()
    begin
        //TMY/Samia//211123//POC Bug Tracking-v1.0

        PurchSetup.Get();
        PurchSetup.TestField("Requisition Nos.");
        if "No." = '' then begin
            "No." := NoSeriesMgt.GetNextNo(PurchSetup."Requisition Nos.", Today, true);
        end;
        //

        "Requisition Date" := Today;
        "Created By" := UserId; //TSS//Ong//211222
        "PR Doc Status" := 'Requisition';
    end;

    //TMY/Samia//241123//POC Bug Tracking-v1.0
    trigger OnDelete()
    var
        PurchReqLine: Record "Purchase Requisition Line";
    begin
        PurchReqLine.Reset();
        PurchReqLine.SetRange("Document No.", Rec."No.");
        if PurchReqLine.FindSet() then
            repeat
                PurchReqLine.Delete();
            until PurchReqLine.Next() = 0;
    end;

    procedure AssistEdit(OldPRHeader: Record "Purchase Requisition Header"): Boolean
    var
        IsHandled: Boolean;
    begin
        PurchSetup.get();
        PurchSetup.TESTFIELD("Requisition Nos.");
        if NoSeriesMgt.SelectSeries(PurchSetup."Requisition Nos.", OldPrHeader."No. Series", "No. Series") then begin
            NoSeriesMgt.SetSeries("No.");
            exit(true);
        end;
    end;


    procedure CloseDoc(): Boolean
    var
        PRLine: Record "Purchase Requisition Line";
        PRLine2: Record "Purchase Requisition Line";
        PRHdr: Record "Purchase Requisition Header";
    begin
        Rec.Validate(Status, Rec.Status::CLOSED);
        PRLine.Reset();
        PRLine.SetRange("Document No.", Rec."No.");
        if PRLine.FindFirst() then begin
            PRLine.ModifyAll(Status, PRLine.Status::CLOSED);
        end;
        exit(true);

        //Not required now -with confirmation
        // PRLine.Reset();
        // PRLine.SetRange("Document No.", Rec."No.");
        // PRLine.SetFilter("PO No.", '=%1', '');
        // PRLine.SetFilter("PQ No.", '=%1', '');
        // if PRLine.FindFirst() then begin
        //     IF Confirm('Some lines are not processed yet! Do you want to continue?', true) then begin
        //         Rec.Validate(Status, Rec.Status::CLOSED);
        //         PRLine2.Reset();
        //         PRLine2.SetRange("Document No.", Rec."No.");
        //         IF PRLine2.FindSet() then begin
        //             PRLine2.ModifyAll(Status, PRLine2.Status::CLOSED);
        //         end;
        //         exit(true);
        //     end
        //     else
        //         exit(false);
        // end else begin
        //     Rec.Validate(Status, Rec.Status::CLOSED);
        //     PRLine2.Reset();
        //     PRLine2.SetRange("Document No.", Rec."No.");
        //     IF PRLine2.FindSet() then begin
        //         PRLine2.ModifyAll(Status, PRLine2.Status::CLOSED);
        //     end;
        //     exit(true);
        // end;

    end;
}

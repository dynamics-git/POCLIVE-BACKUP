table 60002 "Purch. Req Vendor Selection"
{
    Caption = 'Purch. Req Vendor Selection';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "PR No."; Code[20])
        {
            Caption = 'PR No.';
        }
        field(2; "No."; Code[20])
        {
            Caption = 'No.';
        }
        // field(3; "Line No."; Integer)
        // {
        //     Caption = 'Line No.';
        //     DataClassification = ToBeClassified;
        // }
        field(4; "Vendor No."; Code[20])
        {
            Caption = 'Vendor No.';
            TableRelation = Vendor;

            // trigger OnValidate()
            // var
            //     Vendor: Record Vendor;
            // begin
            //     Vendor.Reset();
            //     Vendor.SetRange("No.", rec."Vendor No.");
            //     if Vendor.findfirst() then begin
            //         rec."Vendor Name" := Vendor.Name;
            //     end;
            // end;

            trigger OnValidate()
            var
                Vend: Record Vendor;
                PurchreqVend: Record "Purch. Req Vendor Selection";
                PurchreqVend2: Record "Purch. Req Vendor Selection";
                Vendor: Record Vendor;


            begin
                Vendor.Reset();
                Vendor.SetRange("No.", rec."Vendor No.");
                if Vendor.findfirst() then begin
                    rec."Vendor Name" := Vendor.Name;
                end;

                // "Same Vendor" := false;
                // if Vend.get("Vendor No.") then "Vendor Name" := Vend.Name;
                // PurchreqVend.Reset();
                // PurchreqVend.SetRange("PR No.", rec."PR No.");
                // PurchreqVend.SetRange("Vendor No.", Rec."Vendor No.");
                // if PurchreqVend.FindFirst() then begin
                //     rec."Same Vendor" := true;

                //     PurchreqVend2.Reset();
                //     PurchreqVend2.SetRange("PR No.", PurchreqVend."PR No.");
                //     PurchreqVend2.SetRange("Vendor No.", PurchreqVend."Vendor No.");
                //     if PurchreqVend2.FindFirst() then begin
                //         if PurchreqVend2."Vendor No." = PurchreqVend."Vendor No." then begin
                //             PurchreqVend2."Same Vendor" := PurchreqVend."Same Vendor";
                //             PurchreqVend2.Modify();

                //         end;
                //         if PurchreqVend2."Same Vendor" = true then begin
                //             repeat

                //                 rec.SetRange("PR No.", PurchreqVend2."PR No.");
                //                 rec.SetRange("Vendor No.", "Vendor No.");
                //                 if Rec.FindFirst() then
                //                     if rec."Same Vendor" = false then
                //                         rec."Same Vendor" := PurchreqVend2."Same Vendor";
                //             until rec.Next() = 0;
                //         end;
                //         rec.Modify();
                //         // until PurchreqVend2.Next() = 0;
                //     end;

                // end;
            end;
        }
        field(5; "Vendor Name"; Text[100])
        {
            Caption = 'Vendor Name';
        }
        field(6; "Type"; Enum "Purchase Requisition Line Type")
        {
            Caption = 'Type';
        }
        field(7; "Submitted For Conversion"; Boolean)
        {
        }
        field(8; "Same Vendor"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(9; "PR Line No."; Integer)
        {
            DataClassification = ToBeClassified;
        }
    }


    keys
    {
        key(PK;
        "PR No.", "PR Line No.", Type, "No.", "Vendor No.")
        {
            Clustered = true;
        }
    }

    trigger OnInsert()
    var
        PurchVend: Record "Purch. Req Vendor Selection";
        ReqLine: Record "Purchase Requisition Line";
    begin
        // PurchVend.Reset();
        // PurchVend.SetRange("PR No.", rec."PR No.");
        // PurchVend.SetRange(Type, rec.Type);
        // if PurchVend.FindSet() then
        //     repeat
        //         if (rec."Vendor No." = PurchVend."Vendor No.") then begin
        //             rec."Same Vendor" := true;
        //             PurchVend."Same Vendor" := true;
        //             PurchVend.Modify();
        //             // rec.Modify();

        //         end;
        //     until PurchVend.Next() = 0;

        ReqLine.Reset();
        ReqLine.SetRange("Document No.", rec."PR No.");
        ReqLine.SetRange("Line No.", Rec."PR Line No.");
        ReqLine.SetRange(Type, rec.Type);
        if ReqLine.FindFirst() then begin
            ReqLine."Vendor No." := rec."Vendor No.";
            ReqLine."vendor Name" := rec."Vendor Name";
            ReqLine.Modify();
        end;


    end;
}

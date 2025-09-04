#pragma implicitwith disable
pageextension 50029 "Customer Led Entries List" extends "Customer Ledger Entries"
{
    layout
    {
        // Add changes to page layout here
        addafter(Description)
        {
            field("Payment Terms Code"; rec."Payment Terms Code")
            {
                ApplicationArea = all;
            }
        }
        //TMY / AYAN /BUG347 - Addition of Columns and rename
        modify("Amount (LCY)")
        {
            Caption = 'Inv. Amt (RM)';
        }
        modify(Amount)
        {
            Caption = 'Inv. Amt';
        }
        modify("Remaining Amt. (LCY)")
        {
            Caption = 'Remaining Amt (RM)';
        }
        addafter("Currency Code")
        {
            //     field("Current Rate"; Rec."Current Rate")
            //     {
            //         ApplicationArea = All;
            //         ToolTip = 'Specifies the value of the Current Rate field.', Comment = '%';
            //         Caption = 'Curr. Rate';
            //     }
            // field("Agr No."; Rec."Agr No.")
            // {
            //     ApplicationArea = All;
            //     ToolTip = 'Specifies the value of the Agr No. field.', Comment = '%';
            // }
            //     field("Due Days"; Rec."Due Days")
            //     {
            //         ApplicationArea = All;
            //         ToolTip = 'Specifies the value of the Due Days field.', Comment = '%';
            //     }

            field("Blanket Order No."; Rec."Blanket Order No.")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the value of the Blanket Order No. field.', Comment = '%';
                Caption = 'Agr No.';
            }
            field(Type; Rec.Type)
            {
                ApplicationArea = all;
            }
        }


    }

    actions
    {
        // Add changes to page actions here
    }

    var
        myInt: Integer;

    // trigger OnAfterGetRecord()
    // var
    //     DueDays: Integer;
    //     SalesHeader: Record "Sales Header";
    //     SalesInvoiceHeader: Record "Sales Invoice Header";
    // begin
    //     DueDays := Rec."Due Date" - WorkDate();
    //     rec.Validate("Due Days", DueDays);

    //     if Rec."Current Rate" <> 0 then begin
    //         // rec.SetAutoCalcFields(Amount);
    //         // rec.SetAutoCalcFields("Amount (LCY)");
    //         Rec.CalcFields(Amount);
    //         Rec.CalcFields("Amount (LCY)");
    //         rec.Validate("Current Rate", (rec."Amount (LCY)" / rec.Amount));

    //     end;
    //     if rec."Document Type" in [Rec."Document Type"::Invoice, Rec."Document Type"::"Credit Memo"] then begin
    //         // Look up the Sales Invoice Header by Document No.
    //         if SalesInvoiceHeader.Get(Rec."Document No.") then begin
    //             rec."Salesperson Code" := SalesInvoiceHeader."Salesperson Code";
    //             rec."Payment Terms Code" := SalesInvoiceHeader."Payment Terms Code";
    //         end;
    //     end else begin
    //         if SalesHeader.Get(Rec."Document Type", Rec."Document No.") then begin
    //             rec."Salesperson Code" := SalesHeader."Salesperson Code";
    //             rec."Payment Terms Code" := SalesHeader."Payment Terms Code";
    //         end;
    //     end;

    //     rec.Modify();

    // end;
}
#pragma implicitwith restore

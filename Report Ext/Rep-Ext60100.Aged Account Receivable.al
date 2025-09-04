reportextension 60100 "Aged Account Recivable" extends "Aged Accounts Receivable"
{
    dataset
    {
        // Add changes to dataitems and columns here
        add(Header)
        {
            column(StartDateTime; StartDateTime)
            {

            }

        }
        add("Cust. Ledger Entry")
        {
            column(Payment_Terms_Code; "Payment Terms Code")
            {

            }
            column(PaymentTermName; PaymentTermName)
            {

            }
            column(Blanket_Order_No_; "Blanket Order No.")
            {

            }
            column(Salesperson_Code; "Salesperson Code")
            {

            }



        }
        modify("Cust. Ledger Entry")
        {
            trigger OnAfterAfterGetRecord()
            var
                PaymentTerms: Record "Payment Terms";
            begin
                PaymentTerms.Reset();
                PaymentTerms.SetRange(Code, "Payment Terms Code");
                if PaymentTerms.FindFirst() then begin
                    PaymentTermName := PaymentTerms.Description;
                end;

                
            end;
        }

    }

    requestpage
    {
        // Add changes to the requestpage here
    }

    rendering
    {
        layout("Aged Account Custom")
        {
            Type = RDLC;
            LayoutFile = './Report Ext Layouts/AgedAccountsReceivable1.rdlc';
        }
    }
    var
        PaymentTermName: text[100];
}
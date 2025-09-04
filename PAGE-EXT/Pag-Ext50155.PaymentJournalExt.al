pageextension 50155 "Payment Journal Ext" extends "Payment Journal"
{
    layout
    {

    }
    actions
    {
        addafter(Reconcile)
        {
            // action("Vendor-Payment Receipt")
            // {
            //     ApplicationArea = all;
            //     Caption = 'Vendor-Payment Receipt'
            //     Image = Report;
            //     Promoted = true;

            //     // trigger OnAction()
            //     // var
            //     //     GenJnlLine: Record "Gen. Journal Line";
            //     // begin
            //     //     GenJnlLine.Reset();
            //     //     GenJnlLine.SetRange("Journal Template Name", Rec."Journal Template Name");
            //     //     GenJnlLine.SetRange("Document No.", Rec."Document No.");
            //     //     GenJnlLine.SetRange("Posting Date", Rec."Posting Date");
            //     //     // GenJnlLine.SetRange("Line No.", Rec."Line No.");
            //     //     SetSelectionFilter(GenJnlLine);
            //     //     if GenJnlLine.FindSet() then
            //     //         Report.RunModal(401, true, false, GenJnlLine);
            //     // end;
            //     trigger OnAction()
            //     var
            //         PaymentVoc: Report "General Journal - PV";
            //     begin
            //         PaymentVoc.Run();

            //     end;
            // }
            action("Payment Voucher")
            {
                ApplicationArea = All;
                Caption = 'Vendor-Payment Voucher';
                Image = Report;
                PromotedCategory = Report;
                Promoted = true;

                trigger OnAction()
                var
                    paymentVoucher: Report "Payment Proposal";
                    paymentjournal: Record "Gen. Journal Line";
                begin
                    paymentjournal.Reset();
                    // paymentjournal.SetRange("Line No.", rec."Line No.");
                    paymentjournal.SetRange("Document No.", rec."Document No.");
                    paymentjournal.SetRange("Journal Batch Name", rec."Journal Batch Name");
                    if paymentjournal.FindFirst() then begin
                        report.Run(50014, true, true, paymentjournal);
                    end;

                end;
            }
            action("Payment Proposal Summary")
            {
                ApplicationArea = All;
                Caption = 'Payment Proposal Summary';
                Image = Report;
                PromotedCategory = Report;
                Promoted = true;

                trigger OnAction()
                var
                    PaymentProposalSummary: Report "Payment Proposal Summary";
                    paymentjournal: Record "Gen. Journal Line";
                begin
                    paymentjournal.Reset();
                    paymentjournal.SetRange("Journal Template Name", rec."Journal Template Name");
                    if paymentjournal.FindSet() then
                        report.Run(Report::"Payment Proposal Summary", true, false, paymentjournal);
                end;
            }
        }
    }
}

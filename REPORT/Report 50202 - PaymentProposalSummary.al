report 50202 "Payment Proposal Summary"
{
    Caption = 'Payment Proposal Summary';
    ApplicationArea = all;
    UsageCategory = ReportsAndAnalysis;
    RDLCLayout = './Report/Report 50202 Payment Proposal Summary.rdl';
    dataset
    {
        dataitem(GenJournalLine; "Gen. Journal Line")
        {
            RequestFilterFields = "Journal Batch Name";
            DataItemTableView = where("Bal. Account No." = filter(<> ''));
            column(BalAccountNo; "Bal. Account No.")
            {
            }
            column(JournalBatchName; "Journal Batch Name")
            {
            }
            column(CurrencyCode; CurrCode)
            {
            }
            column(DocumentNo; "Document No.")
            {
            }
            column(AccountNo; "Account No.")
            {
            }
            column(AccName; AccName) { }
            column(BankName; BankName) { }
            column(Description; Description)
            {
            }
            column(PostingDate; "Posting Date")
            {
            }
            column(ExternalDocumentNo; "External Document No.")
            {
            }
            column(Amount; Amount)
            {
            }
            column(AmountLCY; "Amount (LCY)")
            {
            }
            column(CurrentDate; Today) { }
            column(SupplierInvNo; SupplierInvNo) { }
            column(ProposalDate; DT2Date(SystemCreatedAt)) { }
            column(PrintDetailed; PrintDetailed) { }
            trigger OnAfterGetRecord()
            var
                VendorLedger: Record "Vendor Ledger Entry";
                Vendor: Record Vendor;
                BankAcc: Record "Bank Account";
            begin
                Clear(SupplierInvNo);
                Clear(AccName);
                Clear(AccName);
                if Vendor.get("Account No.") then
                    AccName := Vendor.Name;
                if BankAcc.get("Bal. Account No.") then
                    AccName := BankAcc.Name;
                VendorLedger.Reset();
                VendorLedger.SetRange("Document No.", "Applies-to Doc. No.");
                if VendorLedger.FindFirst() then begin
                    SupplierInvNo := VendorLedger."External Document No.";
                end;

                if "Currency Code" <> '' then
                    CurrCode := "Currency Code"
                else
                    CurrCode := GLSetup."LCY Code";
            end;

            trigger OnPreDataItem()
            begin
                GLSetup.Get();
                if ProposalDateFilter <> 0D then
                    SetRange(SystemCreatedAt, CreateDateTime(ProposalDateFilter, 000000T), CreateDateTime(ProposalDateFilter, 235959T));
            end;
        }
    }
    requestpage
    {
        layout
        {
            area(Content)
            {
                group(option)
                {
                    field(ProposalDateFilter; ProposalDateFilter)
                    {
                        ApplicationArea = all;
                        Caption = 'Proposal Date Filter';
                    }
                    field(PrintDetailed; PrintDetailed)
                    {
                        Caption = 'Print Detailed';
                        ApplicationArea = all;
                    }
                }
            }
        }
        actions
        {
            area(Processing)
            {
            }
        }
    }

    var
        GLSetup: Record "General Ledger Setup";
        SupplierInvNo: Code[50];
        ProposalDateFilter: Date;
        PrintDetailed: Boolean;
        AccName: Text;
        BankName: Text;
        CurrCode: code[20];
}

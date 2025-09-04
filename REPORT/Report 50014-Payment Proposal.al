report 50014 "Payment Proposal"
{
    UsageCategory = Administration;
    ApplicationArea = All;
    DefaultLayout = RDLC;
    RDLCLayout = './src/RDLC/Payment Proposal.rdlc';
    PreviewMode = PrintLayout;
    UseRequestPage = true;
    dataset
    {

        dataitem("Company Information"; "Company Information")
        {
            DataItemTableView = SORTING("Primary Key");
            column(Picture; "Company Information".Picture)
            {
            }
            // column(DocumentTitle; DocumentTitle)
            // {
            // }
            column(Name; Name)
            { }
            dataitem("Gen. Journal Line"; "Gen. Journal Line")
            {
                column(SupplierInvNo; SupplierInvNo)
                {

                }
                column(Amount; Amount)
                {

                }
                column(payeeName; payeeName)
                {

                }
                column(Posting_Date; "Posting Date")
                {

                }
                column(Document_No_; "Document No.")
                {

                }
                column(Applies_to_Doc__No_; "Applies-to Doc. No.")
                {

                }
                column(Bal__Account_No_; "Bal. Account No.")
                {

                }
                column(Currency; Currency)
                {

                }
                column(bankName; bankName)
                {

                }
                column(PmtMtdAp; PmtMtdAp)
                {

                }
                column(PaymtTerm; PaymtTerm)
                {

                }

                column(Account_No_; "Account No.")
                {

                }
                column(PostingDate; PostingDate)
                {

                }
                column(DueDate; DueDate)
                {

                }
                column(Currency2; Currency2)
                {

                }
                column(invoiceAmount; invoiceAmount)
                {

                }
                column(Prepared_By_; "Prepared By ")
                {

                }
                column(Checked_By; "Checked By")
                {

                }
                column(Approved_By; "Approved By")
                {

                }
                column(bankAccountNo; bankAccountNo)
                {

                }
                column(Journal_Batch_Name; "Journal Batch Name")
                {

                }

                trigger OnAfterGetRecord()
                var
                    vendor: Record Vendor;
                    BankAccount: Record "Bank Account";
                    VendorLedger: Record "Vendor Ledger Entry";
                    DetailedVend: record "Detailed Vendor Ledg. Entry";
                    userId: Record User;
                    PaymentTerms: Record "Payment Terms";
                    PostedPurch: Record "Purch. Inv. Header";
                    CrMemoHeader: Record "Purch. Cr. Memo Hdr.";
                begin
                    // "Prepared By " := format(userId);
                    acctype := format("Account Type");
                    Currency := "Currency Code";
                    Currency2 := "Currency Code";
                    vendor.Reset();
                    vendor.SetRange("No.", "Account No.");
                    if vendor.FindFirst() then begin
                        payeeName := vendor.Name;
                        PmtMtdAp := vendor."Payment Method Code";
                        PaymentTerms.Reset();
                        PaymentTerms.SetRange(Code, vendor."Payment Terms Code");
                        if PaymentTerms.FindFirst() then
                            PaymtTerm := PaymentTerms.Description;
                    end;
                    BankAccount.Reset();
                    BankAccount.SetRange("No.", "Bal. Account No.");
                    if BankAccount.FindFirst() then begin
                        bankName := BankAccount.Name;
                        bankAccountNo := BankAccount."Bank Account No.";
                    end;

                    if "Bal. Account Type" <> "Bal. Account Type"::"Bank Account" then Error('The Bal. Account Type should be Bank account');
                    if acctype <> format("Account Type"::Vendor) then Error('The Account No should be vendor');
                    if "Currency Code" = '' then begin
                        Currency := 'MYR';
                    end;

                    if Currency2 = '' then begin
                        genLEdSet.get();
                        Currency2 := genLEdSet."LCY Code";
                    end;

                    VendorLedger.Reset();
                    VendorLedger.SetRange("Document No.", "Applies-to Doc. No.");
                    if VendorLedger.FindFirst() then begin
                        DueDate := VendorLedger."Due Date";
                        SupplierInvNo := VendorLedger."External Document No.";

                        DetailedVend.Reset();
                        DetailedVend.SetRange("Document No.", VendorLedger."Document No.");
                        if DetailedVend.FindFirst() then begin
                            invoiceAmount := DetailedVend."Amount" * -1;

                        end;

                        if "Document Type" = "Document Type"::Invoice then
                            PostedPurch.Reset();
                        PostedPurch.SetRange("No.", "Applies-to Doc. No.");
                        if PostedPurch.FindFirst() then begin
                            // if ("Document Type" = "Document Type"::Invoice) AND ("Applies-to Doc. No." = PostedPurch."No.") then
                            PostingDate := PostedPurch."Document Date";
                        end;
                        if not PostedPurch.FindFirst() then
                            PostingDate := 0D;

                        if "Document Type" = "Document Type"::"Credit Memo" then
                            CrMemoHeader.Reset();
                        CrMemoHeader.SetRange("No.", "Applies-to Doc. No.");
                        if CrMemoHeader.FindFirst() then begin
                            PostingDate := CrMemoHeader."Document Date";
                        end;
                    
                    end;

                    // userId.Get();

                end;





            }




        }




    }

    requestpage
    {
        AboutTitle = 'Teaching tip title';
        AboutText = 'Teaching tip content';
        layout
        {
            area(Content)
            {
                group("User Input")
                {
                    field("Prepared By "; "Prepared By ")
                    {
                        ApplicationArea = All;

                        // trigger OnAfterLookup(Selected: RecordRef)
                        // begin
                        //     "Prepared By " := UserId;
                        // end;
                    }

                    field("Checked By"; "Checked By")
                    {
                        ApplicationArea = all;
                        TableRelation = "User Setup";


                    }
                    field("Approved By"; "Approved By")
                    {
                        ApplicationArea = all;
                        TableRelation = "User Setup";

                    }
                }
            }
        }



        // actions
        // {
        //     area(processing)
        //     {
        //         action(LayoutName)
        //         {
        //             ApplicationArea = All;

        //         }
        //     }
        // }

    }
    trigger OnInitReport()
    BEGIN
        "Prepared By " := UserId;
    END;

    var
        SupplierInvNo: code[35];
        bankAccountNo: code[50];
        "Checked By": text;
        "Approved By": text;
        "Prepared By ": code[20];
        invoiceAmount: decimal;
        genLEdSet: Record "General Ledger Setup";
        Currency2: Text;
        DueDate: Date;
        PostingDate: Date;
        acctype: text;
        PaymtTerm: code[200];
        Currency: text;
        PmtMtdAp: code[20];
        bankName: Text;
        payeeName: text;
        myInt: Integer;


    // rendering
    // {
    //     layout(LayoutName)
    //     {
    //         Type = Excel;
    //         LayoutFile = 'mySpreadsheet.xlsx';
    //     }
    // }


}
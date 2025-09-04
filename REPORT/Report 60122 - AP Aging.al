report 60122 "AP Aging"
{
    Caption = 'AP Aging';
    DefaultLayout = RDLC;
    RDLCLayout = './src/RDLC/AP Aging.rdlc';
    //PreviewMode = PrintLayout;
    ApplicationArea = All;
    UsageCategory = ReportsAndAnalysis;


    dataset
    {
        dataitem("Vendor Ledger Entry"; "Vendor Ledger Entry")
        {
            RequestFilterFields = "Posting Date", "Vendor No.";
            // DataItemTableView = sorting() where("Remaining Amount" = filter(<> 0));
            column(Vendor_Posting_Group; VendorPosting) { }

            column(Description; VendDesc) { }
            column(Document_No_; GLDoc) { }
            column(Vendor_No_; VendNo) { }
            // column(Entry_No_; "Entry No.") { }
            column(Vendor_Name; VendorName) { }
            column(External_Document_No_; newExch) { }
            column(Document_Date; "Document Date") { }
            column(Original_Amount; "Original Amount") { }
            column(Currency_Code; Curr) { }
            column(MorethenThirty; MorethenThirty) { }
            column(MorethenNinty; MorethenNinty) { }
            column(MorethenSixty; MorethenSixty) { }
            column(MorethenAll; MorethenAll) { }
            column(NoDues; NoDues) { }
            column(G_L_Account_No_; GlNo)
            {
            }
            column(Due_Date; "Due Date") { }
            column(GlDesc; GlDesc) { }
            column(NoDuesTotal; NoDuesTotal) { }
            column(thirtytotal; thirtytotal) { }
            column(CurrRate; CurrRate) { }
            column(Posting_Date; PostingDate) { }
            column(GrandTotal; "Amount (LCY)" * -1) { }
            column(Amount__LCY_; "Amount (LCY)" * -1) { }
            trigger OnAfterGetRecord()
            var
                PostingEndMonth: Integer;
                PostingEndYear: Integer;
                GlEntry: Record "G/L Entry";
                AccountFilter: Text;
                newRemaining: Decimal;
                NewEntry: Integer;
                justdate: Date;
                newamt: Decimal;
                Newlcy: Decimal;
                VendPos: Record "Vendor Posting Group";
                Glacc: Record "G/L Account";
                newRemAmt: Decimal;
            begin
                NoDues := 0;
                MorethenThirty := 0;
                MorethenNinty := 0;
                MorethenSixty := 0;
                MorethenAll := 0;
                justdate := "Posting Date";
                newRemaining := 0;
                Curr := '';
                CurrRate := 0;
                CalcFields("Amount (LCY)");
                newRemaining := "Amount (LCY)";
                GrandTotal := 0;

                GlEntry.Reset();//10604 // 310824
                GlEntry.SETFILTER("G/L Account No.", '14010101|14010201|14010301|14010401|14020101|14020103');
                GlEntry.SetRange(GlEntry."Document No.", "Document No.");
                GlEntry.SetRange(GlEntry."Entry No.", "Entry No.");
                // GlEntry.SetRange(GlEntry.Amount, newRemaining); no need to match amount LCY
                if GlEntry.FindSet() then begin
                    GLDoc := "Document No.";
                    GlNo := GlEntry."G/L Account No.";
                    NewEntry := "Entry No.";
                    PostingEndMonth := Date2DMY(PostingDateValue, 2);
                    PostingEndYear := Date2DMY(PostingDateValue, 3);
                    newMonth := Date2DMY("Due Date", 2);
                    NewYear := Date2DMY("Due Date", 3); //10327
                    // CurrRate
                    DaysLate := ("Due Date" - PostingDateValue);
                    if "Due Date" >= PostingDateValue then
                        NoDues := newRemaining * -1
                    else begin
                        if DaysLate >= -30 then
                            "MorethenThirty" := newRemaining * -1
                        else if (DaysLate < -30) and (DaysLate >= -60) then
                            "MorethenSixty" := newRemaining * -1
                        else if (DaysLate < -60) and (DaysLate >= -90) then
                            "MorethenNinty" := newRemaining * -1
                        else
                            "MorethenAll" := newRemaining * -1;

                    end;
                    AmountLCY := "Amount (LCY)";
                    GrandTotal := "Amount (LCY)";
                    VendorPosting := "Vendor Posting Group";
                    VendorName := "Vendor Name";
                    // OriginalAmt := "Original Amount";
                    newExch := "External Document No.";
                    VendNo := "Vendor No.";
                    PostingDate := "Posting Date";

                    // for vendor 
                    VendPos.Reset();
                    VendPos.SetRange(Code, "Vendor Posting Group");
                    if VendPos.FindFirst() then begin
                        VendDesc := VendPos.Description;
                    end;
                    CalcFields("Original Amount");
                    CalcFields("Amount (LCY)");
                    newamt := "Original Amount";
                    Newlcy := "Amount (LCY)";

                    // for currency code
                    if ("Currency Code" = '') then begin
                        // Default to MYR for empty currency codes
                        Curr := 'MYR';
                        if newamt <> 0 then
                            CurrRate := Newlcy / newamt
                        else
                            CurrRate := 0; // or handle zero amount case appropriately
                    end
                    else begin
                        // For non-empty currency codes
                        Curr := "Currency Code";
                        if newamt <> 0 then
                            CurrRate := Newlcy / newamt
                        else
                            CurrRate := 0; // or handle zero amount case
                    end;
                    // end;

                    Glacc.Reset();
                    Glacc.SetRange("No.", GlEntry."G/L Account No.");
                    if Glacc.FindFirst() then begin
                        GlDesc := Glacc.Name;
                    end;
                end;
            end;
            // end;

            trigger OnPreDataItem()
            var
                myInt: Integer;
            begin
                PostingDateFilter := "Vendor Ledger Entry".GETFILTER("Posting Date");
                PostingDateValue := "Vendor Ledger Entry".GETRANGEMAX("Posting Date");
            end;
        }
    }
    requestpage
    {
        AboutTitle = 'Teaching tip title';
        AboutText = 'Teaching tip content';
        SaveValues = true;
        layout
        {
            area(Content)
            {
                group("Date Filter")
                {

                    // field(NewPosting; NewPosting)
                    // {
                    //     Caption = 'Start Date';
                    //     ApplicationArea = all;
                    // }
                    // field(EndDate; EndDate)
                    // {
                    //     Caption = 'End Date';
                    //     ApplicationArea = all;
                    // }
                }
            }
        }

        actions
        {
            area(processing)
            {
                action(LayoutName)
                {

                }
            }
        }
    }
    var
        PostingDate: date;
        VendNo: code[20];
        newExch: Code[50];

        OriginalAmt: Decimal;
        AmountLCY: Decimal;
        VendorName: text[100];
        VendorPosting: code[20];
        GLDoc: Code[20];
        GrandTotal: Decimal;
        DaysLate: Integer;
        newMonth: Integer;
        NewYear: Integer;

        PostingDateFilter: Text;
        PostingDateValue: Date;
        NewPosting: Date;
        GlDesc: Text[100];
        VendDesc: Text[100];
        NoDuesTotal: Decimal;

        thirtytotal: Decimal;
        CurrRate: Decimal;
        Curr: Code[20];
        MorethenAll: Decimal;
        MorethenNinty: Decimal;
        MorethenSixty: Decimal;
        newGl: code[20];
        newDate: Integer;
        GlNo: code[20];
        "MorethenThirty": Decimal;
        NoDues: Decimal;
        StartDate: date;
        EndDate: date;
}

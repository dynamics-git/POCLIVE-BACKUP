// //TMY-ashik-3/3/2025
report 60301 "Stock Summary Report"
{
    Caption = 'Stock Summary Report';
    UsageCategory = ReportsAndAnalysis;
    ApplicationArea = All;
    RDLCLayout = './REPORT/StockSummury.rdl';
    PreviewMode = PrintLayout;

    dataset
    {
        dataitem(GLAccount; "G/L Account")
        {
            column(AccountNo; "No.") { }
            column(AccountName; "Name") { }
            column(OpeningStock; OpeningStock) { }
            column(Purchases; Purchases) { }
            column(ClosingStock; ClosingStock) { }
            column(Total; Total) { }
            column(StartDate; StartDate) { }
            column(EndDate; EndDate) { }

            trigger OnPreDataItem()
            begin
                GLAccount.SetFilter("No.", AccountNo);
                GLAccount.SetRange("Date Filter", StartDate, EndDate);
            end;

            trigger OnAfterGetRecord()
            begin
                OpeningStock := GetOpeningStock("No.", StartDate);
                Purchases := GetPurchases("No.", StartDate, EndDate);
                ClosingStock := GetClosingStock("No.", EndDate);
                Total := OpeningStock + Purchases - ClosingStock;
            end;
        }
    }

    requestpage
    {
        layout
        {
            area(content)
            {
                group(Options)
                {
                    field(StartDate; StartDate)
                    {
                        ApplicationArea = All;
                        ShowMandatory = true;
                    }
                    field(EndDate; EndDate)
                    {
                        ApplicationArea = All;
                        ShowMandatory = true;
                    }
                    field(AccountNo; AccountNo)
                    {
                        ApplicationArea = All;
                        TableRelation = "G/L Account";
                        ShowMandatory = true;
                    }
                }
            }
        }
    }

    local procedure GetOpeningStock(AccountNo: Code[20]; StartDate: Date): Decimal
    var
        GLAccount: Record "G/L Account";
        Sum: Decimal;
    begin
        GLAccount.SetRange("No.", AccountNo);
        GLAccount.SetFilter("Date Filter", '..%1', CALCDATE('-1D', StartDate));
        if GLAccount.FindSet() then begin
            GLAccount.CalcFields("Net Change");
            Sum := GLAccount."Net Change";
        end;
        exit(sum);
    end;

    local procedure GetPurchases(AccountNo: Code[20]; StartDate: Date; EndDate: Date): Decimal
    var
        GLAccount: Record "G/L Account";
        GLEntry: Record "G/L Entry";
        PostedPurchInv: Record "Purch. Inv. Header";
        PostedPurchShipment: Record "Purch. Rcpt. Header";
        Total: Decimal;
        PostPurchCrmeno: Record "Purch. Cr. Memo Hdr.";
        ReturnShipHdr: Record "Return Shipment Header";
    begin
        Total := 0;
        PostedPurchInv.SetRange("Posting Date", StartDate, EndDate);
        if PostedPurchInv.FindSet() then begin
            repeat
                GLEntry.SetRange("Document No.", PostedPurchInv."No.");
                GLEntry.SetRange("G/L Account No.", AccountNo);
                GLEntry.SetRange("Posting Date", PostedPurchInv."Posting Date");
                if GLEntry.FindSet() then
                    repeat
                        Total := Total + GLEntry.Amount;
                    until GLEntry.Next() = 0;
            until PostedPurchInv.Next() = 0;
        end;
        PostedPurchShipment.SetRange("Posting Date", StartDate, EndDate);
        if PostedPurchShipment.FindSet() then begin
            Repeat
                GLEntry.SetRange("Document No.", PostedPurchShipment."No.");
                GLEntry.SetRange("G/L Account No.", AccountNo);
                GLEntry.SetRange("Posting Date", PostedPurchShipment."Posting Date");
                if GLEntry.FindSet() then
                    repeat
                        Total := Total + GLEntry.Amount;
                    until GLEntry.Next() = 0;
            until PostedPurchShipment.Next() = 0;
        end;

        // tmy / Adarsh / check for purch cr memo /17-06-25
        PostPurchCrmeno.SetRange("Posting Date", StartDate, EndDate);
        if PostPurchCrmeno.FindSet() then begin
            Repeat
                GLEntry.SetRange("Document No.", PostPurchCrmeno."No.");
                GLEntry.SetRange("G/L Account No.", AccountNo);
                GLEntry.SetRange("Posting Date", PostPurchCrmeno."Posting Date");
                if GLEntry.FindSet() then
                    repeat
                        Total := Total + GLEntry.Amount;
                    until GLEntry.Next() = 0;
            until PostPurchCrmeno.Next() = 0;
        end;
      
        // tmy / Adarsh / check for Return Shp header  /17-06-25
        ReturnShipHdr.SetRange("Posting Date", StartDate, EndDate);
        if ReturnShipHdr.FindSet() then begin
            Repeat
                GLEntry.SetRange("Document No.", ReturnShipHdr."No.");
                GLEntry.SetRange("G/L Account No.", AccountNo);
                GLEntry.SetRange("Posting Date", ReturnShipHdr."Posting Date");
                if GLEntry.FindSet() then
                    repeat
                        Total := Total + GLEntry.Amount;
                    until GLEntry.Next() = 0;
            until ReturnShipHdr.Next() = 0;
        end;
        exit(Total);
    end;

    local procedure GetClosingStock(AccountNo: Code[20]; EndDate: Date): Decimal
    var
        GLAccount: Record "G/L Account";
        sum: Decimal;
    begin
        GLAccount.SetRange("No.", AccountNo);
        GLAccount.SetFilter("Date Filter", '..%1', EndDate);
        if GLAccount.FindSet() then begin
            GLAccount.CalcFields("Net Change");
            Sum := GLAccount."Net Change";
        end;
        exit(sum);
    end;

    var
        StartDate: Date;
        EndDate: Date;
        AccountNo: Code[100];
        OpeningStock: Decimal;
        Purchases: Decimal;
        ClosingStock: Decimal;
        Total: Decimal;
}

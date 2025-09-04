// // //TMY-ashik-3/3/2025
// report 60301 "Stock Summary Report"
// {
//     Caption = 'Stock Summary Report';
//     UsageCategory = ReportsAndAnalysis;
//     ApplicationArea = All;
//     RDLCLayout = './REPORT/StockSummury.rdl';
//     PreviewMode = PrintLayout;

//     dataset
//     {
//         dataitem(GLEntry; "G/L Entry")
//         {
//             column(AccountNo; "G/L Account No.") { }
//             column(AccountName; "G/L Account Name") { }
//             column(OpeningStock; OpeningStock) { }
//             column(Purchases; Purchases) { }
//             column(ClosingStock; ClosingStock) { }
//             column(Total; Total) { }
//             column(StartDate; StartDate) { }
//             column(EndDate; EndDate) { }

//             trigger OnPreDataItem()
//             begin
//                 GLEntry.SetFilter("G/L Account No.", AccountNo);
//                 GLEntry.SetRange("Posting Date", StartDate, EndDate);
//             end;

//             trigger OnAfterGetRecord()
//             begin
//                 OpeningStock := GetOpeningStock("G/L Account No.", StartDate);
//                 Purchases := GetPurchases("G/L Account No.", StartDate, EndDate);
//                 ClosingStock := GetClosingStock("G/L Account No.", EndDate);
//                 Total := OpeningStock + Purchases - ClosingStock;
//             end;
//         }
//     }

//     requestpage
//     {
//         layout
//         {
//             area(content)
//             {
//                 group(Options)
//                 {
//                     field(StartDate; StartDate)
//                     {
//                         ApplicationArea = All;
//                         ShowMandatory = true;
//                     }
//                     field(EndDate; EndDate)
//                     {
//                         ApplicationArea = All;
//                         ShowMandatory = true;
//                     }
//                     field(AccountNo; AccountNo)
//                     {
//                         ApplicationArea = All;
//                         TableRelation = "G/L Account";
//                         ShowMandatory = true;
//                     }
//                 }
//             }
//         }
//     }

//     local procedure GetOpeningStock(AccountNo: Code[20]; StartDate: Date): Decimal
//     var
//         GL: Record "G/L Entry";
//     begin
//         GL.SetRange("G/L Account No.", AccountNo);
//         GL.SetFilter("Posting Date", '..%1', CALCDATE('-1D', StartDate));
//         if GL.FindFirst() then
//             GL.CalcSums(Amount);
//         exit(GL.Amount);
//     end;

//     local procedure GetPurchases(AccountNo: Code[20]; StartDate: Date; EndDate: Date): Decimal
//     var
//         GL: Record "G/L Entry";
//         PostedPurchInv: Record "Purch. Inv. Header";
//         PostedPurchShipment: Record "Purch. Rcpt. Header";
//         Total: Decimal;
//     begin
//         Total := 0;
//         GL.SetRange("G/L Account No.", AccountNo);
//         GL.SetRange("Posting Date", StartDate, EndDate);
//         // GL.SetFilter("External Document No.", '<>%1', '');
//         // if GL.FindFirst() then
//         //     GL.CalcSums(Amount);
//         // exit(GL.Amount);
//         if GL.FindSet() then
//             repeat
//                 if PostedPurchInv.Get(GL."Document No.") or PostedPurchShipment.Get(Gl."Document No.") then //TMY-ashik-4/28/2025 
//                     Total := Total + GL.Amount;
//             until GL.Next() = 0;
//         exit(Total);
//     end;

//     local procedure GetClosingStock(AccountNo: Code[20]; EndDate: Date): Decimal
//     var
//         GL: Record "G/L Entry";
//     begin
//         GL.SetRange("G/L Account No.", AccountNo);
//         GL.SetFilter("Posting Date", '..%1', EndDate);
//         if GL.FindFirst() then
//             GL.CalcSums(Amount);
//         exit(GL.Amount);
//     end;

//     var
//         StartDate: Date;
//         EndDate: Date;
//         AccountNo: Code[100];
//         OpeningStock: Decimal;
//         Purchases: Decimal;
//         ClosingStock: Decimal;
//         Total: Decimal;
// }

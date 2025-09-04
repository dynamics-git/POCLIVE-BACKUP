//Ayan  - disabled by amit sir on 28/07/25
// reportextension 50003 "Adjust Cost - Item Entries Ext" extends "Adjust Cost - Item Entries"
// {
//     requestpage
//     {
//         layout
//         {
//             addlast(Options)
//             {
//                 field(SelectedMonth; SelectedMonth)
//                 {
//                     ApplicationArea = All;
//                     Caption = 'Select Month';
//                     ToolTip = 'Select a month to automatically apply a Posting Date filter.';
//                 }
//             }
//         }

//         trigger OnOpenPage()
//         begin
//             // Set default to current month
//             // SelectedMonth := Date2DMY(Today(), 2) - 1;

//             // Default to 'None' (i.e., no filter)
//             SelectedMonth := SelectedMonth::"None";
//         end;
//     }

//     trigger OnPreReport()
//     var
//         StartDate: Date;
//         EndDate: Date;
//         Year: Integer;
//     begin
//         if SelectedMonth = SelectedMonth::"None" then
//             exit; // Do not apply any filters

//         // Get current year (you can extend to allow user selection if needed)
//         Year := Date2DMY(Today(), 3);
//         StartDate := DMY2Date(1, SelectedMonth + 1, Year); // +1 because Option value starts from 0

//         // Get last day of the selected month
//         if SelectedMonth + 1 in [1, 3, 5, 7, 8, 10, 12] then
//             EndDate := DMY2Date(31, SelectedMonth + 1, Year)
//         else
//             if SelectedMonth + 1 in [4, 6, 9, 11] then
//                 EndDate := DMY2Date(30, SelectedMonth + 1, Year)
//             else
//                 if (Year mod 4 = 0) and ((Year mod 100 <> 0) or (Year mod 400 = 0)) then
//                     EndDate := DMY2Date(29, 2, Year) // Leap year
//                 else
//                     EndDate := DMY2Date(28, 2, Year);

//         // Apply Posting Date filter to Item Ledger Entry table

//         SetTableViewFilters(StartDate, EndDate);

//     end;

//     local procedure SetTableViewFilters(StartDate: Date; EndDate: Date)
//     var
//         Item: Record Item;
//         ILE: Record "Item Ledger Entry";
//     begin
//         // Item.SetRange("Posting Date", StartDate, EndDate);
//         // Item.SetRange("Date Filter", StartDate, EndDate);
//         ILE.SetRange("Posting Date", StartDate, EndDate);
//     end;

//     var
//         SelectedMonth: Option "None",January,February,March,April,May,June,July,August,September,October,November,December;
// }

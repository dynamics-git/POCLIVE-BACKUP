// page 50025 "Ports Listing"
// {
//     ApplicationArea = All;
//     Caption = 'Ports Listing';
//     PageType = List;
//     SourceTable = "Ports Listing";
//     UsageCategory = Administration;

//     layout
//     {
//         area(content)
//         {
//             repeater(General)
//             {
//                 field("Code"; Rec."Code")
//                 {
//                     ApplicationArea = All;
//                     ToolTip = 'Specifies the value of the Code field.';
//                 }
//                 field(Description; Rec.Description)
//                 {
//                     ApplicationArea = All;
//                     ToolTip = 'Specifies the value of the Description field.';
//                 }
//                 field(Country; Rec.Country)
//                 {
//                     ApplicationArea = All;
//                     ToolTip = 'Specifies the value of the Country field.';
//                     // TableRelation = "Country/Region";
//                     trigger OnLookup(var Text: Text): Boolean
//                     var
//                         Country: Record "Country/Region";
//                     begin
//                         if Page.RunModal(Page::"Countries/Regions", Country) = Action::LookupOK then begin
//                             Rec.Country := Country.Code;
//                         end;
//                     end;
//                 }
//                 field(Region; Rec.Region)
//                 {
//                     ApplicationArea = All;
//                     ToolTip = 'Specifies the value of the Region field.';
//                     // TableRelation = Region;
//                     trigger OnLookup(var Text: Text): Boolean
//                     var
//                         Region: Record Region;
//                     begin
//                         if Page.RunModal(Page::Region, Region) = Action::LookupOK then begin
//                             Rec.Country := Region.Code;
//                         end;
//                     end;
//                 }
//             }
//         }
//     }
// }

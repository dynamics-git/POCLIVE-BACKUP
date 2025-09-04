page 50255 "Port List_POC-Log_Shp"
{
    ApplicationArea = All;
    Caption = 'Port List';
    PageType = List;
    SourceTable = "Port_POC-Log_Shp";
    UsageCategory = Administration;

    layout
    {
        area(content)
        {
            repeater(General)
            {
                field("Code"; Rec."Code")
                {
                    ToolTip = 'Specifies the value of the Code field.';
                    ApplicationArea = All;
                }
                field(Description; Rec.Description)
                {
                    ToolTip = 'Specifies the value of the Description field.';
                    ApplicationArea = All;
                }
                field(Country; Rec.Country)
                {
                    ToolTip = 'Specifies the value of the Country field.';
                    ApplicationArea = All;
                    trigger OnLookup(var Text: Text): Boolean
                    var
                        Country: Record "Country/Region";
                    begin
                        if Page.RunModal(Page::"Countries/Regions", Country) = Action::LookupOK then begin
                            Rec.Country := Country.Code;
                        end;
                    end;
                }
                field(Region; Rec.Region)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Region field.';
                    trigger OnLookup(var Text: Text): Boolean
                    var
                        Region: Record Region;
                    begin
                        if Page.RunModal(Page::Region, Region) = Action::LookupOK then begin
                            Rec.Region := Region.Code;
                        end;
                    end;
                }
                field("Currency Code"; "Currency Code")
                {
                    ApplicationArea = all;
                }
                field("Weighbrifdge Charges"; "Weighbrifdge Charges")
                {
                    ApplicationArea = all;
                }
                field("VGM Charges"; "VGM Charges")
                {
                    ApplicationArea = all;
                }
            }
        }
    }
}

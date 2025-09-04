page 50258 "FreightComparison_POC-Log_Shp"
{
    ApplicationArea = All;
    Caption = 'Freight Comparison';
    PageType = List;
    SourceTable = "FreightComparison_POC-Log_Shp";
    SourceTableView = sorting(Code) where(Archieve = filter(= false));
    UsageCategory = Administration;

    layout
    {
        area(content)
        {
            repeater(General)
            {
                field(Code; Rec.Code)
                {
                    ToolTip = 'Specifies the value of the Code field.';
                    ApplicationArea = All;
                    trigger OnAssistEdit()
                    begin
                        if AssistEdit(xRec) then
                            CurrPage.Update();
                    end;
                }
                field(Department; Rec.Department)
                {
                    ToolTip = 'Specifies the value of the Department field.';
                    ApplicationArea = All;
                }
                field("Equipment Type"; Rec."Equipment Type")
                {
                    ToolTip = 'Specifies the value of the Equipment Type field.';
                    ApplicationArea = All;
                }
                field("Vendor No."; Rec."Vendor No.")
                {
                    ToolTip = 'Specifies the value of the Vendor No. field.';
                    ApplicationArea = All;
                    trigger OnLookup(var Text: Text): Boolean
                    var
                        Vendors: Record Vendor;
                    begin
                        if Page.RunModal(Page::"Vendor List", Vendors) = Action::LookupOK then begin
                            Rec."Vendor No." := Vendors."No.";
                            Rec."Vendor Name" := Vendors.Name;
                        end;
                    end;
                }
                field("Vendor Name"; Rec."Vendor Name")
                {
                    ToolTip = 'Specifies the value of the Vendor Name field.';
                    ApplicationArea = All;
                    // trigger OnLookup(var Text: Text): Boolean
                    // var
                    //     Vendors: Record Vendor;
                    // begin
                    //     if Page.RunModal(Page::"Vendor List", Vendors) = Action::LookupOK then begin
                    //         Rec."Vendor Name" := Vendors.Name;
                    //     end;
                    // end;
                }
                field(Rate; Rec.Rate)
                {
                    ToolTip = 'Specifies the value of the Rate field.';
                    ApplicationArea = All;
                }
                field("Date Quote"; Rec."Date Quote")
                {
                    ToolTip = 'Specifies the value of the Date Quote field.';
                    ApplicationArea = All;
                }
                field("Tank Operator/Agent"; Rec."Tank Operator/Agent")
                {
                    ToolTip = 'Specifies the value of the Tank Operator/Agent field.';
                    ApplicationArea = All;
                    trigger OnLookup(var Text: Text): Boolean
                    var
                        Vendors: Record Vendor;
                    begin
                        if Page.RunModal(Page::"Vendor List", Vendors) = Action::LookupOK then begin
                            Rec."Tank Operator/Agent" := Vendors.Name;
                        end;
                    end;
                }
                field(Liner; Rec.Liner)
                {
                    ToolTip = 'Specifies the value of the Liner field.';
                    ApplicationArea = All;
                    trigger OnLookup(var Text: Text): Boolean
                    var
                        Vendors: Record Vendor;
                    begin
                        if Page.RunModal(Page::"Vendor List", Vendors) = Action::LookupOK then begin
                            Rec.Liner := Vendors.Name;
                        end;
                    end;
                }
                field("Port of Loading"; Rec."Port of Loading")
                {
                    ToolTip = 'Specifies the value of the Port of Loading field.';
                    ApplicationArea = All;
                    trigger OnLookup(var Text: Text): Boolean
                    var
                        Ports: Record "Port_POC-Log_Shp";
                    begin
                        if Page.RunModal(Page::"Port List_POC-Log_Shp", Ports) = Action::LookupOK then begin
                            Rec."Port of Loading" := Ports.Code;
                        end;
                    end;
                }
                field("Port of Discharge"; Rec."Port of Discharge")
                {
                    ToolTip = 'Specifies the value of the Port of Discharge field.';
                    ApplicationArea = All;
                    trigger OnLookup(var Text: Text): Boolean
                    var
                        Ports: Record "Port_POC-Log_Shp";
                        Region: Record Region;
                    begin
                        if Page.RunModal(Page::"Port List_POC-Log_Shp", Ports) = Action::LookupOK then begin
                            Rec."Port of Discharge" := Ports.Code;
                            Rec.Region := Ports.Region;
                            if Region.Get(Ports.Region) then
                                Rec.Buffering := Region.Buffering;
                        end;
                    end;
                }
                field(Buffering; Rec.Buffering)
                {
                    ToolTip = 'Specifies the value of the Buffering field.';
                    ApplicationArea = All;
                }
                field(Region; Rec.Region)
                {
                    ToolTip = 'Specifies the value of the Region field.';
                    ApplicationArea = All;
                }
                field("Final Destination/Terminal"; Rec."Final Destination/Terminal")
                {
                    ToolTip = 'Specifies the value of the Final Destination/Terminal field.';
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
                            // Rec.Country := Country.Name;
                            Rec.Country := Country.Code;
                        end;
                    end;
                }
                field("Valid From"; Rec."Valid From")
                {
                    ToolTip = 'Specifies the value of the Valid From field.';
                    ApplicationArea = All;
                }
                field("Valid To"; Rec."Valid To")
                {
                    ToolTip = 'Specifies the value of the Valid To field.';
                    ApplicationArea = All;
                }
                field("MISC Surcharge"; Rec."MISC Surcharge")
                {
                    ToolTip = 'Specifies the value of the MISC Surcharge field.';
                    ApplicationArea = All;
                }
                field(Remarks; Rec.Remarks)
                {
                    ToolTip = 'Specifies the value of the Remarks field.';
                    ApplicationArea = All;
                }

                field(Archieve; Rec.Archieve)
                {
                    ToolTip = 'Specifies the value of the Archieve field.';
                    ApplicationArea = All;
                }

            }
        }
    }

    actions
    {
        area(Processing)
        {
            action("&Archieve")
            {
                ApplicationArea = All;
                Caption = 'Archieve';
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;

                trigger OnAction()
                var
                    FreightComparison: Record "FreightComparison_POC-Log_Shp";
                begin
                    if Confirm('Add this record to archieve?', true) then begin
                        CurrPage.SetSelectionFilter(FreightComparison);
                        if FreightComparison.FindSet() then begin
                            repeat
                                Rec.Archieve := true;
                            until FreightComparison.Next() = 0;
                        end;
                        Message('The selected record have been added to archieve.');
                    end;
                end;
            }
        }

    }
}

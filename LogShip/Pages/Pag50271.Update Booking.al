page 50271 "Booking Card New"
{
    // ApplicationArea = All;
    Caption = 'Booking Card new';
    PageType = Document;
    SourceTable = "Booking Header_POC-Log_Shp";
    InsertAllowed = true;
    DelayedInsert = true;


    layout
    {
        area(content)
        {
            group(General)
            {
                field("Shipping Method"; rec."Shipping Method")
                {
                    ApplicationArea = all;
                    //Editable = false;
                    Caption = 'Incoterm Term';
                }
                field("Incoterm Destination"; Rec."Incoterm Destination")
                {
                    ToolTip = 'Specifies the value of the Incoterm Destination field.';
                    ApplicationArea = All;
                    //Editable = false;
                }
                field("Port of Loading"; Rec."Port of Loading")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Port of Loading field.';
                    TableRelation = "Port_POC-Log_Shp".Code;

                    trigger OnValidate()
                    var
                        PortPoc: Record "Port_POC-Log_Shp";
                    begin
                        PortPoc.Reset();
                        PortPoc.SetRange(Code, "Port of Loading");
                        if PortPoc.FindFirst() then begin
                            rec."Port of Loading Description" := PortPoc.Description;
                        end;
                    end;
                }
                field("Port of Loading Description"; "Port of Loading Description")
                {
                    ApplicationArea = all;
                    Editable = false;
                }

                field("Port of Discharge"; Rec."Port of Discharge")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Port of Discharge field.';
                    TableRelation = "Port_POC-Log_Shp".Code;
                    trigger OnValidate()
                    var
                        PortPoc: Record "Port_POC-Log_Shp";
                    begin
                        PortPoc.Reset();
                        PortPoc.SetRange(Code, "Port of Discharge");
                        if PortPoc.FindFirst() then begin
                            rec."Port of Discharge Description" := PortPoc.Description;
                        end;
                    end;

                }
                field("Final Destination"; Rec."Final Destination")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Final Destination field.';
                    TableRelation = "Port_POC-Log_Shp".Code;
                    trigger OnValidate()
                    var
                        PortPoc: Record "Port_POC-Log_Shp";
                    begin
                        PortPoc.Reset();
                        PortPoc.SetRange(Code, "Final Destination");
                        if PortPoc.FindFirst() then begin
                            rec."Final Destination Description" := PortPoc.Description;
                        end;
                    end;
                }
                field("Final Destination Description"; "Final Destination Description")
                {
                    ApplicationArea = all;
                    Editable = false;
                }
                field("Equipment Type"; rec."Equipment Type")
                {
                    ApplicationArea = all;
                    //Editable = false;
                }

            }
        }
    }
    var
        SalesAndRecivableSetup: Record "Sales & Receivables Setup";
        ShowReqForCOA: Boolean;
        Emtpy: Boolean;

        Text: text[100];
        Iseditable: Boolean;

}




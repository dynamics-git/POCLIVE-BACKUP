page 50251 "SalesCall-offCard_POC-Log_Shp"
{
    //ApplicationArea = All;
    Caption = 'Sales Call-off Card';
    PageType = Document;
    SourceTable = "SalesCall-offHdr_POC-Log_Shp";
    InsertAllowed = false;

    layout
    {
        area(content)
        {
            group("General All")
            {
                Caption = 'General';
                Visible = AllVisible;
                // Visible = false; //Not needed
                ShowCaption = true;
                field("Call-off ID"; Rec."Call-off ID")
                {
                    ToolTip = 'Specifies the value of the Call-off ID field.';
                    ApplicationArea = All;
                }
                field("Call-off Date"; Rec."Call-off Date")
                {
                    ToolTip = 'Specifies the value of the Call-off Date field.';
                    ApplicationArea = All;
                }
                field("Sales PIC"; Rec."Sales PIC")
                {
                    ToolTip = 'Specifies the value of the Sales PIC field.';
                    ApplicationArea = All;
                }

                field("Type"; Rec."Type")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Type field.';

                    trigger OnValidate()
                    begin
                        InitializeVariables();
                    end;
                }
                field("Tare Weight"; rec."Tare Weight")
                {
                    ApplicationArea = all;
                    Editable = false;
                }
                field("Ship to Party"; "Ship to Party")
                {
                    ApplicationArea = all;
                }
                field("Ship To"; Rec."Ship To")
                {
                    ToolTip = 'Specifies the value of the Ship To field.';
                    ApplicationArea = All;
                }

                field("Address 2"; Rec."Address 2")
                {
                    ToolTip = 'Specifies the value of the Address 2 field.';
                    ApplicationArea = All;
                }
                field(City; Rec.City)
                {
                    ToolTip = 'Specifies the value of the City field.';
                    ApplicationArea = All;
                }
                // field(State; Rec.State)
                // {
                //     ToolTip = 'Specifies the value of the State field.';
                //     ApplicationArea = All;
                // }
                field(Postcode; Rec.Postcode)
                {
                    ToolTip = 'Specifies the value of the Postcode field.';
                    ApplicationArea = All;
                }
                field("Bill To"; Rec."Bill To")
                {
                    ToolTip = 'Specifies the value of the Bill To field.';
                    ApplicationArea = All;
                }
                field("Sales Trip No."; REC."Sales Trip No.")
                {
                    ApplicationArea = all;
                }
                field("Lot No."; Rec."Lot No.")
                {
                    ToolTip = 'Specifies the value of the Lot No. field.';
                    ApplicationArea = All;
                }
                field("Contract No."; Rec."Contract No.")
                {
                    ToolTip = 'Specifies the value of the Contract No. field.';
                    ApplicationArea = All;
                    Visible = false;
                }
                field("Customer Name"; Rec."Customer Name")
                {
                    ToolTip = 'Specifies the value of the Customer Name field.';
                    ApplicationArea = All;
                }
                field("Combined Qty. per Shpt"; Rec."Combined Qty. per Shpt")
                {
                    ToolTip = 'Specifies the value of the Combined Quantity per Shipment field.';
                    ApplicationArea = All;
                }
                field("Customer PO"; Rec."Customer PO")
                {
                    ToolTip = 'Specifies the value of the Customer PO field.';
                    ApplicationArea = All;
                }
                field("Customer PO Date"; Rec."Customer PO Date")
                {
                    ApplicationArea = All;
                }
                field("Item No. "; Rec."Item No. ")
                {
                    ToolTip = 'Specifies the value of the Item No.  field.';
                    ApplicationArea = All;
                }

                field(Description; Rec.Description)
                {
                    ToolTip = 'Specifies the value of the Description field.';
                    ApplicationArea = All;
                }
                field("Description 2"; Rec."Description 2")
                {
                    ToolTip = 'Specifies the value of the Description 2 field.';
                    ApplicationArea = All;
                }
                field(Quantity; Rec.Quantity)
                {
                    ToolTip = 'Specifies the value of the Quantity field.';
                    ApplicationArea = All;
                }
                field("Unit of Measure Code"; "Unit of Measure Code")
                {
                    ApplicationArea = all;
                    Editable = false;
                }
                field("Warehouse Location"; Rec."Warehouse Location")
                {
                    ToolTip = 'Specifies the value of the Warehouse Location field.';
                    ApplicationArea = All;
                    // Editable = false;

                }
                field("Prod. Order Quantity"; Rec."Prod. Order Quantity")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Prod. Order Quantity field.';
                }



                field("Shipping Method"; Rec."Shipping Method")
                {
                    ToolTip = 'Specifies the value of the Shipping Method field.';
                    ApplicationArea = All;
                    // Caption = 'Incoterm Term';
                    Editable = true;
                    Visible = false;
                }

                field("Equipment Type"; Rec."Equipment Type")
                {
                    ToolTip = 'Specifies the value of the Equipment Type field.';
                    ApplicationArea = ALL;
                    //TMY/Samia//021023//Sales call off equipment type is changed to option
                    /*
                    trigger OnLookup(var Text: Text): Boolean
                    var
                        ET: Record "Equipment Type_POC-Log_Shp";
                    begin
                        //Samia
                        ET.Reset();
                        // if ET.FindFirst() then begin
                        if Page.RunModal(Page::"Equipment Type_POC-Log_Shp", ET) = Action::LookupOK then Rec."Equipment Type" := ET.Code // end;
                                                                                                                                         //
                    end;
                    */
                }
                field("Shipping Type"; Rec."Shipping Type")
                {
                    ApplicationArea = All;
                    Visible = false;
                    // trigger OnValidate()
                    // begin
                    //     if ((Rec."Shipping Type" = Rec."Shipping Type"::"Chartered Lorry") or (Rec."Shipping Type" = Rec."Shipping Type"::"LCL Lorry") or (Rec."Shipping Type" = Rec."Shipping Type"::"LCL Shipment") or (Rec."Shipping Type" = Rec."Shipping Type"::"Air Shipment")) then begin
                    //         if Rec."Equipment Type" <> Rec."Equipment Type"::Lorry then
                    //             Error('If the Equipment Type is Lorry then only Charterred Lorry or LCL Lorry can be selected as the Shipping Type.');
                    //     end
                    //     else
                    //         if (Rec."Shipping Type" = Rec."Shipping Type"::"Road Tanker") then begin
                    //             if Rec."Equipment Type" <> Rec."Equipment Type"::Tanker then
                    //                 Error('If the Equipment Type is Tanker then only Road Tanker can be selected as the Shipping Type.');
                    //         end
                    //         else
                    //             if ((Rec."Shipping Type" = Rec."Shipping Type"::"Isotank by Road") or (Rec."Shipping Type" = Rec."Shipping Type"::Isotank)) then begin
                    //                 if Rec."Equipment Type" <> Rec."Equipment Type"::Isotank then
                    //                     Error('If the Equipment Type is Isotank then only Isotank by Road or Isotank can be selected as the Shipping Type.');
                    //             end
                    //             else
                    //                 if ((Rec."Shipping Type" = Rec."Shipping Type"::"20ft GP") or (Rec."Shipping Type" = Rec."Shipping Type"::"40ft GP")) then begin
                    //                     if Rec."Equipment Type" <> Rec."Equipment Type"::Container then
                    //                         Error('If the Equipment Type is Isotank then only 20ft GP or 40ft GP can be selected as the Shipping Type.');
                    //                 end
                    //                 else
                    //                     if (Rec."Shipping Type" = Rec."Shipping Type"::Flexibags) then begin
                    //                         if Rec."Equipment Type" <> Rec."Equipment Type"::Flexitank then
                    //                             Error('If the Equipment Type is Flexibags then only Flexibags can be selected as the Shipping Type.');
                    //                     end
                    //                     else
                    //                         Rec."Shipping Type" := Rec."Shipping Type"::" ";
                    // end;
                }

                field("Number of Equipment"; Rec."Number of Equipment")
                {
                    ToolTip = 'Specifies the value of the Number of Equipment field.';
                    ApplicationArea = All;
                    Visible = true;
                }
                field(Equipment; Rec.Equipment)
                {
                    ApplicationArea = all;
                }
                field("Freight (Budget)"; Rec."Freight (Budget)")
                {
                    ToolTip = 'Specifies the value of the Freight (Budget) field.';
                    ApplicationArea = All;
                }
                field("Assigned User ID"; Rec."Assigned User ID")
                {
                    ApplicationArea = All;
                    // TableRelation = User."User Name";
                    // trigger OnLookup(var Text: Text): Boolean
                    // var
                    //     User: Record User;
                    // begin
                    //     if Page.RunModal(Page::Users, User) = Action::LookupOK then begin
                    //         Rec."Assigned User ID" := User."User Name";
                    //     end;
                    // end;

                }
                field("Insurance (Budget)"; Rec."Insurance (Budget)")
                {
                    ToolTip = 'Specifies the value of the Insurance (Budget) field.';
                    ApplicationArea = All;
                }
                field("Freight Costing"; Rec."Freight Costing")
                {
                    ToolTip = 'Specifies the value of the Freight Costing field.';
                    ApplicationArea = All;
                }
                field("Destination "; Rec."Destination")
                {
                    ToolTip = 'Specifies the value of the Destination  field.';
                    ApplicationArea = All;
                }
                field("Cust Requested Delivery Date"; Rec."Cust Requested Delivery Date")
                {
                    ToolTip = 'Specifies the value of the Customer Requested Delivery Date field.';
                    ApplicationArea = All;
                }
                field("Cust Requested Arrival Date"; Rec."Cust Requested Arrival Date")
                {
                    ToolTip = 'Specifies the value of the Customer Requested Arrival Date field.';
                    ApplicationArea = All;
                }
                field("Payment Terms"; Rec."Payment Terms")
                {
                    ToolTip = 'Specifies the value of the Payment Terms field.';
                    ApplicationArea = All;
                    Editable = true;
                }
                field("Shipment Method Code"; rec."Shipment Method Code")
                {
                    ApplicationArea = all;
                    Editable = true;
                    Caption = 'Incoterm term';

                    // Caption = 'Incoterm Term';

                }
                field(Destination; rec.Destination)
                {
                    ApplicationArea = all;
                }
                field("Payment Status "; Rec."Payment Status ")
                {
                    ToolTip = 'Specifies the value of the Payment Status  field.';
                    ApplicationArea = All;
                }
                field("Cargo Readiness (LTO)"; Rec."Cargo Readiness (LTO)")
                {
                    ToolTip = 'Specifies the value of the Cargo Readiness (LTO) field.';
                    ApplicationArea = All;
                }
                field(Rspo; rec.Rspo)
                {
                    ApplicationArea = all;
                    trigger OnValidate()
                    var
                        compInf: Record "Company Information";
                    begin
                        if rec.Rspo = true then
                            compInf.get();
                        if compInf.FindFirst() then
                            rec."RSPO Certification No." := compInf."RSPO Certificate Number";
                        rec."RSPO Expiry Date" := compInf."RSPO Certificate Expiry Date";
                        if rec.Rspo = false then
                            rec."RSPO Certification No." := '';
                        rec."RSPO Expiry Date" := 0D;
                    end;
                }
                field("RSPO Certification No."; "RSPO Certification No.")
                {
                    ApplicationArea = all;
                }
                field("RSPO Expiry Date"; "RSPO Expiry Date")
                {
                    ApplicationArea = all;
                }
                field("RSPO MB"; "RSPO MB")
                {
                    ApplicationArea = all;
                }
                field("RSPO SG"; "RSPO SG")
                {
                    ApplicationArea = all;
                }

                field(Remarks; Rec.Remarks)
                {
                    ToolTip = 'Specifies the value of the Remarks field.';
                    ApplicationArea = All;
                    MultiLine = true;
                }
                field("Cont/Blanket Order Line No."; rec."Cont/Blanket Order Line No.")
                {
                    ApplicationArea = all;
                    Editable = false;
                }
                group("Order Info")
                {
                    field("Sales Order No."; Rec."Sales Order No.")
                    {
                        ToolTip = 'Specifies the value of the Sales Order No. field.';
                        ApplicationArea = All;
                    }
                    field("Sales Line No."; Rec."Sales Line No.")
                    {
                        ToolTip = 'Specifies the value of the Sales Line No. field.';
                        ApplicationArea = All;
                    }
                    field("Prod. Order No."; Rec."Prod. Order No.")
                    {
                        ApplicationArea = All;
                        ToolTip = 'Specifies the value of the Prod. Order No. field.';
                    }
                    field("Production Status"; Rec."Production Status")
                    {
                        ApplicationArea = All;
                        ToolTip = 'Specifies the value of the Production Status field.';
                    }
                    field("Booking No."; Rec."Booking No.")
                    {
                        ToolTip = 'Specifies the value of the Booking No. field.';
                        ApplicationArea = All;
                    }
                    field("Booking Line No."; Rec."Booking Line No.")
                    {
                        ToolTip = 'Specifies the value of the Booking Line No. field.';
                        ApplicationArea = All;
                    }
                    field("Responsible Department"; Rec."Responsible Department")
                    {
                        ToolTip = 'Specifies the value of the Responsible Department field.';
                        ApplicationArea = All;
                    }
                    field("Marking No."; Rec."Marking No.")
                    {
                        ToolTip = 'Specifies the value of the Marking No. field.';
                        ApplicationArea = All;
                    }
                }
                field("Other Comments No."; Rec."Other Comments No.")
                {
                    ToolTip = 'Specifies the value of the Other Comments No. field.';
                    ApplicationArea = All;
                }
                field("Packing Types"; Rec."Packing Types")
                {
                    ToolTip = 'Specifies the value of the Packing Types field.';
                    ApplicationArea = All;
                    Editable = true;
                }
                field("Packing Description"; Rec."Packing Description")
                {
                    ToolTip = 'Specifies the value of the Packing Description field.';
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Specification ID"; Rec."Specification ID")
                {
                    ToolTip = 'Specifies the value of the Specification ID field.';
                    ApplicationArea = All;
                }


                group(Shipping)
                {
                    // field("Shipping Method"; Rec."Shipping Method")
                    // {
                    //     ToolTip = 'Specifies the value of the Shipping Method field.';
                    //     ApplicationArea = All;
                    //     Caption = 'Incoterm Term';
                    //     Editable = true;
                    // }
                    field("Shipping Code"; Rec."Shipping Code")
                    {
                        ApplicationArea = All;
                        ToolTip = 'Specifies the value of the Shipping Code field.';
                        Editable = true;
                    }
                    field("Shipping Agent Code"; Rec."Shipping Agent Code")
                    {
                        ApplicationArea = All;
                        ToolTip = 'Specifies the value of the Shipping Agent Code field.';
                    }
                    field("Agent Service"; Rec."Agent Service")
                    {
                        ApplicationArea = All;
                        ToolTip = 'Specifies the value of the Agent Service field.';
                    }
                    field("Package Tracking No"; Rec."Package Tracking No")
                    {
                        ApplicationArea = All;
                        ToolTip = 'Specifies the value of the Package Tracking No field.';
                    }
                    field("Incoterm Destination"; Rec."Incoterm Destination")
                    {
                        ApplicationArea = All;
                        ToolTip = 'Specifies the value of the Incoterm Destination field.';
                        //TMY-ashik-8-oct-2024- bug 368
                        // TableRelation = "Port_POC-Log_Shp".Code;
                        // trigger OnLookup(var Text: Text): Boolean
                        // var
                        //     Port: Record "Port_POC-Log_Shp";
                        // begin
                        //     // Port.Reset();
                        //     if Page.RunModal(Page::"Port List_POC-Log_Shp", Port) = Action::LookupOK then Rec."Incoterm Destination" := Port.Code
                        // end;
                    }
                    field("HS Code"; Rec."HS Code")
                    {
                        ApplicationArea = All;
                        ToolTip = 'Specifies the value of the HS Code field.';
                        Editable = false; //TMY/Samia//051023
                    }
                    field("Final Destination"; Rec."Final Destination")
                    {
                        ApplicationArea = All;
                        ToolTip = 'Specifies the value of the Final Destination field.';
                        //TMY-ashik-8-oct-2024- bug 368
                        // TableRelation = "Port_POC-Log_Shp".Code;
                        // trigger OnLookup(var Text: Text): Boolean
                        // var
                        //     Ports: Record "Port_POC-Log_Shp";
                        // begin
                        //     if Page.RunModal(Page::"Port List_POC-Log_Shp", Ports) = Action::LookupOK then begin
                        //         Rec."Final Destination" := Ports.Code;
                        //     end;
                        // end;
                    }
                    field("Port of Loading"; Rec."Port of Loading")
                    {
                        ApplicationArea = All;
                        ToolTip = 'Specifies the value of the Port of Loading field.';
                        Editable = true;
                        //TMY-ashik-8-oct-2024- bug 368
                        // TableRelation = "Port_POC-Log_Shp".Code;
                        // trigger OnLookup(var Text: Text): Boolean
                        // var
                        //     Ports: Record "Port_POC-Log_Shp";
                        // begin
                        //     if Page.RunModal(Page::"Port List_POC-Log_Shp", Ports) = Action::LookupOK then begin
                        //         Rec."Port of Loading" := Ports.Code;
                        //     end;
                        // end;
                    }
                    field("Port of Discharge"; Rec."Port of Discharge")
                    {
                        ApplicationArea = All;
                        ToolTip = 'Specifies the value of the Port of Discharge field.';
                        //TMY-ashik-8-oct-2024- bug 368
                        // TableRelation = "Port_POC-Log_Shp".Code;
                        // trigger OnLookup(var Text: Text): Boolean
                        // var
                        //     Ports: Record "Port_POC-Log_Shp";
                        // begin
                        //     if Page.RunModal(Page::"Port List_POC-Log_Shp", Ports) = Action::LookupOK then begin
                        //         Rec."Port of Discharge" := Ports.Code;
                        //     end;
                        // end;
                    }

                    field("Port of Discharge 2"; Rec."Port of Discharge 2")
                    {
                        ApplicationArea = All;
                        ToolTip = 'Specifies the value of the Port of Discharge field.';
                        //TMY-ashik-8-oct-2024- bug 368
                        // TableRelation = "Port_POC-Log_Shp".Code;
                        // trigger OnLookup(var Text: Text): Boolean
                        // var
                        //     Ports: Record "Port_POC-Log_Shp";
                        // begin
                        //     if Page.RunModal(Page::"Port List_POC-Log_Shp", Ports) = Action::LookupOK then begin
                        //         Rec."Port of Discharge 2" := Ports.Code;
                        //     end;
                        // end;
                    }

                    field(Acknowledge; Rec.Acknowledge)
                    {
                        ApplicationArea = All;
                        ToolTip = 'Specifies the value of the Acknowledge field.';
                        Visible = false; //TMY/Samia//051023
                    }
                }
                field(Department; Rec.Department)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Department field.';
                    Visible = false; //TMY/Samia//051023
                }
                field(Updated; Rec.Updated)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Updated field.';
                }
                field("Last Updated"; Rec."Last Updated")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Last Updated field.';
                }
                field("Firm Planned Order No."; Rec."Firm Planned Order No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Firm Planned Order No. field.';
                }
                field("Cargo Readiness Status"; Rec."Cargo Readiness Status")
                {
                    ApplicationArea = All;
                    Editable = true;
                }
                field("Vessel Closing Rmks (ETD date)"; Rec."Vessel Closing Rmks (ETD date)")
                {
                    ApplicationArea = All;
                    Editable = true;
                }
                field("Vessel Name"; "Vessel Name")
                {
                    ApplicationArea = all;
                    Editable = true;
                }
                field("Delivery Number"; rec."Delivery Number")
                {
                    ApplicationArea = all;
                    Editable = true;
                }
                field("Shipment Period"; Rec."Shipment Period")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("PPD Est Gross Weight"; "PPD Est Gross Weight")
                {
                    ApplicationArea = all;
                    Editable = false;
                }
                field("Cargo Readiness Date"; "Cargo Readiness Date")
                {
                    ApplicationArea = all;
                    Editable = false;
                }
                field("Company Bank Account Code "; "Company Bank Account Code ")

                {
                    ApplicationArea = all;
                    Editable = false;
                }
                field("LC Details"; "LC Details")
                {
                    ApplicationArea = all;
                    Editable = false;
                    MultiLine = true;
                }
                // field("LC Details 2"; "LC Details 2")
                // {
                //     ApplicationArea = all;
                //     Editable = false;
                //     MultiLine = true;
                // }

                // TMY /ADARSH / 12-04-24
                field("PACKED ITEM"; rec."PACKED ITEM")
                {
                    ApplicationArea = all;
                    Editable = false;
                }

                field("Sell-to Customer No."; "Sell-to Customer No.")
                {
                    ApplicationArea = all;
                    Editable = false;

                }
                field("Bill-to Address"; "Bill-to Address")
                {
                    ApplicationArea = all;
                    Editable = false;

                }
                field("Bill-to Address 2"; "Bill-to Address 2")
                {
                    ApplicationArea = all;
                    Editable = false;


                }
                field("Bill-to Post Code"; "Bill-to Post Code")
                {
                    ApplicationArea = all;
                    Editable = false;

                }
                field("Sell-to Country/Region Code"; "Sell-to Country/Region Code")
                {
                    ApplicationArea = all;
                    Editable = false;

                }
                field("MPOB Status"; Rec."MPOB Status")
                {
                    ApplicationArea = All;
                    Editable = false;
                }

                // TMY /ADARSH / 12-04-24
                field(Palatalized; Palatalized)
                {
                    ApplicationArea = all;
                    Editable = true;

                    trigger OnValidate()
                    var
                    Salestrip : Record "Sales_Trip_Planner_POC-Log_Shp";
                    begin
                            Salestrip.Reset();
                            Salestrip.SetRange("Call-Off No.","Call-off ID");
                            if Salestrip.FindSet() then 
                            Salestrip.Palatalized := rec.Palatalized;
                    end;    
                }
            }
            group("General Export")
            {
                Caption = 'General';
                Visible = ExportVisible;
                ShowCaption = true;

                field("ECall-off ID"; Rec."Call-off ID")
                {
                    ToolTip = 'Specifies the value of the Call-off ID field.';
                    ApplicationArea = All;
                }
                field("ECall-off Date"; Rec."Call-off Date")
                {
                    ToolTip = 'Specifies the value of the Call-off Date field.';
                    ApplicationArea = All;
                }
                field("ESales PIC"; Rec."Sales PIC")
                {
                    ToolTip = 'Specifies the value of the Sales PIC field.';
                    ApplicationArea = All;
                    Editable = false;
                }
                field("EType"; Rec."Type")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Type field.';
                    // Editable = false; //TMY/Samia//260923
                    //TMY/Samia//270923
                    trigger OnValidate()
                    begin
                        InitializeVariables();
                    end;
                }
                field("ETare Weight"; "Tare Weight")
                {
                    ApplicationArea = all;
                }
                field("Assigned Department"; "Assigned Department")
                {
                    ApplicationArea = all;
                }
                field("EPACKED ITEM"; rec."PACKED ITEM")
                {
                    ApplicationArea = all;
                    Editable = false;

                }
                // field("EShipment Method Code"; rec."Shipment Method Code")
                // {
                //     ApplicationArea = all;
                //     Editable = true;
                //     Caption = 'Incoterm Term';

                // }
                // TMY /ADARSH / 12-04-24

                // field("EShipment Method Code"; rec."Shipment Method Code")
                // {
                //     ApplicationArea = all;
                //     Editable = true;
                //     Caption = 'Incoterm Term';

                // }
                field("ESell-to Customer No."; rec."Sell-to Customer No.")
                {
                    ApplicationArea = all;
                    Editable = false;

                }
                field("EBill-to Address"; rec."Bill-to Address")
                {
                    ApplicationArea = all;
                    Editable = false;

                }
                field("EBill-to Address 2"; "Bill-to Address 2")
                {
                    ApplicationArea = all;
                    Editable = false;


                }
                field("EBill-to Post Code"; "Bill-to Post Code")
                {
                    ApplicationArea = all;
                    Editable = false;

                }
                field("ESell-to Country/Region Code"; "Sell-to Country/Region Code")
                {
                    ApplicationArea = all;
                    Editable = false;

                }
                // TMY /ADARSH / 12-04-24

                field("EShip to Party"; "Ship to Party")
                {
                    ApplicationArea = all;
                }
                field("EShip To"; Rec."Ship To")
                {
                    ToolTip = 'Specifies the value of the Ship To field.';
                    ApplicationArea = All;
                    Editable = false;
                }

                field("EAddress 2"; Rec."Address 2")
                {
                    ToolTip = 'Specifies the value of the Address 2 field.';
                    ApplicationArea = All;
                    Editable = false;
                }
                field(ECity; Rec.City)
                {
                    ToolTip = 'Specifies the value of the City field.';
                    ApplicationArea = All;
                    Editable = false;
                }
                // field(EState; Rec.State)
                // {
                //     ToolTip = 'Specifies the value of the State field.';
                //     ApplicationArea = All;
                //     Editable = false;
                // }
                field(EPostcode; Rec.Postcode)
                {
                    ToolTip = 'Specifies the value of the Postcode field.';
                    ApplicationArea = All;
                    Editable = false;
                }
                field("EBill To"; Rec."Bill To")
                {
                    ToolTip = 'Specifies the value of the Bill To field.';
                    ApplicationArea = All;
                    Editable = false;
                }
                field("ELot No."; Rec."Lot No.")
                {
                    ToolTip = 'Specifies the value of the Lot No. field.';
                    ApplicationArea = All;
                }
                // field("EContract No."; Rec."Contract No.")
                // {
                //     ToolTip = 'Specifies the value of the Contract No. field.';
                //     ApplicationArea = All;
                // }
                field("ECustomer Name"; Rec."Customer Name")
                {
                    ToolTip = 'Specifies the value of the Customer Name field.';
                    ApplicationArea = All;
                    Editable = false;
                }
                field("ECustomer PO"; Rec."Customer PO")
                {
                    ToolTip = 'Specifies the value of the Customer PO field.';
                    ApplicationArea = All;
                    Editable = false;
                }
                field("ECustomer PO Date"; Rec."Customer PO Date")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("EItem No. "; Rec."Item No. ")
                {
                    ToolTip = 'Specifies the value of the Item No.  field.';
                    ApplicationArea = All;
                    Editable = false;
                }
                field(EDescription; Rec.Description)
                {
                    ToolTip = 'Specifies the value of the Description field.';
                    ApplicationArea = All;
                    Editable = false;
                }
                field("EDescription 2"; Rec."Description 2")
                {
                    ToolTip = 'Specifies the value of the Description 2 field.';
                    ApplicationArea = All;
                    Editable = false;
                }
                field(EQuantity; Rec.Quantity)
                {
                    ToolTip = 'Specifies the value of the Quantity field.';
                    ApplicationArea = All;
                    Editable = false;
                }
                field("EUnit of Measure Code"; "Unit of Measure Code")
                {
                    ApplicationArea = all;
                    Editable = false;

                }
                field("EWarehouse Location"; Rec."Warehouse Location")
                {
                    ToolTip = 'Specifies the value of the Warehouse Location field.';
                    ApplicationArea = All;
                    // Editable = false;

                }



                field("EShipping Method"; Rec."Shipping Method")
                {
                    ToolTip = 'Specifies the value of the Shipping Method field.';
                    ApplicationArea = All;
                    Editable = true;
                    Visible = false;
                    // Caption = 'Incoterm Term';

                }

                field("EEquipment Type"; Rec."Equipment Type")
                {
                    ToolTip = 'Specifies the value of the Equipment Type field.';
                    ApplicationArea = ALL;

                    // trigger OnLookup(var Text: Text): Boolean
                    // var
                    //     ET: Record "Equipment Type_POC-Log_Shp";
                    // begin
                    //     //Samia
                    //     ET.Reset();
                    //     // if ET.FindFirst() then begin
                    //     if Page.RunModal(Page::"Equipment Type_POC-Log_Shp", ET) = Action::LookupOK then Rec."Equipment Type" := ET.Code // end;
                    //                                                                                                                      //
                    // end;
                }


                //New Field 
                //Shipping Type
                field("EShipping Type"; Rec."Shipping Type")
                {
                    ApplicationArea = All;
                    Visible = false;
                    // trigger OnValidate()
                    // begin
                    //     if ((Rec."Shipping Type" = Rec."Shipping Type"::"Chartered Lorry") or (Rec."Shipping Type" = Rec."Shipping Type"::"LCL Lorry") or (Rec."Shipping Type" = Rec."Shipping Type"::"LCL Shipment") or (Rec."Shipping Type" = Rec."Shipping Type"::"Air Shipment")) then begin
                    //         if Rec."Equipment Type" <> Rec."Equipment Type"::Lorry then
                    //             Error('If the Equipment Type is Lorry then only Charterred Lorry or LCL Lorry can be selected as the Shipping Type.');
                    //     end
                    //     else
                    //         if (Rec."Shipping Type" = Rec."Shipping Type"::"Road Tanker") then begin
                    //             if Rec."Equipment Type" <> Rec."Equipment Type"::Tanker then
                    //                 Error('If the Equipment Type is Tanker then only Road Tanker can be selected as the Shipping Type.');
                    //         end
                    //         else
                    //             if ((Rec."Shipping Type" = Rec."Shipping Type"::"Isotank by Road") or (Rec."Shipping Type" = Rec."Shipping Type"::Isotank)) then begin
                    //                 if Rec."Equipment Type" <> Rec."Equipment Type"::Isotank then
                    //                     Error('If the Equipment Type is Isotank then only Isotank by Road or Isotank can be selected as the Shipping Type.');
                    //             end
                    //             else
                    //                 if ((Rec."Shipping Type" = Rec."Shipping Type"::"20ft GP") or (Rec."Shipping Type" = Rec."Shipping Type"::"40ft GP")) then begin
                    //                     if Rec."Equipment Type" <> Rec."Equipment Type"::Container then
                    //                         Error('If the Equipment Type is Isotank then only 20ft GP or 40ft GP can be selected as the Shipping Type.');
                    //                 end
                    //                 else
                    //                     if (Rec."Shipping Type" = Rec."Shipping Type"::Flexibags) then begin
                    //                         if Rec."Equipment Type" <> Rec."Equipment Type"::Flexitank then
                    //                             Error('If the Equipment Type is Flexibags then only Flexibags can be selected as the Shipping Type.');
                    //                     end
                    //                     else
                    //                         Rec."Shipping Type" := Rec."Shipping Type"::" ";
                    // end;
                }

                field("ECust Requested Delivery Date"; Rec."Cust Requested Delivery Date")
                {
                    ToolTip = 'Specifies the value of the Customer Requested Delivery Date field.';
                    ApplicationArea = All;
                }
                field("ECust Requested Arrival Date"; Rec."Cust Requested Arrival Date")
                {
                    ToolTip = 'Specifies the value of the Customer Requested Arrival Date field.';
                    ApplicationArea = All;
                }
                field("EPayment Terms"; Rec."Payment Terms")
                {
                    ToolTip = 'Specifies the value of the Payment Terms field.';
                    ApplicationArea = All;
                    Editable = true;
                }
                field("EShipment Method Code"; rec."Shipment Method Code")
                {
                    ApplicationArea = all;
                    Editable = true;
                    Caption = 'Incoterm term';

                    // Caption = 'Incoterm Term';

                }
                field(EDestination; rec.Destination)
                {
                    ApplicationArea = all;
                }
                field("EPayment Status "; Rec."Payment Status ")
                {
                    ToolTip = 'Specifies the value of the Payment Status  field.';
                    ApplicationArea = All;
                }
                field(ERspo; rec.Rspo)
                {
                    ApplicationArea = all;
                    trigger OnValidate()
                    var
                        compInf: Record "Company Information";
                    begin
                        if rec.Rspo = true then
                            compInf.get();
                        if compInf.FindFirst() then
                            rec."RSPO Certification No." := compInf."RSPO Certificate Number";
                        rec."RSPO Expiry Date" := compInf."RSPO Certificate Expiry Date";
                    end;
                }
                field("ERSPO Certification No."; "RSPO Certification No.")
                {
                    ApplicationArea = all;
                }
                field("ERSPO Expiry Date"; "RSPO Expiry Date")
                {
                    ApplicationArea = all;
                }
                field("ERSPO MB"; "RSPO MB")
                {
                    ApplicationArea = all;
                }
                field("ERSPO SG"; "RSPO SG")
                {
                    ApplicationArea = all;
                }

                field(ERemarks; Rec.Remarks)
                {
                    ToolTip = 'Specifies the value of the Remarks field.';
                    ApplicationArea = All;
                    MultiLine = true;
                }


                //New Field 
                //Remarks for Logistic
                field("ERemarks for Logistic"; Rec."Remarks for Logistic")
                {
                    ApplicationArea = All;
                    MultiLine = true;
                }

                //New Field 
                //Remarks for Shipping
                field("ERemarks for Shipping"; Rec."Remarks for Shipping")
                {
                    ApplicationArea = All;
                    MultiLine = true;
                }

                //New Field 
                //Contract/Blanket Sales Order No.
                field("Contract/Blanket Order No."; Rec."Contract/Blanket Order No.")
                {
                    ApplicationArea = All;
                    Editable = false;
                }

                //New Field 
                //Contract/Blanket Order Line No. 
                field("ECont/Blanket Order Line No."; Rec."Cont/Blanket Order Line No.")
                {
                    ApplicationArea = All;
                    Editable = false;
                }

                field("ESales Order No."; Rec."Sales Order No.")
                {
                    ToolTip = 'Specifies the value of the Sales Order No. field.';
                    ApplicationArea = All;
                    Editable = false;
                }
                field("ESales Line No."; Rec."Sales Line No.")
                {
                    ToolTip = 'Specifies the value of the Sales Line No. field.';
                    ApplicationArea = All;
                    Editable = false;
                }
                field("EBooking No."; Rec."Booking No.")
                {
                    ToolTip = 'Specifies the value of the Booking No. field.';
                    ApplicationArea = All;
                    Editable = false;
                }
                field("EBooking Line No."; Rec."Booking Line No.")
                {
                    ToolTip = 'Specifies the value of the Booking Line No. field.';
                    ApplicationArea = All;
                    Editable = false;
                }
                field("EResponsible Department"; Rec."Responsible Department")
                {
                    ToolTip = 'Specifies the value of the Responsible Department field.';
                    ApplicationArea = All;
                }
                field("EMarking No."; Rec."Marking No.")
                {
                    ToolTip = 'Specifies the value of the Marking No. field.';
                    ApplicationArea = All;
                    Editable = false;
                }
                field("EOther Comments No."; Rec."Other Comments No.")
                {
                    ToolTip = 'Specifies the value of the Other Comments No. field.';
                    ApplicationArea = All;
                    Editable = false;
                }
                field("EPacking Types"; Rec."Packing Types")
                {
                    ToolTip = 'Specifies the value of the Packing Types field.';
                    ApplicationArea = All;
                    Editable = true;
                }
                field("EPacking Description"; Rec."Packing Description")
                {
                    ToolTip = 'Specifies the value of the Packing field.';
                    ApplicationArea = All;
                    Editable = false;
                }
                field("ESpecification ID"; Rec."Specification ID")
                {
                    ToolTip = 'Specifies the value of the Specification ID field.';
                    ApplicationArea = All;
                    Editable = false;
                }
                field("EIncoterm Destination"; Rec."Incoterm Destination")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Incoterm Destination field.';
                    // TableRelation = "Port_POC-Log_Shp".Code;
                    // trigger OnLookup(var Text: Text): Boolean
                    // var
                    //     Port: Record "Port_POC-Log_Shp";
                    // begin
                    //     // Port.Reset();
                    //     if Page.RunModal(Page::"Port List_POC-Log_Shp", Port) = Action::LookupOK then Rec."Incoterm Destination" := Port.Code
                    // end;
                }
                field("EHS Code"; Rec."HS Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the HS Code field.';
                    Editable = false; //TMY/Samia//051023
                }
                field("EFinal Destination"; Rec."Final Destination")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Final Destination field.';
                    //TMY-ashik-8-oct-2024- bug 368
                    // TableRelation = "Port_POC-Log_Shp".Code;
                    // trigger OnLookup(var Text: Text): Boolean
                    // var
                    //     Ports: Record "Port_POC-Log_Shp";
                    // begin
                    //     if Page.RunModal(Page::"Port List_POC-Log_Shp", Ports) = Action::LookupOK then begin
                    //         Rec."Final Destination" := Ports.Code;
                    //     end;
                    // end;
                }
                field("EPort of Loading"; Rec."Port of Loading")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Port of Loading field.';
                    Editable = true;
                    //TMY-ashik-8-oct-2024- bug 368
                    // TableRelation = "Port_POC-Log_Shp".Code;
                    // trigger OnLookup(var Text: Text): Boolean
                    // var
                    //     Ports: Record "Port_POC-Log_Shp";
                    // begin
                    //     if Page.RunModal(Page::"Port List_POC-Log_Shp", Ports) = Action::LookupOK then begin
                    //         Rec."Port of Loading" := Ports.Code;
                    //     end;
                    // end;
                }
                field("EPort of Discharge"; Rec."Port of Discharge")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Port of Discharge field.';
                    Editable = true;
                    //TMY-ashik-8-oct-2024- bug 368
                    // TableRelation = "Port_POC-Log_Shp".Code;
                    // trigger OnLookup(var Text: Text): Boolean
                    // var
                    //     Ports: Record "Port_POC-Log_Shp";
                    // begin
                    //     if Page.RunModal(Page::"Port List_POC-Log_Shp", Ports) = Action::LookupOK then begin
                    //         Rec."Port of Discharge" := Ports.Code;
                    //     end;
                    // end;
                }
                field(EAcknowledge; Rec.Acknowledge)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Acknowledge field.';
                }
                field(EDepartment; Rec.Department)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Department field.';
                    Visible = false;
                }
                field(EUpdated; Rec.Updated)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Updated field.';
                    Editable = false;
                }
                field("ELast Updated"; Rec."Last Updated")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Last Updated field.';
                    Editable = false;
                }
                field("EFirm Planned Order No."; Rec."Firm Planned Order No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Firm Planned Order No. field.';
                }
                field("EAssigned User ID"; Rec."Assigned User ID")
                {
                    ApplicationArea = All;
                    // TableRelation = User."User Name";
                    // trigger OnLookup(var Text: Text): Boolean
                    // var
                    //     User: Record User;
                    // begin
                    //     if Page.RunModal(Page::Users, User) = Action::LookupOK then begin
                    //         Rec."Assigned User ID" := User."User Name";
                    //     end;
                    // end;

                }
                field("ENo. of Trips"; Rec."No. of Trips")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("EBal. Vehicle to Truck In"; Rec."Bal. Vehicle to Truck In")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("EBal. Vehicle to Load"; Rec."Bal. Vehicle to Load")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("ECarrier Ref. Booking No."; Rec."Carrier Ref. Booking No.")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("EFreight Frwd Booking Ref. No."; Rec."Freight Frwd Booking Ref. No.")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("EOcean Freight"; Rec."Ocean Freight")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                // field("EVessel Name"; Rec."Vessel Name")
                // {
                //     ApplicationArea = All;
                //     Editable = true;
                // }
                field("EConnecting Vessel"; Rec."Connecting Vessel")
                {
                    ApplicationArea = All;
                    Editable = false;
                }


                field("EVessel Closing (Shipping)"; Rec."Vessel Closing (Shipping)")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("EDelivery Number"; rec."Delivery Number")
                {
                    ApplicationArea = all;
                    Editable = true;
                }
                field("EVessel ETA (Shipping)"; Rec."Vessel ETA (Shipping)")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("EVessel Closing (Port System)"; Rec."Vessel Closing (Port System)")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("EVessel ETA (Port System)"; Rec."Vessel ETA (Port System)")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field(ECarrier; Rec.Carrier)
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("EFreight Forwarder"; Rec."Freight Forwarder")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("EForwarding Agent"; Rec."Forwarding Agent")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field(ETransporter; Rec.Transporter)
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field(ESurveyor; Rec.Surveyor)
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("EEquipment Free Day"; Rec."Equipment Free Day")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("EProforma Invoice Status"; Rec."Proforma Invoice Status")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("EPI Date"; Rec."PI Date")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("EMPOB Status"; Rec."MPOB Status")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                // field("EK2 No."; Rec."K2 No.")
                // {
                //     ApplicationArea = All;
                //     Editable = false;
                // }
                field("Date receipt Email K2"; "Date receipt Email K2")
                {
                    ApplicationArea = all;
                }
                field("Date receipt Original K2"; "Date receipt Original K2")
                {
                    ApplicationArea = all;
                }

                field("K2 Status"; rec."K2 Status")
                {
                    ApplicationArea = all;
                }

                field("K2 No."; rec."K2 No.")
                {
                    ApplicationArea = all;
                    Editable = true;
                }
                // adarsh added feilds 

                field("Combine Refer No."; "Combine Refer No.")
                {
                    ApplicationArea = all;
                    Visible = true;
                }

                field("Order Type"; Rec."Order Type")
                {
                    ApplicationArea = All;
                    Editable = false;

                }
                field(Name; Rec.Name)
                {
                    ApplicationArea = All;
                    Visible = false;

                }
                // adarsh aadded feilds
                field("EStatus Forward to WB"; Rec."Status Forward to WB")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("EBal. Vehicle to Truck Out"; Rec."Bal. Vehicle to Truck Out")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("ECargo Readiness Status"; Rec."Cargo Readiness Status")
                {
                    ApplicationArea = All;
                    Editable = true;
                }
                field("EVessel Closing Rmks (ETD date)"; Rec."Vessel Closing Rmks (ETD date)")
                {
                    ApplicationArea = All;
                    Editable = true;
                }
                field("EVessel Name"; "Vessel Name")
                {
                    ApplicationArea = all;
                    Editable = true;
                }
                field("EShipment Period"; Rec."Shipment Period")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("EPPD Est Gross Weight"; "PPD Est Gross Weight")
                {
                    ApplicationArea = all;
                    Editable = false;
                }
                field("ECargo Readiness Date"; "Cargo Readiness Date")
                {
                    ApplicationArea = all;
                    Editable = false;
                }
                field("ECompany Bank Account Code "; "Company Bank Account Code ")

                {
                    ApplicationArea = all;
                    Editable = true;
                }
                field("ELC Details"; "LC Details")
                {
                    ApplicationArea = all;
                    Editable = true;
                }

            }

            group("General Local")
            {
                Caption = 'General';
                Visible = LocalVisible;
                ShowCaption = true;

                field("LCall-off ID"; Rec."Call-off ID")
                {
                    ToolTip = 'Specifies the value of the Call-off ID field.';
                    ApplicationArea = All;
                }
                field("LCall-off Date"; Rec."Call-off Date")
                {
                    ToolTip = 'Specifies the value of the Call-off Date field.';
                    ApplicationArea = All;
                }
                field("LSales PIC"; Rec."Sales PIC")
                {
                    ToolTip = 'Specifies the value of the Sales PIC field.';
                    ApplicationArea = All;
                    Editable = false;
                }



                field("LType"; Rec."Type")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Type field.';
                    // Editable = false; //TMY/Samia//260923
                    //TMY/Samia//270923
                    trigger OnValidate()
                    begin
                        InitializeVariables();
                    end;
                }
                field("LTare Weight"; "Tare Weight")
                {
                    ApplicationArea = all;
                }
                field("LShip to Party"; "Ship to Party")
                {
                    ApplicationArea = all;
                }
                field("LShip To"; Rec."Ship To")
                {
                    ToolTip = 'Specifies the value of the Ship To field.';
                    ApplicationArea = All;
                    Editable = false;
                }

                field("LAddress 2"; Rec."Address 2")
                {
                    ToolTip = 'Specifies the value of the Address 2 field.';
                    ApplicationArea = All;
                    Editable = false;
                }
                field(LCity; Rec.City)
                {
                    ToolTip = 'Specifies the value of the City field.';
                    ApplicationArea = All;
                    Editable = false;
                }
                // field(LState; Rec.State)
                // {
                //     ToolTip = 'Specifies the value of the State field.';
                //     ApplicationArea = All;
                //     Editable = false;
                // }
                field(LPostcode; Rec.Postcode)
                {
                    ToolTip = 'Specifies the value of the Postcode field.';
                    ApplicationArea = All;
                    Editable = false;
                }
                field("LBill To"; Rec."Bill To")
                {
                    ToolTip = 'Specifies the value of the Bill To field.';
                    ApplicationArea = All;
                    Editable = false;
                }
                field("LLot No."; Rec."Lot No.")
                {
                    ToolTip = 'Specifies the value of the Lot No. field.';
                    ApplicationArea = All;
                    Editable = false;
                }
                // field("EContract No."; Rec."Contract No.")
                // {
                //     ToolTip = 'Specifies the value of the Contract No. field.';
                //     ApplicationArea = All;
                // }
                field("LCustomer Name"; Rec."Customer Name")
                {
                    ToolTip = 'Specifies the value of the Customer Name field.';
                    ApplicationArea = All;
                    Editable = false;
                }
                field("LCustomer PO"; Rec."Customer PO")
                {
                    ToolTip = 'Specifies the value of the Customer PO field.';
                    ApplicationArea = All;
                    Editable = false;
                }
                field("LCustomer PO Date"; Rec."Customer PO Date")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("LItem No. "; Rec."Item No. ")
                {
                    ToolTip = 'Specifies the value of the Item No.  field.';
                    ApplicationArea = All;
                    Editable = false;
                }
                field(LDescription; Rec.Description)
                {
                    ToolTip = 'Specifies the value of the Description field.';
                    ApplicationArea = All;
                    Editable = false;
                }
                field("LDescription 2"; Rec."Description 2")
                {
                    ToolTip = 'Specifies the value of the Description 2 field.';
                    ApplicationArea = All;
                    Editable = false;
                }
                field(LQuantity; Rec.Quantity)
                {
                    ToolTip = 'Specifies the value of the Quantity field.';
                    ApplicationArea = All;
                    Editable = false;
                }
                field("LUnit of Measure Code"; "Unit of Measure Code")
                {
                    ApplicationArea = all;
                    Editable = false;

                }
                field("LWarehouse Location"; Rec."Warehouse Location")
                {
                    ToolTip = 'Specifies the value of the Warehouse Location field.';
                    ApplicationArea = All;
                    // Editable = false;

                }

                field("LShipping Method"; Rec."Shipping Method")
                {
                    ToolTip = 'Specifies the value of the Shipping Method field.';
                    ApplicationArea = All;
                    Editable = false;
                    Visible = false;

                    // Caption = 'Incoterm Term';

                }
                field("LEquipment Type"; Rec."Equipment Type")
                {
                    ToolTip = 'Specifies the value of the Equipment Type field.';
                    ApplicationArea = ALL;
                    //TMY/Samia//021023//Sales call off equipment type is changed to option
                    /*
                    trigger OnLookup(var Text: Text): Boolean
                    var
                        ET: Record "Equipment Type_POC-Log_Shp";
                    begin
                        //Samia
                        ET.Reset();
                        // if ET.FindFirst() then begin
                        if Page.RunModal(Page::"Equipment Type_POC-Log_Shp", ET) = Action::LookupOK then Rec."Equipment Type" := ET.Code // end;
                                                                                                                                         //
                    end;
                    */

                    //TMY/Samia//021023//To make the field blank if user chnages the Equipment Type
                    trigger OnValidate()
                    begin
                        Rec."Shipping Type" := Rec."Shipping Type"::" ";
                    end;
                }


                //New Field 
                //
                field("LShipping Type"; Rec."Shipping Type")
                {
                    ApplicationArea = All;
                    Visible = false;
                    // trigger OnValidate()
                    // begin
                    //     if ((Rec."Shipping Type" = Rec."Shipping Type"::"Chartered Lorry") or (Rec."Shipping Type" = Rec."Shipping Type"::"LCL Lorry") or (Rec."Shipping Type" = Rec."Shipping Type"::"LCL Shipment") or (Rec."Shipping Type" = Rec."Shipping Type"::"Air Shipment")) then begin
                    //         if Rec."Equipment Type" <> Rec."Equipment Type"::Lorry then
                    //             Error('If the Equipment Type is Lorry then only Charterred Lorry or LCL Lorry can be selected as the Shipping Type.');
                    //     end
                    //     else
                    //         if (Rec."Shipping Type" = Rec."Shipping Type"::"Road Tanker") then begin
                    //             if Rec."Equipment Type" <> Rec."Equipment Type"::Tanker then
                    //                 Error('If the Equipment Type is Tanker then only Road Tanker can be selected as the Shipping Type.');
                    //         end
                    //         else
                    //             if ((Rec."Shipping Type" = Rec."Shipping Type"::"Isotank by Road") or (Rec."Shipping Type" = Rec."Shipping Type"::Isotank)) then begin
                    //                 if Rec."Equipment Type" <> Rec."Equipment Type"::Isotank then
                    //                     Error('If the Equipment Type is Isotank then only Isotank by Road or Isotank can be selected as the Shipping Type.');
                    //             end
                    //             else
                    //                 if ((Rec."Shipping Type" = Rec."Shipping Type"::"20ft GP") or (Rec."Shipping Type" = Rec."Shipping Type"::"40ft GP")) then begin
                    //                     if Rec."Equipment Type" <> Rec."Equipment Type"::Container then
                    //                         Error('If the Equipment Type is Isotank then only 20ft GP or 40ft GP can be selected as the Shipping Type.');
                    //                 end
                    //                 else
                    //                     if (Rec."Shipping Type" = Rec."Shipping Type"::Flexibags) then begin
                    //                         if Rec."Equipment Type" <> Rec."Equipment Type"::Flexitank then
                    //                             Error('If the Equipment Type is Flexibags then only Flexibags can be selected as the Shipping Type.');
                    //                     end
                    //                     else
                    //                         Rec."Shipping Type" := Rec."Shipping Type"::" ";
                    // end;
                }

                field("LCust Requested Delivery Date"; Rec."Cust Requested Delivery Date")
                {
                    ToolTip = 'Specifies the value of the Customer Requested Delivery Date field.';
                    ApplicationArea = All;
                }
                field("LCust Requested Arrival Date"; Rec."Cust Requested Arrival Date")
                {
                    ToolTip = 'Specifies the value of the Customer Requested Arrival Date field.';
                    ApplicationArea = All;
                }
                field("LPayment Terms"; Rec."Payment Terms")
                {
                    ToolTip = 'Specifies the value of the Payment Terms field.';
                    ApplicationArea = All;
                    Editable = true;
                }
                field("LShipment Method Code"; rec."Shipment Method Code")
                {
                    ApplicationArea = all;
                    Editable = true;
                    Caption = 'Incoterm term';

                    // Caption = 'Incoterm Term';

                }
                field(LDestination; rec.Destination)
                {
                    ApplicationArea = all;
                }
                field("LPayment Status "; Rec."Payment Status ")
                {
                    ToolTip = 'Specifies the value of the Payment Status  field.';
                    ApplicationArea = All;
                }
                field(LRspo; rec.Rspo)
                {
                    ApplicationArea = all;
                    trigger OnValidate()
                    var
                        compInf: Record "Company Information";
                    begin
                        if rec.Rspo = true then
                            compInf.get();
                        if compInf.FindFirst() then
                            rec."RSPO Certification No." := compInf."RSPO Certificate Number";
                        rec."RSPO Expiry Date" := compInf."RSPO Certificate Expiry Date";
                    end;
                }
                field("LRSPO Certification No."; "RSPO Certification No.")
                {
                    ApplicationArea = all;
                }
                field("LRSPO Expiry Date"; "RSPO Expiry Date")
                {
                    ApplicationArea = all;
                }
                field("LRSPO MB"; "RSPO MB")
                {
                    ApplicationArea = all;
                }
                field("LRSPO SG"; "RSPO SG")
                {
                    ApplicationArea = all;
                }
                field(LRemarks; Rec.Remarks)
                {
                    ToolTip = 'Specifies the value of the Remarks field.';
                    ApplicationArea = All;
                    MultiLine = true;
                }


                //New Field 
                //Remarks for Logistic
                field("LRemarks for Logistic"; Rec."Remarks for Logistic")
                {
                    ApplicationArea = All;
                    MultiLine = true;
                }

                //New Field 
                //Remarks for Shipping
                field("LRemarks for Shipping"; Rec."Remarks for Shipping")
                {
                    ApplicationArea = All;
                    MultiLine = true;
                }

                //New Field 
                //Contract/Blanket Sales Order No.
                field("LContract/Blanket Order No."; Rec."Contract/Blanket Order No.")
                {
                    ApplicationArea = All;
                    Editable = true;
                }

                //New Field 
                //Contract/Blanket Order Line No. 
                field("LCont/Blanket Order Line No."; Rec."Cont/Blanket Order Line No.")
                {
                    ApplicationArea = All;
                    Editable = false;
                }

                field("LSales Order No."; Rec."Sales Order No.")
                {
                    ToolTip = 'Specifies the value of the Sales Order No. field.';
                    ApplicationArea = All;
                    Editable = false;
                }
                field("LSales Line No."; Rec."Sales Line No.")
                {
                    ToolTip = 'Specifies the value of the Sales Line No. field.';
                    ApplicationArea = All;
                    Editable = false;
                }
                field("LBooking No."; Rec."Booking No.")
                {
                    ToolTip = 'Specifies the value of the Booking No. field.';
                    ApplicationArea = All;
                    Editable = false;
                }
                field("LBooking Line No."; Rec."Booking Line No.")
                {
                    ToolTip = 'Specifies the value of the Booking Line No. field.';
                    ApplicationArea = All;
                    Editable = false;
                }
                field("LResponsible Department"; Rec."Responsible Department")
                {
                    ToolTip = 'Specifies the value of the Responsible Department field.';
                    ApplicationArea = All;
                }
                field("LMarking No."; Rec."Marking No.")
                {
                    ToolTip = 'Specifies the value of the Marking No. field.';
                    ApplicationArea = All;
                    Editable = false;
                }
                field("LOther Comments No."; Rec."Other Comments No.")
                {
                    ToolTip = 'Specifies the value of the Other Comments No. field.';
                    ApplicationArea = All;
                    Editable = false;
                }
                field("LPacking Types"; Rec."Packing Types")
                {
                    ToolTip = 'Specifies the value of the Packing Types field.';
                    ApplicationArea = All;
                    Editable = true;
                }
                field("LPacking Description"; Rec."Packing Description")
                {
                    ToolTip = 'Specifies the value of the Packing field.';
                    ApplicationArea = All;
                    Editable = false;
                }
                field("LSpecification ID"; Rec."Specification ID")
                {
                    ToolTip = 'Specifies the value of the Specification ID field.';
                    ApplicationArea = All;
                    Editable = false;
                }
                field("LIncoterm Destination"; Rec."Incoterm Destination")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Incoterm Destination field.';
                    // TableRelation = "Port_POC-Log_Shp".Code;
                    // trigger OnLookup(var Text: Text): Boolean
                    // var
                    //     Port: Record "Port_POC-Log_Shp";
                    // begin
                    //     // Port.Reset();
                    //     if Page.RunModal(Page::"Port List_POC-Log_Shp", Port) = Action::LookupOK then Rec."Incoterm Destination" := Port.Code
                    // end;
                }
                field("LHS Code"; Rec."HS Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the HS Code field.';
                    Editable = false; //TMY/Samia//051023
                }
                field("LFinal Destination"; Rec."Final Destination")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Final Destination field.';
                    //TMY-ashik-8-oct-2024- bug 368
                    // TableRelation = "Port_POC-Log_Shp".Code;
                    // trigger OnLookup(var Text: Text): Boolean
                    // var
                    //     Ports: Record "Port_POC-Log_Shp";
                    // begin
                    //     if Page.RunModal(Page::"Port List_POC-Log_Shp", Ports) = Action::LookupOK then begin
                    //         Rec."Final Destination" := Ports.Code;
                    //     end;
                    // end;
                }
                field("LPort of Loading"; Rec."Port of Loading")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Port of Loading field.';
                    Editable = true;
                    //TMY-ashik-8-oct-2024- bug 368
                    // TableRelation = "Port_POC-Log_Shp".Code;

                    // trigger OnLookup(var Text: Text): Boolean
                    // var
                    //     Ports: Record "Port_POC-Log_Shp";
                    // begin
                    //     if Page.RunModal(Page::"Port List_POC-Log_Shp", Ports) = Action::LookupOK then begin
                    //         Rec."Port of Loading" := Ports.Code;
                    //     end;
                    // end;
                }
                field("LPort of Discharge"; Rec."Port of Discharge")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Port of Discharge field.';
                    Editable = true;
                    //TMY-ashik-8-oct-2024- bug 368
                    // TableRelation = "Port_POC-Log_Shp".Code;
                    // trigger OnLookup(var Text: Text): Boolean
                    // var
                    //     Ports: Record "Port_POC-Log_Shp";
                    // begin
                    //     if Page.RunModal(Page::"Port List_POC-Log_Shp", Ports) = Action::LookupOK then begin
                    //         Rec."Port of Discharge" := Ports.Code;
                    //     end;
                    // end;
                }
                field(LAcknowledge; Rec.Acknowledge)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Acknowledge field.';
                }
                field(LDepartment; Rec.Department)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Department field.';
                    Visible = false;
                }
                field(LUpdated; Rec.Updated)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Updated field.';
                    Editable = false;
                }
                field("LLast Updated"; Rec."Last Updated")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Last Updated field.';
                    Editable = false;
                }
                field("LFirm Planned Order No."; Rec."Firm Planned Order No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Firm Planned Order No. field.';
                }
                field("LAssigned User ID"; Rec."Assigned User ID")
                {
                    ApplicationArea = All;
                    // TableRelation = User."User Name";
                    // trigger OnLookup(var Text: Text): Boolean
                    // var
                    //     User: Record User;
                    // begin
                    //     if Page.RunModal(Page::Users, User) = Action::LookupOK then begin
                    //         Rec."Assigned User ID" := User."User Name";
                    //     end;
                    // end;
                }
                field("LNo. of Trips"; Rec."No. of Trips")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("LBal. Vehicle to Truck In"; Rec."Bal. Vehicle to Truck In")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("LBal. Vehicle to Load"; Rec."Bal. Vehicle to Load")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("LBal. Vehicle to Truck Out"; Rec."Bal. Vehicle to Truck Out")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("LCargo Readiness Status"; Rec."Cargo Readiness Status")
                {
                    ApplicationArea = All;
                    Editable = true;
                }
                field("LVessel Closing Rmks (ETD date)"; Rec."Vessel Closing Rmks (ETD date)")
                {
                    ApplicationArea = All;
                    Editable = true;
                }
                field("LVessel Name"; "Vessel Name")
                {
                    ApplicationArea = all;
                    Editable = true;
                }
                field("LDelivery Number"; rec."Delivery Number")
                {
                    ApplicationArea = all;
                    Editable = true;
                }
                field("LShipment Period"; Rec."Shipment Period")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("LPPD Est Gross Weight"; "PPD Est Gross Weight")
                {
                    ApplicationArea = all;
                    Editable = false;
                }
                field("LCargo Readiness Date"; "Cargo Readiness Date")
                {
                    ApplicationArea = all;
                    Editable = false;
                }
                field("LCompany Bank Account Code "; "Company Bank Account Code ")

                {
                    ApplicationArea = all;
                    Editable = true;
                }
                field("LLC Details"; "LC Details")
                {
                    ApplicationArea = all;
                    Editable = true;
                }

            }


            group("Certification Checklist")
            {
                field("Bill of Loading (BL)"; Rec."Bill of Loading (BL)")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Invoice POC"; Rec."Invoice POC")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Packing List"; Rec."Packing List")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Certificate of Analysis (COA)"; Rec."Certificate of Analysis (COA)")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("MaterialSafetyDataSheet (MSDS)"; Rec."MaterialSafetyDataSheet (MSDS)")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Surveyor Report"; Rec."Surveyor Report")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Fumigation/Heat Treatment Cert"; Rec."Fumigation/Heat Treatment Cert")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Certificate of Origin"; Rec."Certificate of Origin")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Chamber of Commerce"; Rec."Chamber of Commerce")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field(AANZFTA; Rec.AANZFTA)
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("ACFTA (Form E)"; Rec."ACFTA (Form E)")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field(AHKFTA; Rec.AHKFTA)
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("AIFTA + Carotar"; Rec."AIFTA + Carotar")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field(AJCEP; Rec.AJCEP)
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field(AKFTA; Rec.AKFTA)
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("ATIGA (Form D)"; Rec."ATIGA (Form D)")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field(CPTPP; Rec.CPTPP)
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("MICECA + Carotar"; Rec."MICECA + Carotar")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field(MJEPA; Rec.MJEPA)
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field(MPCEPA; Rec.MPCEPA)
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field(MTFTA; Rec.MTFTA)
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field(RCEP; Rec.RCEP)
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field(MCFTA; Rec.MCFTA)
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Veterinary Certificate"; Rec."Veterinary Certificate")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Health Certificate"; Rec."Health Certificate")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Radioactive Certificate"; Rec."Radioactive Certificate")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Phytosanitary Certificate"; Rec."Phytosanitary Certificate")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Certificate of Insurance"; Rec."Certificate of Insurance")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Cargo X-Nafeza Invoice Excel"; Rec."Cargo X-Nafeza Invoice Excel")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("PackingDeclaration of Non-Wood"; Rec."PackingDeclaration of Non-Wood")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Plastic Declaration"; Rec."Plastic Declaration")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Product Specification"; Rec."Product Specification")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Halal Certificate"; Rec."Halal Certificate")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Shipping Certificate"; Rec."Shipping Certificate")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Beneficiary Certificate"; Rec."Beneficiary Certificate")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Kosher Certificate - Product"; Rec."Kosher Certificate - Product")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Kosher Certificate - Tank"; Rec."Kosher Certificate - Tank")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Kosher Quality"; "Kosher Quality")
                {
                    ApplicationArea = all;
                    Editable = true;
                }
            }

            group("Posted Sales Call-Off")
            {
                Visible = true;
                field(Posted; Rec.Posted)
                {
                    ApplicationArea = all;
                    Editable = false;
                }

            }
            part(SalesTripPlanner; "Sales Trip Planner_POC-Log_Shp")
            {
                Visible = false;
                ApplicationArea = Basic, Suite;
                SubPageLink = "Call-Off No." = FIELD("Call-off ID");
                UpdatePropagation = Both;
            }
        }
    }
    actions


    {
        area(Processing)
        {
            action("Post")
            {
                ApplicationArea = All;
                Caption = 'Post';
                Promoted = true;
                PromotedCategory = Process;
                Image = Post;
                Visible = false;

                trigger OnAction()
                begin
                    if Confirm('Do you want to Post this Sales Call-off?', true) then
                        Rec.Posted := true;
                end;
            }
            action("Undo Post")
            {
                ApplicationArea = All;
                Caption = 'Undo Post';
                Promoted = true;
                PromotedCategory = Process;
                Image = Post;
                Visible = false;

                trigger OnAction()
                begin
                    if Confirm('Do you want to Undo Post this Sales Call-off?', true) then begin
                        // Rec.Posted := false;
                        // Rec."Booking No." := '';

                        if Rec."Booking No." <> '' then begin
                            if Confirm('Booking exist for this Sales Call-Off, Do you want to remove the Booking?', true) then begin
                                Rec.Posted := false;
                                Rec."Booking No." := '';
                            end;
                        end
                        else
                            Rec.Posted := false;
                    end;
                end;
            }
        }
        area(Navigation)
        {
            action("Markings")
            {
                ApplicationArea = All;
                Caption = 'Markings';
                Promoted = true;
                PromotedCategory = Process;
                Image = Document;

                trigger OnAction()
                var
                    MarkingHeader: Record "POC Marking Line";
                begin
                    MarkingHeader.Reset();
                    MarkingHeader.SetRange("Document Type", MarkingHeader."Document Type"::Order);
                    MarkingHeader.SetRange("No.", rec."Sales Order No.");
                    MarkingHeader.SetRange("Marking No.", Rec."Marking No.");
                    if MarkingHeader.FindFirst() then begin
                        if Page.RunModal(Page::"POC Marking Line Sheet", MarkingHeader) = Action::LookupOK then Rec."Marking No." := MarkingHeader."Marking No."
                    end
                    else
                        Message('Marking No. does not exist.');
                end;
            }
            action("Other Comments")
            {
                ApplicationArea = All;
                Caption = 'Other Comments';
                Promoted = true;
                PromotedCategory = Process;
                Image = ViewComments;

                trigger OnAction()
                var
                    OtherComments: Record "Other Comment Header_POC-Sales";
                    SalesCommentLine: Record "Sales Comment Line";
                begin
                    OtherComments.Reset();
                    OtherComments.SetRange("Other Comment No", Rec."Other Comments No.");
                    if OtherComments.FindFirst() then begin
                        if Page.RunModal(Page::"Other Comments_POC-Sales", OtherComments) = Action::LookupOK then Rec."Other Comments No." := OtherComments."Other Comment No"
                    end
                    else
                        Message('Other Comments does not exist for this Call-off.');

                    //TMY/Samia//041023
                    // SalesCommentLine.Reset();
                    // SalesCommentLine.SetRange("No.", Rec."Sales Order No.");
                    // SalesCommentLine.SetRange("Document Line No.", Rec."Sales Line No.");
                    // Page.RunModal(Page::"Sales Comment Sheet", SalesCommentLine);
                end;
            }
            action("Reservation")
            {
                Caption = 'Reservation';
                ApplicationArea = all;
                Promoted = true;
                PromotedCategory = Process;
                Visible = false; //TMY/Samia//201023//As per Kenny's request since its not working

                trigger OnAction()
                var
                    Reservation: Page Reservation;
                    ReservationEntry: Record "Reservation Entry";
                begin
                    page.Run(498);
                    // Rec.TestField("Item No. ");
                    // // TestField(Reserve);
                    // Clear(Reservation);
                    // Reservation.SetReservSource(Rec);
                    // Reservation.RunModal();

                    // ReservationEntry.Reset();
                    // ReservationEntry.SetRange("Item No.", Rec."Item No. ");
                    // ReservationEntry.SetRange("Source Type", 37);
                    // ReservationEntry.SetRange("Source ID", Rec."Sales Order No.");
                    // ReservationEntry.SetRange(Quantity, -Rec.Quantity);
                    // if ReservationEntry.FindFirst() then begin
                    // end;

                end;
            }

            action("PlannedProdOrd")
            {
                Caption = 'Planned Production Order';
                ApplicationArea = all;
                Promoted = true;
                PromotedCategory = Process;
                Image = PlannedOrder;
                Visible = false;

                trigger OnAction()
                var
                    ProdOrd: Record "Production Order";
                    ProdOrdLine: Record "Prod. Order Line";
                    Items: Record Item;
                    MfgSetup: Record "Manufacturing Setup";
                    NoSeries: Record "No. Series";
                    NoSeriesMgt: Codeunit NoSeriesManagement;
                    FirmPlannedOrd: Page "Firm Planned Prod. Order";
                    Family: Record Family;
                    IsInsert: Boolean;
                    ProdOrd2: Record "Production Order";
                begin
                    Rec.CalcFields("Prod. Order Quantity");
                    if Rec."Prod. Order Quantity" >= Rec.Quantity then
                        Error('You can''t create Prod Order more than Sales Call off Quantity');
                    Rec.TestField("Firm Planned Order No.", '');
                    Select.Run();
                    Select.GetValues(SourceType, FamNo, DueDate);
                    if FamNo <> '' then begin
                        Family.Reset();
                        Family.SetRange("Structure Code", FamNo);
                        if Family.FindFirst() then;
                    end;
                    if Rec."Firm Planned Order No." = '' then begin
                        MfgSetup.Get();
                        ProdOrd.Init();
                        if NoSeries.Get(MfgSetup."Firm Planned Order Nos.") then begin
                            ProdOrd."No." := NoSeriesMgt.GetNextNo(MfgSetup."Firm Planned Order Nos.", WORKDATE, true);
                        end;
                        ProdOrd.Status := ProdOrd.Status::"Firm Planned";
                        ProdOrd."Source Type" := SourceType;
                        ProdOrd."Calloff ID" := Rec."Call-off ID";
                        ProdOrd.Validate("Source No.", Family."No.");
                        ProdOrd."Due Date" := WorkDate();
                        ProdOrd.Description := Rec.Description;
                        ProdOrd."Description 2" := Rec."Description 2";
                        ProdOrd."Search Description" := ProdOrd.Description;
                        ProdOrd.Quantity := Rec.Quantity - Rec."Prod. Order Quantity";
                        ProdOrd."Packing Description" := Rec."Packing Description"; //TMY/Samia//140324
                        Rec."Firm Planned Order No." := ProdOrd."No.";
                        if ProdOrd.Insert(true) then
                            IsInsert := true;
                        Rec.Modify();
                        ProdOrd.SetRange("No.", rec."Firm Planned Order No.");
                        if ProdOrd.FindFirst() then begin
                            FirmPlannedOrd.SetRecord(ProdOrd);
                            FirmPlannedOrd.Run;
                        end;

                    end
                    else begin
                        ProdOrd.SetRange("No.", rec."Firm Planned Order No.");
                        if ProdOrd.FindFirst() then begin
                            FirmPlannedOrd.SetRecord(ProdOrd);
                            FirmPlannedOrd.Run;
                        end;
                    end;

                    if IsInsert then begin
                        Commit();
                        ProdOrd2.SetRange("No.", ProdOrd."No.");
                        REPORT.RunModal(REPORT::"Refresh Production Order", true, true, ProdOrd2);
                    end
                end;
            }

            action("Create Booking")
            {
                Caption = 'Create Booking';
                ApplicationArea = all;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;

                trigger OnAction()
                var
                    CallOff: Record "SalesCall-offHdr_POC-Log_Shp";
                    BookingHeader: Record "Booking Header_POC-Log_Shp";
                    SRP: Record "Sales & Receivables Setup";
                    NoSeriesMgt: Codeunit NoSeriesManagement;
                    NoSeries: Record "No. Series";
                    BookNo: Code[20];
                    CustomerName: Text[100];
                    ShippingMethod: Code[20];
                    // EquipmentType: Code[20]; 
                    EquipmentType: Option " ","Lorry","Tanker","Isotank","Container","Flexibags";
                    IncotermDestination: Text[50];
                    PortofLoading: Text[50];
                    PortofDischarge: Text[50];
                    FinalDestination: Text[50];
                    Packing: Record Packings;
                    PortPoc: Record "Port_POC-Log_Shp";
                    NewPort: Record "Port_POC-Log_Shp";

                begin
                    // Message('Hi');
                    ClearAll();
                    CurrPage.SetSelectionFilter(CallOff);
                    CallOff.SetCurrentKey(CallOff."Customer Name");
                    // CallOff.SetRange(Posted, true);
                    if CallOff.FindFirst() then
                        repeat
                            if CustomerName <> '' then begin
                                // if (CustomerName <> CallOff."Customer Name") or (ShippingMethod <> CallOff."Shipping Method") or (IncotermDestination <> CallOff."Incoterm Destination") or (PortofLoading <> CallOff."Port of Loading") or (PortofDischarge <> CallOff."Port of Discharge") or (FinalDestination <> CallOff."Final Destination") or (EquipmentType <> CallOff."Equipment Type") then
                                //TMY/Samia//021023//Sales call off equipment type is changed to option
                                if (CustomerName <> CallOff."Customer Name") or (ShippingMethod <> CallOff."Shipment Method Code") or (IncotermDestination <> CallOff."Incoterm Destination") or (PortofLoading <> CallOff."Port of Loading") or (PortofDischarge <> CallOff."Port of Discharge") or (FinalDestination <> CallOff."Final Destination") or (EquipmentType <> CallOff."Equipment Type") then
                                    Error('The selected call-off does not match each other.');
                            end
                            else begin
                                CustomerName := CallOff."Customer Name";
                                // ShippingMethod := CallOff."Shipping Method";
                                ShippingMethod := CallOff."Shipment Method Code";
                                EquipmentType := CallOff."Equipment Type";
                                //TMY/Samia//021023//Sales call off equipment type is changed to option
                                // EquipmentType := Format(CallOff."Equipment Type");
                                IncotermDestination := CallOff."Incoterm Destination";
                                PortofLoading := CallOff."Port of Loading";
                                PortofDischarge := CallOff."Port of Discharge";
                                FinalDestination := CallOff."Final Destination";
                                // "K2 No." := CallOff."K2 No.";
                            end;
                            if CallOff."Booking No." <> '' then begin
                                Error('Create Booking failed.\One of the selected Call-Off already in the booking');
                                exit;
                            end;
                        until CallOff.Next() = 0;
                    if CallOff.FindFirst() then begin
                        if CallOff."Booking No." = '' then begin
                            SRP.Get();
                            BookingHeader.Init();
                            if NoSeries.Get(SRP."Booking_POC-Shp_Log Nos.") then begin
                                BookingHeader."Booking No." := NoSeriesMgt.GetNextNo(SRP."Booking_POC-Shp_Log Nos.", WORKDATE, true);
                            end;
                            BookNo := BookingHeader."Booking No.";
                            BookingHeader.Insert();
                            BookingHeader."Call-Off ID" := Rec."Call-off ID";
                            BookingHeader."Freight Costing (per Eqpmnt)" := CallOff."Freight Costing";
                            BookingHeader."Ocean Freight" := CallOff."Freight (Budget)";
                            BookingHeader."Port of Loading" := CallOff."Port of Loading";
                            if BookingHeader."Port of Loading" <> '' then begin
                                NewPort.Reset();
                                NewPort.SetRange(Code, BookingHeader."Port of Loading");
                                if NewPort.FindFirst() then
                                    BookingHeader."Weighbrifdge Charges" := NewPort."Weighbrifdge Charges";
                                BookingHeader."VGM Charges" := NewPort."VGM Charges";
                                BookingHeader."Currency Code" := NewPort."Currency Code";
                            end;
                            BookingHeader."Port of Discharge" := CallOff."Port of Discharge";
                            BookingHeader."Final Destination" := CallOff."Final Destination";
                            BookingHeader."Sales Order No." := CallOff."Sales Order No.";
                            BookingHeader."Sales Line No." := CallOff."Sales Line No.";
                            BookingHeader."Blanket Sales Order No." := CallOff."Contract/Blanket Order No.";

                            // BookingHeader."Cargo Readiness Status" := CallOff."Cargo Readiness Status"; User request this Field to be manual 07-08-24  //TMY/Samia
                            BookingHeader."Port of Loading" := CallOff."Port of Loading";
                            BookingHeader."Port of Discharge" := CallOff."Port of Discharge";
                            BookingHeader."Port of Discharge 2" := CallOff."Port of Discharge 2";
                            BookingHeader."Final Destination" := CallOff."Final Destination";
                            BookingHeader."Cargo Readiness Date" := CallOff."Cargo Readiness (LTO)";
                            BookingHeader."Incoterm Destination" := CallOff."Incoterm Destination";
                            // BookingHeader.Insurance := CallOff."Insurance (Budget)";
                            BookingHeader."Packing Types" := CallOff."Packing Types";

                            if BookingHeader."Packing Types" = CallOff."Packing Types" then begin
                                Packing.Reset();
                                Packing.SetRange(Code, CallOff."Packing Types");
                                if Packing.FindFirst() then
                                    BookingHeader.Insurance := (110 / 100 * Packing."Insurance %" / 100);
                            end;

                            BookingHeader.Equipment := CallOff.Equipment;
                            BookingHeader."Equipment Type" := CallOff."Equipment Type";
                            BookingHeader."Number of Equipment" := CallOff."Number of Equipment";
                            BookingHeader."K2 No." := CallOff."K2 No.";
                            BookingHeader."k2 Status" := CallOff."K2 Status";
                            BookingHeader."Carrier Booking No." := BookNo;
                            BookingHeader."Ship to Party" := CallOff."Ship to Party";
                            BookingHeader."Ship to City" := CallOff.City;
                            BookingHeader."Ship to (Address 2)" := CallOff."Address 2";
                            BookingHeader."Ship to country" := CallOff."Country Name";
                            BookingHeader."Ship to post" := CallOff.Postcode;
                            BookingHeader."Ship To" := CallOff."Ship To";
                            BookingHeader.Equipment := calloff.Equipment;
                            BookingHeader."Equipment Type" := calloff."Equipment Type";
                            // BookingHeader."Number of Equipment" := calloff."Number of Equipment";
                            BookingHeader."Assigned Department" := calloff."Assigned Department";
                            BookingHeader."Sales PIC" := calloff."Sales PIC";
                            BookingHeader."Call-off Date" := calloff."Call-off Date";
                            BookingHeader."Customer Name" := calloff."Customer Name";
                            BookingHeader."Customer PO" := calloff."Customer PO";
                            BookingHeader."Customer No." := CallOff."Customer No.";
                            BookingHeader.Description := calloff.Description;
                            BookingHeader."Description 2" := calloff."Description 2";
                            BookingHeader.Quantity := calloff.Quantity;
                            // TMY ADARSH // 27-09-24
                            // BookingHeader."Shipping Method" := calloff."Shipping Method";  Duplicate field
                            BookingHeader."Shipping Method" := calloff."Shipment Method Code";
                            // TMY ADARSH // 27-09-24


                            // BookingHeader."Shipping Type" := calloff."Shipping Type";
                            BookingHeader."Cust Requested Delivery Date" := calloff."Cust Requested Delivery Date";
                            BookingHeader."Cust Requested Arrival Date" := calloff."Cust Requested Arrival Date";
                            BookingHeader."Veterinary Certificate" := calloff."Veterinary Certificate";
                            BookingHeader."Health Certificate" := calloff."Health Certificate";
                            BookingHeader."Radioactive Certificate" := calloff."Radioactive Certificate";
                            BookingHeader."Phytosanitary Certificate" := calloff."Phytosanitary Certificate";
                            BookingHeader."Payment Terms" := calloff."Payment Terms";
                            BookingHeader."Payment Status " := (calloff."Payment Status ");
                            BookingHeader."Remarks for Shipping" := CallOff."Remarks for Shipping";
                            BookingHeader."Remarks for Logistics" := CallOff."Remarks for Logistic";

                            //TMY /AYAN /141124 / Requested by arif
                            BookingHeader.Validate("Port of Discharge", CallOff."Port of Discharge");
                            BookingHeader.Validate("Port of Loading", CallOff."Port of Loading");
                            BookingHeader.Validate("Final Destination", CallOff."Final Destination");
                            BookingHeader.Validate("Final Destination Description", CallOff."Final Destination Description");

                            // adarsh 4/6/24

                            //TMY / AYAN / GMP flow
                            BookingHeader."GMP+" := CallOff."GMP+";
                            BookingHeader.Modify();
                            Message('Booking Created %1', "BookNo");

                            //TMY /AYAN /141124 / Requested by arif
                            PortPoc.Reset();
                            PortPoc.SetRange(Code, CallOff."Port of Loading");
                            if PortPoc.FindFirst() then begin
                                BookingHeader."Port of Loading Description" := PortPoc.Description;
                                BookingHeader.Modify()

                            end;
                            PortPoc.Reset();
                            PortPoc.SetRange(Code, CallOff."Port of Discharge");
                            if PortPoc.FindFirst() then begin
                                BookingHeader."Port of Discharge Description" := PortPoc.Description;
                                BookingHeader.Modify()

                            end;
                        end
                        else
                            Message('Booking already existed');
                        repeat
                            CallOff."Booking No." := BookNo;
                            CallOff.Modify();
                        until CallOff.next() = 0;
                    end;
                end;
            }
            action("Sales Order New")
            {
                Caption = 'Sales Order Call-Off';
                ApplicationArea = all;
                Promoted = true;
                PromotedCategory = Report;
                PromotedIsBig = true;

                trigger OnAction()
                var
                    salesorder: Record "SalesCall-offHdr_POC-Log_Shp";
                begin
                    salesorder.Reset();
                    salesorder.SetRange("Sales Order No.", "Sales Order No.");
                    if salesorder.FindFirst() then begin
                        Report.RunModal(50032, true, false, salesorder);
                    end;
                end;
            }

            //TMY/Samia//021023
            action("Booking")
            {
                Caption = 'Booking Document';
                ApplicationArea = all;
                Promoted = true;
                PromotedCategory = Process;

                trigger OnAction()
                var
                    BookingHeader: Record "Booking Header_POC-Log_Shp";
                    callofheader: Record "SalesCall-offHdr_POC-Log_Shp";


                begin
                    BookingHeader.Reset();
                    BookingHeader.SetRange("Booking No.", rec."Booking No.");
                    if BookingHeader.FindFirst() then
                        Page.RunModal(50253, BookingHeader)
                    else
                        Error('There is no booking document for this call-off.'); //TMY-ashik-8-oct-2024 bug 368
                end;
            }
            //

            //TMY/Samia//240823
            action("Changed Log Entries")
            {

                Caption = 'Changed Log Entries';
                ApplicationArea = all;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                Image = List;

                trigger OnAction()
                var
                    CLE: Record "Change Log Entry";
                begin
                    CLE.Reset();
                    CLE.SetRange("Table No.", 50250);
                    CLE.SetRange("Primary Key Field 1 Value", Rec."Call-off ID");
                    if CLE.FindFirst() then
                        Page.RunModal(595, CLE)
                    else
                        Message('No changes has been made for Sales Call-off %1', Rec."Call-off ID");
                end;
            }

            // action("Comments")
            // {

            //     Caption = 'Comments';
            //     ApplicationArea = all;
            //     Promoted = true;
            //     PromotedCategory = Process;
            //     PromotedIsBig = true;
            //     Image = List;

            //     trigger OnAction()
            //     var
            //     begin
            //         Page.Run(50007);
            //     end;
            // }


            //TMY/Samia//111023//Navigation
            action("Show Inspection Document")
            {
                ApplicationArea = All;
                Caption = 'Show Inspection Document';
                Image = Document;

                trigger OnAction()
                var
                    InspectionHdr: Record "Inspection Datasheet Header";
                    InspectionDataSheet: Page "Inspection Data Sheet";
                begin
                    InspectionHdr.Reset();
                    InspectionHdr.SetRange("Spec ID", Rec."Specification ID");
                    InspectionHdr.SetRange("Purch Call-Off Id", Rec."Call-off ID");
                    if InspectionHdr.FindFirst() then begin
                        InspectionDataSheet.SetRecord(InspectionHdr);
                        InspectionDataSheet.Run;
                    end;
                end;
            }

            action("Show Booking Document")
            {
                ApplicationArea = All;
                Caption = 'Show Booking Document';
                Image = Document;

                trigger OnAction()
                var
                    Booking: Record "Booking Header_POC-Log_Shp";
                    BookingCard: Page "Booking Card_POC-Log_Shp";
                begin
                    if Booking.Get(Rec."Booking No.") then begin
                        BookingCard.SetRecord(Booking);
                        BookingCard.Run;
                    end;
                end;
            }


            action("Selected Prod Orders")
            {
                Caption = 'Selected Prod Orders';
                Image = List;
                ApplicationArea = All;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;

                trigger OnAction()
                var
                    SPC: Record "Selected Prod Calloffs";
                begin
                    if gMfSetup."Single Call-off/Prod" then begin
                        SPC.Reset();
                        SPC.SetRange("Call-off ID", Rec."Call-off ID");
                        if SPC.FindSet() then
                            Page.RunModal(50087, SPC); // Custom table page
                    end;
                end;
            }

        }
    }

    trigger OnAfterGetCurrRecord()
    var
        RecItem: Record Item;
        SalesHeader: Record "Sales Header";
    begin
        if rec.Type = rec.Type::Export then
            rec."Assigned Department" := 'Shipping';

        if rec.Type = rec.type::Local then
            rec."Assigned Department" := 'Logistics';


        // TMY / ADARSH // 12-04-24
        RecItem.Reset();
        RecItem.SetRange("No.", rec."Item No. ");
        if RecItem.FindFirst() then begin
            rec."PACKED ITEM" := RecItem."PACKED ITEM";
        end;

        //     SalesHeader.Reset();
        //     SalesHeader.SetRange("No.", rec."Sales Order No.");
        //     if SalesHeader.FindFirst() then begin
        //         rec."Shipment Method Code" := SalesHeader."Shipment Method Code";
        //         rec."Sell-to Customer No." := SalesHeader."Sell-to Customer No.";
        //         rec."Bill-to Address" := SalesHeader."Bill-to Address";
        //         rec."Bill-to Address 2" := SalesHeader."Bill-to Address 2";
        //         rec."Bill-to Post Code" := SalesHeader."Bill-to Post Code";
        //         rec."Sell-to Country/Region Code" := SalesHeader."Sell-to Country/Region Code";
        //     end;
    end;

    // TMY / ADARSH // 12-04-24



    var
        SourceType: Enum "Prod. Order Source Type";
        Select: Report "Create Plan Prod. Journal";
        FamNo: Code[20];
        DueDate: Date;
        RPO: Page "Released Production Order";
        TypeVisible: Boolean; //TMY/Samia//260923

        gMfSetup: Record "Manufacturing Setup";

        [InDataSet]
        AllVisible, ExportVisible, LocalVisible : Boolean;

    //TMY/Samia//260923

    trigger OnOpenPage()
    begin
        InitializeVariables();
        gMfSetup.Get();
    end;

    trigger OnModifyRecord(): Boolean
    begin
        InitializeVariables();
    end;

    local procedure InitializeVariables()
    begin
        case Rec.Type of
            Rec.Type::" ":
                SetFieldsVisible(true, false, false);
            Rec.Type::Export:
                SetFieldsVisible(false, true, false);
            Rec.Type::Local:
                SetFieldsVisible(false, false, true);
        end;
    end;

    local procedure SetFieldsVisible(NewAllVisible: Boolean; NewExportVisible: Boolean; NewLocalVisible: Boolean)
    begin
        AllVisible := NewAllVisible;
        ExportVisible := NewExportVisible;
        LocalVisible := NewLocalVisible;
    end;


}

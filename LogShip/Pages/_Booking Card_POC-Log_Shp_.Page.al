page 50253 "Booking Card_POC-Log_Shp"
{
    // ApplicationArea = All;
    Caption = 'Booking Card';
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
                Caption = 'General (Call off information)';
                // TMY / ADARSH / 17-4-24
                field("Sales PIC"; rec."Sales PIC")
                {
                    ApplicationArea = all;
                    Editable = false;
                }
                field("Customer Name"; rec."Customer Name")
                {
                    ApplicationArea = all;
                    Editable = false;
                }
                field("Customer PO"; rec."Customer PO")
                {
                    ApplicationArea = all;
                    Editable = false;
                    Visible = true;

                }
                field(Description; rec.Description)
                {
                    ApplicationArea = all;
                    Editable = false;

                }
                field("Description 2"; rec."Description 2")
                {
                    ApplicationArea = all;
                    Editable = false;

                }
                field(Quantity; rec.Quantity)
                {
                    ApplicationArea = all;
                    Editable = false;

                }
                field("Shipping Method"; rec."Shipping Method")
                {
                    ApplicationArea = all;
                    Editable = false;
                    Caption = 'Incoterm Term';
                }
                field("Incoterm Destination"; Rec."Incoterm Destination")
                {
                    ToolTip = 'Specifies the value of the Incoterm Destination field.';
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Equipment Type"; rec."Equipment Type")
                {
                    ApplicationArea = all;
                    Editable = false;
                }
                field("Number of Equipment"; rec."Number of Equipment")
                {
                    ApplicationArea = all;
                    Enabled = false;
                }
                field("Total Quantity"; Rec."Total Quantity")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Total Quantity field.';
                    Editable = false;
                }
                field("Cust Requested Delivery Date"; "Cust Requested Delivery Date")
                {
                    ApplicationArea = all;
                    Editable = false;
                }
                field("Cust Requested Arrival Date"; "Cust Requested Arrival Date")
                {
                    ApplicationArea = all;
                    Editable = false;
                }
                field("Veterinary Certificate"; "Veterinary Certificate")
                {
                    ApplicationArea = all;
                    Editable = false;
                }
                field("Health Certificate"; "Health Certificate")
                {
                    ApplicationArea = all;
                    Editable = false;
                }
                field("Radioactive Certificate"; "Radioactive Certificate")
                {
                    ApplicationArea = all;
                    Editable = false;
                }
                field("Phytosanitary Certificate"; "Phytosanitary Certificate")
                {
                    ApplicationArea = all;
                    Editable = false;
                }
                field("Call-Off ID"; rec."Call-Off ID")
                {
                    ApplicationArea = all;
                    Visible = false;
                }
                field("Call-off Date"; rec."Call-off Date")
                {
                    ApplicationArea = all;
                    Visible = false;
                }
                field("Assigned Department"; "Assigned Department")
                {
                    ApplicationArea = all;
                    Visible = true;
                    Editable = false;
                }


                field("Vessel Agent"; Rec."Vessel Agent")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Vessel Agent field.';
                    TableRelation = Vendor."No.";
                    trigger OnValidate()
                    var
                        PortPoc: Record Vendor;
                    begin
                        PortPoc.Reset();
                        PortPoc.SetRange("No.", "Vessel Agent");
                        if PortPoc.FindFirst() then begin
                            rec."Vessel Agent Description" := PortPoc.Name;
                        end;
                    end;
                }
                field("Vessel Agent Description"; "Vessel Agent Description")
                {
                    ApplicationArea = all;
                    Editable = false;
                }
                field("Shipping Agent"; Rec."Shipping Agent")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Shipping Agent field.';
                    TableRelation = Vendor."No.";
                    trigger OnValidate()
                    var
                        PortPoc: Record Vendor;
                    begin
                        PortPoc.Reset();
                        PortPoc.SetRange("No.", "Shipping Agent");
                        if PortPoc.FindFirst() then begin
                            rec."Shipping Agent Description" := PortPoc.Name;
                        end;
                    end;
                }
                field("Shipping Agent Description"; "Shipping Agent Description")
                {
                    ApplicationArea = all;
                    Editable = false;
                }
                field(Equipment; Equipment)
                {
                    ApplicationArea = all;
                    Editable = false;
                }
                // tmy // ADARSH / 5-4-25
                field("Packing Types"; "Packing Types")
                {
                    ApplicationArea = all;
                }
                // tmy // ADARSH / 5-4-25
            }

            part(BookingLine; "Booking Line-POC-Log_Shp")
            {
                ApplicationArea = Basic, Suite;
                SubPageLink = "Booking No." = FIELD("Booking No.");
                UpdatePropagation = Both;
                Caption = 'Booking Line-POC-Log_Shp';
            }

            // TMY / ADARSH / 17-04-24
            group("Shipping Booking (Shipment Information)")
            {
                Visible = true;
                field("Booking No."; Rec."Booking No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Booking No. field.';
                    trigger OnAssistEdit()
                    begin
                        AssistEdit(xRec)
                    end;
                }
                field("Dangerous Goods"; "Dangerous Goods")
                {
                    ApplicationArea = all;
                }
                field("Booking Date"; "Booking Date")
                {
                    ApplicationArea = all;
                }
                field("Payment Terms"; "Payment Terms")
                {
                    ApplicationArea = all;
                    Editable = Iseditable;
                }
                field("Payment Status "; "Payment Status ")
                {
                    ApplicationArea = all;
                }
                field("Payment Received Date"; "Payment Received Date")
                {
                    ApplicationArea = all;
                }
                field(EXP; EXP)
                {
                    ApplicationArea = all;
                    Caption = 'LC EXP';
                }
                field(LSD; LSD)
                {
                    ApplicationArea = all;
                    Caption = 'LC LSD';
                }
                field("Cargo Readiness Date"; "Cargo Readiness Date")
                {
                    ApplicationArea = all;
                }
                field("Ocean Freight"; Rec."Ocean Freight")
                {
                    ToolTip = 'Specifies the value of the Ocean Freight field.';
                    ApplicationArea = All;
                    // Caption = 'Freight Budget (per EQ)';
                    caption = 'Actual Freight (per EQ)';
                }
                field("Included Local Charges"; "Include Local Charges")
                {
                    ApplicationArea = all;

                }
                // field("Other Charges Editable"; "Other Charges Editable")
                // {
                //     ApplicationArea = all;
                //     trigger OnValidate()
                //     var
                //         OtherOptions: Page "Other Charges List Page";
                //         other: Record "Other Charges";
                //         OtherChargepage: Page "Other Charges List Page";
                //         OtherChrgetable: Record "Other Charges";
                //     begin
                //         if Rec."Other Charges Editable" then begin
                //             other.Reset();
                //             other.SetRange("Booking No.", rec."Booking No.");
                //             if other.FindSet() then begin
                //                 OtherOptions.SetTableView(other);
                //                 OtherOptions.Editable := false;
                //                 other.Modify();
                //                 OtherOptions.Update();
                //             end
                //             else
                //                 OtherChargepage.SetRecord(OtherChrgetable);
                //             OtherChargepage.Editable := false;
                //             // CustomerCard.Run();
                //         end;

                //     end;
                //     // end;
                // }
                field("Freight Costing (per Eqpmnt)"; Rec."Freight Costing (per Eqpmnt)")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Freight Costing (per Eqpmnt) field.';
                    Caption = 'Freight Costing (per EQ)';

                }
                field("Carrier Booking No."; "Carrier Booking No.")
                {
                    ApplicationArea = all;
                }
                field("Agent Booking No."; "Agent Booking No.")
                {
                    ApplicationArea = all;
                }
                field("Feeder Vessel"; Rec."Feeder Vessel")
                {
                    ToolTip = 'Specifies the value of the Feeder Vessel field.';
                    ApplicationArea = All;
                    trigger OnValidate()
                    var
                        Calloff: Record "SalesCall-offHdr_POC-Log_Shp";
                    begin
                        if rec."Feeder Vessel" <> '' then
                            rec."Vessel Name" := rec."Feeder Vessel";

                        // Calloff.Reset();
                        // Calloff.SetRange("Carrier Ref. Booking No.", rec."Booking No.");
                        // if Calloff.FindFirst() then begin
                        //     repeat
                        //         Calloff."Feeder Vessel new" := Rec."Feeder Vessel";
                        //     until Calloff.Next() = 0;
                        // end;
                    end;
                }
                field("Mother Vessel"; Rec."Mother Vessel")
                {
                    ToolTip = 'Specifies the value of the Mother Vessel field.';
                    ApplicationArea = All;
                }
                field("Vessel History"; "Vessel History")
                {
                    ApplicationArea = all;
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

                    // trigger OnLookup(var
                    //                      Text: Text): Boolean
                    // var
                    //     Port: Record "Port_POC-Log_Shp";
                    // begin
                    //     Port.Reset();
                    //     if Page.RunModal(Page::"Port List_POC-Log_Shp", Port) = Action::LookupOK then Rec."Port of Loading" := Port.Code
                    // end;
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
                field("Port of Discharge Description"; "Port of Discharge Description")
                {
                    ApplicationArea = all;
                    Editable = false;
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
                field("ETA Port of Loading"; Rec."ETA Port of Loading")
                {
                    ToolTip = 'Specifies the value of the ETA Port of Loading field.';
                    ApplicationArea = All;
                }
                field("Vessel Closing"; "Vessel Closing")
                {
                    ApplicationArea = all;
                }
                field("SI Cut-off"; "SI Cut-off")
                {
                    ApplicationArea = all;
                }
                field("BL/AMS/ENS Cut-off"; "BL/AMS/ENS Cut-off")
                {
                    ApplicationArea = all;
                }
                field("VGM Cut-off"; Rec."VGM Cut-off")
                {
                    ToolTip = 'Specifies the value of the VGM Cut-off field.';
                    ApplicationArea = All;
                }

                field("Transshipment Date"; Rec."Transshipment Date")
                {
                    ToolTip = 'Specifies the value of the Transshipment Date field.';
                    ApplicationArea = All;
                }
                field("ETA Port of Dis/Final Des"; Rec."ETA Port of Dis/Final Des")
                {
                    ToolTip = 'Specifies the value of the ETA Port of Discharge/Final Destination field.';
                    ApplicationArea = All;
                }

                field("Reason of Delay"; Rec."Reason of Delay")
                {
                    ToolTip = 'Specifies the value of the Reason of Delay field.';
                    ApplicationArea = All;
                    MultiLine = true;
                }
                field("Booking Status"; Rec."Booking Status")
                {
                    ToolTip = 'Specifies the value of the Booking Status field.';
                    ApplicationArea = All;
                }
                field("Remarks for Shipping"; Rec."Remarks for Shipping")
                {
                    ToolTip = 'Specifies the value of the Remarks for Shipping field.';
                    ApplicationArea = All;
                    MultiLine = true;
                }








                field("Carrier "; Rec."Carrier ")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Carrier  field.';
                    TableRelation = Vendor.Name;

                }
                field("Agent "; Rec."Agent ")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Agent field.';
                    TableRelation = Vendor.Name;

                    // trigger OnLookup(var Text: Text): Boolean
                    // var
                    //     Vendor: Record Vendor;
                    // begin
                    //     Vendor.Reset();
                    //     if Page.RunModal(Page::"Vendor List", Vendor) = Action::LookupOK then begin
                    //         // Rec."Agent " := Vendor."No."; // blocked code
                    //         Rec."Agent " := Vendor."Name"; // added code

                    //     end;
                    // end;
                }

                // auto flow these values from Port of loading while creating Booking
                field("Weighbridge Charges"; "Weighbrifdge Charges")
                {
                    ApplicationArea = all;
                    Visible = false;
                }
                field("VGM Charges"; "VGM Charges")
                {
                    ApplicationArea = all;
                    Visible = false;
                }
                field("Currency Code"; "Currency Code")
                {
                    ApplicationArea = all;
                    Visible = false;
                }
                // auto flow these values from Port of loading while creating Booking
                field("Vessel ETA"; Rec."Vessel ETA")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Vessel ETA field.';
                }
                field("Sample Request"; "Sample Request")
                {
                    ApplicationArea = all;
                }
                field("Sample Details"; "Sample Details")
                {
                    ApplicationArea = all;
                    MultiLine = true;
                }



            }

            group("Haulage & Forwarding")
            {
                Visible = true;

                field("Date Received File"; Rec."Date Received File")
                {
                    ToolTip = 'Specifies the value of the Date Received File field.';
                    ApplicationArea = All;
                }
                field(Orderline; Rec.Orderline)
                {
                    ToolTip = 'Specifies the value of the Orderline field.';
                    ApplicationArea = All;
                }
                field("Orderline Status"; Rec."Orderline Status")
                {
                    ToolTip = 'Specifies the value of the Orderline Status field.';
                    ApplicationArea = All;
                }
                field("Equipment Free Day"; Rec."Equipment Free Day")
                {
                    ToolTip = 'Specifies the value of the Equipment Free Day field.';
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Plan Truck In Date"; Rec."Plan Truck In Date")
                {
                    ToolTip = 'Specifies the value of the Plan Truck In Date field.';
                    ApplicationArea = All;
                }
                field("Plan Truck Out Date"; Rec."Plan Truck Out Date")
                {
                    ToolTip = 'Specifies the value of the Plan Truck Out Date field.';
                    ApplicationArea = All;
                }
                field("Cargo Readiness Status"; Rec."Cargo Readiness Status")
                {
                    ToolTip = 'Specifies the value of the Cargo Readiness Status field.';
                    ApplicationArea = All;
                }
                field("Cargo Location"; Rec."Cargo Location")
                {
                    ToolTip = 'Specifies the value of the Cargo Location field.';
                    ApplicationArea = All;
                    TableRelation = Location.Code;
                    // Editable = false;
                    // trigger OnLookup(var Text: Text): Boolean
                    // var
                    //     Location: Record Location;
                    // begin
                    //     if Page.RunModal(Page::"Location List", Location) = Action::LookupOK then Rec."Cargo Location" := Location.Code;
                    // end;
                    trigger OnValidate()
                    var
                        PortPoc: Record Location;
                    begin
                        PortPoc.Reset();
                        PortPoc.SetRange(Code, "Cargo Location");
                        if PortPoc.FindFirst() then begin
                            rec."Cargo Location Description" := PortPoc.Name;
                        end;
                    end;

                }
                field("Cargo Location Description"; "Cargo Location Description")
                {
                    ApplicationArea = all;
                    Editable = false;
                }
                field("Forwarding Agent"; "Forwarding Agent")
                {
                    ApplicationArea = all;
                    trigger OnValidate()
                    var
                        RecVendor: Record Vendor;
                    begin
                        RecVendor.Reset();
                        RecVendor.SetRange("No.", rec."Forwarding Agent");
                        if RecVendor.FindFirst() then
                            rec."Forwarding Agent" := RecVendor.Name;
                    end;
                }
                field("Haulage Company"; Rec."Haulage Company")
                {
                    ToolTip = 'Specifies the value of the Haulage Company field.';
                    ApplicationArea = All;
                    TableRelation = Vendor."No.";

                    // trigger OnLookup(var Text: Text): Boolean
                    // var
                    //     Vendor: Record Vendor;
                    // begin
                    //     if Page.RunModal(Page::"Vendor List", Vendor) = Action::LookupOK then Rec."Haulage Company" := Vendor."No."
                    // end;
                    trigger OnValidate()
                    var
                        PortPoc: Record Vendor;
                    begin
                        PortPoc.Reset();
                        PortPoc.SetRange("No.", "Haulage Company");
                        if PortPoc.FindFirst() then begin
                            rec."Haulage Company Description" := PortPoc.Name;
                        end;
                    end;
                }
                field("Haulage Company Description"; "Haulage Company Description")
                {
                    ApplicationArea = all;
                    Editable = false;
                }
                field("Haulage Booking Status"; Rec."Haulage Booking Status")
                {
                    ToolTip = 'Specifies the value of the Haulage Booking Status field.';
                    ApplicationArea = All;
                }
                field("Total No. of Equipments/Trips"; Rec."Total No. of Equipments/Trips")
                {
                    ToolTip = 'Specifies the value of the Total No. of Equipments/Trips field.';
                    ApplicationArea = All;
                }
                field("Balance Vehicle To Truck In"; Rec."Balance Vehicle To Truck In")
                {
                    ToolTip = 'Specifies the value of the Balance Vehicle To Truck In field.';
                    ApplicationArea = All;
                }
                field("Balance Vehicle To Truck Out"; Rec."Balance Vehicle To Truck Out")
                {
                    ToolTip = 'Specifies the value of the Balance Vehicle To Truck Out field.';
                    ApplicationArea = All;
                }
                field("Balance Vehicle to Load"; Rec."Balance Vehicle to Load")
                {
                    ToolTip = 'Specifies the value of the Balance Vehicle to Load field.';
                    ApplicationArea = All;
                }
                field(Fumigator; Fumigator)
                {
                    ApplicationArea = all;
                    Editable = true;

                    trigger OnValidate()
                    var
                        Vendor: Record Vendor;
                    begin
                        Vendor.Reset();
                        vendor.SetRange("No.", rec.Fumigator);
                        if Vendor.FindFirst() then begin
                            rec.Fumigator := Vendor.Name;
                        end;
                    end;

                    // trigger OnLookup(var Text: Text): Boolean
                    // var
                    //     ItemList: Page "Item List";
                    // begin
                    //     Clear(Fumigator);
                    //     ItemList.LookupMode(true);
                    //     if ItemList.RunModal() = Action::LookupOK then begin
                    //         Text += ItemList.GetSelectionFilter();
                    //         exit(true);
                    //     end else
                    //         exit(false);
                    // end;
                }
                field(Stuffer; Stuffer)
                {
                    ApplicationArea = all;
                    Editable = true;

                }
                field("Stuffer Description"; "Stuffer Description")
                {
                    ApplicationArea = all;
                    Editable = false;
                }
                field(Surveyor; Rec.Surveyor)
                {
                    ToolTip = 'Specifies the value of the Surveyor field.';
                    ApplicationArea = All;
                    TableRelation = Vendor."No.";

                    // trigger OnLookup(var Text: Text): Boolean
                    // var
                    //     Vendor: Record Vendor;
                    // begin
                    //     if Page.RunModal(Page::"Vendor List", Vendor) = Action::LookupOK then Rec.Surveyor := Vendor."No."
                    // end;
                    trigger OnValidate()
                    var
                        PortPoc: Record Vendor;
                    begin
                        PortPoc.Reset();
                        PortPoc.SetRange("No.", Surveyor);
                        if PortPoc.FindFirst() then begin
                            rec."Surveyor Description" := PortPoc.Name;
                        end;
                    end;
                }
                field("Surveyor Description"; "Surveyor Description")
                {
                    ApplicationArea = ALL;
                    Editable = false;
                }

                field("Forward to WB Status"; Rec."Forward to WB Status")
                {
                    ToolTip = 'Specifies the value of the Forward to WB Status field.';
                    ApplicationArea = All;
                }


            }
            part("Other Charges List Page"; "Other Charges List Page")
            {
                ApplicationArea = all;
                SubPageLink = "Booking No." = field("Booking No.");
                // Editable = "Other Charges Editable";
            }
            part(Depot; "Depot List Page")
            {
                ApplicationArea = all;
                SubPageLink = "Booking No." = field("Booking No.");


            }
            part(Cargo; "Cargo List Page")
            {
                ApplicationArea = all;
                SubPageLink = "Booking No." = field("Booking No.");
            }

            // TMY / ADARSH / 17-04-24


            group("Proforma Invoice & Port System Update")
            {
                Visible = true;
                Caption = 'Proforma Invoice & Port System Update';
                // field("Port of Discharge 2"; rec."Port of Discharge 2")
                // {
                //     Visible = true;
                // }
                field("Vessel ETA (Port System)"; Rec."Vessel ETA (Port System)")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Vessel ETA (Port System) field.';
                }
                field("Vessel Closing Rmks (ETD date)"; Rec."Vessel Closing Rmks (ETD date)")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Vessel Closing Remarks (ETD date) field.';
                }
                // field("Vessel ETA"; Rec."Vessel ETA")
                // {
                //     ApplicationArea = All;
                //     ToolTip = 'Specifies the value of the Vessel ETA field.';
                // }
                field("Vessel Closing (Port System)"; Rec."Vessel Closing (Port System)")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Vessel Closing (Port System) field.';

                    trigger OnValidate()
                    var
                        CustomizedCalendar: Record "Customized Calendar Change";

                    begin
                        CustomizedCalendar.Reset();
                        CustomizedCalendar.SetRange(Date, rec."Vessel Closing (Port System)");
                        if CustomizedCalendar.FindFirst() then begin
                            rec.BaseCalCode := CustomizedCalendar."Base Calendar Code";
                        end;

                    end;

                }
                field("Port Opening Status"; "Port Opening Status")
                {
                    ApplicationArea = all;
                }
                field("Ship to Party"; "Ship to Party")
                {
                    ApplicationArea = all;
                    NotBlank = true;
                }
                field("Ship To"; "Ship To")
                {
                    ApplicationArea = all;
                }
                field("Ship to Address 2"; "Ship to (Address 2)")
                {
                    ApplicationArea = all;
                }
                field("Ship to post"; "Ship to post")
                {
                    ApplicationArea = all;

                }
                field("Ship to City"; "Ship to City")
                {
                    ApplicationArea = all;

                }

                field("Ship to country"; "Ship to country")
                {
                    ApplicationArea = all;

                }
                field(Insurance; Rec.Insurance)
                {
                    ToolTip = 'Specifies the value of the Insurance field.';
                    ApplicationArea = All;
                }
                field("PI Date"; Rec."PI Date")
                {
                    ToolTip = 'Specifies the value of the PI Date field.';
                    ApplicationArea = All;
                }
                field("Proforma Invoice Date"; rec."Proforma Invoice Date")
                {
                    ApplicationArea = all;
                }
                field("Proforma Invoice Status"; "Proforma Invoice Status")
                {
                    ApplicationArea = all;
                }

                field("K2 No."; Rec."K2 No.")
                {
                    ToolTip = 'Specifies the value of the K2 No. field.';
                    ApplicationArea = All;
                }
                field("Date Receipt Email K2"; rec."Date Receipt Email K2")
                {
                    ApplicationArea = all;
                }
                field("Date receipt Original K2"; rec."Date receipt Original K2")
                {
                    ApplicationArea = all;
                }
                field("k2 Status"; "k2 Status")
                {
                    ApplicationArea = all;
                    Caption = 'K2 Status';
                }
                field("MPOB no."; "MPOB no.")
                {
                    ApplicationArea = all;
                    trigger OnValidate()
                    begin
                        if rec."MPOB No." <> '' then begin
                            rec."Date Submit MPOB" := WorkDate();
                            rec."PIC Submit MPOB" := UserId;
                        end;
                        if "MPOB no." = '' then
                            rec."MPOB Status" := 'open';
                    end;
                }
                field("PIC Submit MPOB"; rec."PIC Submit MPOB")
                {
                    ApplicationArea = all;
                    trigger OnValidate()
                    begin
                        if rec."PIC Submit MPOB" = '' then
                            rec."MPOB Status" := 'open';

                        if rec."PIC Submit MPOB" <> '' then
                            rec."MPOB Status" := 'Release';

                    end;
                }
                field("Date Submit MPOB"; "Date Submit MPOB")
                {
                    ApplicationArea = all;
                    trigger OnValidate()
                    begin
                        if rec."Date Submit MPOB" = 0D then
                            rec."MPOB Status" := 'open';

                        if rec."Date Submit MPOB" <> 0D then
                            rec."MPOB Status" := 'Release';

                    end;

                }
                field("PIC Amend MPOB"; "PIC Amend MPOB")
                {
                    ApplicationArea = all;

                    trigger OnValidate()
                    begin
                        if rec."PIC Amend MPOB" = '' then
                            rec."MPOB Status" := 'open';

                        if rec."PIC Amend MPOB" <> '' then
                            rec."MPOB Status" := 'Release';
                    end;
                }

                field("Date Amend MPOB"; rec."Date Amend MPOB")
                {
                    ApplicationArea = all;

                    trigger OnValidate()
                    begin

                        if rec."Date Amend MPOB" <> 0D then begin
                            rec."PIC Amend MPOB" := userId;
                        end;

                        if rec."Date Amend MPOB" = 0D then
                            rec."MPOB Status" := 'open';

                        if rec."Date Amend MPOB" <> 0D then
                            rec."MPOB Status" := 'Release';


                    end;
                }
                field("MPOB Status"; Rec."MPOB Status")
                {
                    ToolTip = 'Specifies the value of the MPOB Status field.';
                    ApplicationArea = All;
                }
                field("Free Text"; Rec."Free Text")
                {
                    ToolTip = 'Specifies the value of the Free Text field.';
                    ApplicationArea = All;
                    MultiLine = true;
                }











                field("Vessel Name"; "Vessel Name")
                {
                    ApplicationArea = all;
                    Visible = false;
                }
            }
            group("Documentation")
            {
                Visible = true;
                Caption = 'Documentation';

                field("Person In-charge"; "Person In-charge")
                {
                    ApplicationArea = all;
                    TableRelation = "User Setup"."User ID";
                }
                field("Sailing on Board (ETD)"; rec."Sailing on Board (ETD)")
                {
                    ApplicationArea = all;
                    Visible = false;

                }
                field("Bill of Lading Number"; "Bill of Lading Number")
                {
                    ApplicationArea = all;
                }
                field("Ship On Board (SOB) Date"; "Ship On Board (SOB) Date")
                {
                    ApplicationArea = all;
                    trigger OnValidate()
                    begin
                        rec."Sailing on Board (ETD)" := rec."Ship On Board (SOB) Date";
                    end;
                }
                field("Vessle ETA at POD"; "Vessle ETA at POD")
                {
                    ApplicationArea = all;
                    trigger OnValidate()
                    begin
                        rec.ETA := rec."Vessle ETA at POD";
                    end;
                }

                field("Doc. Credit Number"; "Doc. Credit Number")
                {
                    ApplicationArea = all;
                }





                field("Date of Issue"; "Date of Issue")
                {
                    ApplicationArea = all;
                }
                field("Date of Presentation"; "Date of Presentation")
                {
                    ApplicationArea = all;
                }
                field("Agent/Liner invoice Number "; "Agent/Liner invoice Number ")
                {
                    ApplicationArea = all;
                }
                field("Invoice Processed Date"; "Invoice Processed Date")
                {
                    ApplicationArea = all;
                }

                field("Document Remark"; "Document Remark")
                {
                    ApplicationArea = all;
                }
                field("LC POL & POD ENTRY REQUIRED"; "LC POL & POD ENTRY REQUIRED")
                {
                    ApplicationArea = ALL;
                }
                field("LC PORT OF LOADING"; "LC PORT OF LOADING")
                {
                    ApplicationArea = ALL;
                }
                field("LC PORT OF DISCHARGE"; "LC PORT OF DISCHARGE")
                {
                    ApplicationArea = ALL;
                }
                field(ETA; rec.ETA)
                {
                    ApplicationArea = all;
                    Visible = false;
                }
                // tmy // adarsh / 26-12-24
                field("Gross Weight"; "Gross Weight")
                {
                    ApplicationArea = all;
                }
                // Tmy // adarsh // 25-2-25.. no need of frt charges and frt curr code instead take from actual costing 

                // Need to move telex charges and telex currency code to the new table for SI to finance report // tmy / adarsh / 25-2-25


                // telex filed required in SI to Finance Report //TMY / ADARSH / 25-2-25
                field("Telex Charges Applicable"; "Telex Charges Applicable")
                {
                    ApplicationArea = all;
                }
                // telex filed required in SI to Finance Report //TMY / ADARSH / 25-2-25
                // TMY // adarsh // New Fileds for the report / 30-7-25
                field("Notify Party for COA/PL"; rec."Notify Party for COA/PL")
                {
                    ApplicationArea = all;
                }
                field("Notify Party"; rec."Notify Party")
                {
                    ApplicationArea = all;
                    MultiLine = true;
                    Editable = rec."Notify Party for COA/PL";
                }
                // TMY // adarsh // New Fileds for the report / 30-7-25

            }
            // telex filed required in SI to Finance Report //TMY / ADARSH / 25-2-25
            field("Other Charges"; "Other Charges")
            {
                ApplicationArea = all;
                Visible = false;
            }

            group("Logistic Booking (Delivery Information)")
            {
                Visible = true;

                field(Transporter; Rec.Transporter)
                {
                    ToolTip = 'Specifies the value of the Transporter field.';
                    ApplicationArea = All;
                    TableRelation = Vendor."No.";



                    // trigger OnLookup(var Text: Text): Boolean
                    // var
                    //     Vendor: Record Vendor;
                    // begin
                    //     if Page.RunModal(Page::"Vendor List", Vendor) = Action::LookupOK then Rec.Transporter := Vendor."No."
                    // end;
                    trigger OnValidate()
                    var
                        PortPoc: Record Vendor;
                        calloff: Record "SalesCall-offHdr_POC-Log_Shp";
                    begin
                        PortPoc.Reset();
                        PortPoc.SetRange("No.", Transporter);
                        if PortPoc.FindFirst() then begin
                            rec."Transporter Description" := PortPoc.Name;
                        end;
                        calloff.Reset();
                        calloff.SetRange("Carrier Ref. Booking No.", "Booking No.");
                        if calloff.FindFirst() then begin
                            repeat
                                calloff.Transporter := rec.Transporter;
                            until calloff.Next() = 0;
                        end;
                    end;
                }
                field("Transporter Description"; "Transporter Description")
                {
                    ApplicationArea = all;
                    Editable = false;
                }

                field("Remarks for Logistics"; Rec."Remarks for Logistics")
                {
                    ToolTip = 'Specifies the value of the Remarks for Logistics field.';
                    ApplicationArea = All;
                    MultiLine = true;
                }

                field("Logistic Booking Group"; "Logistic Booking Group")
                {
                    ApplicationArea = all;
                    Visible = false;
                }

            }
            // part(TripLine; "Sales Trip Planner_POC-Log_Shp")
            // {
            //     Provider = BookingLine;
            //     Visible = false;
            //     ApplicationArea = Basic, Suite;
            //     SubPageLink = "Booking No." = FIELD("Booking No."), "Booking Line No." = field("Booking Line No.");
            //     UpdatePropagation = Both;
            // }
            // //TMY/Samia//140823//Sales Process & TDD V1.0
            // part(ChargeSub; "Charges Sub Form_POC-Sales")
            // {
            //     Caption = 'Charge Item';
            //     Visible = false;
            //     ApplicationArea = Basic, Suite;
            //     SubPageLink = "Booking No." = field("Booking No.");
            //     UpdatePropagation = Both;
            // }

            group("Posted Booking")
            {
                Visible = false;
                field(Posted; Rec.Posted)
                {
                    ApplicationArea = all;
                    Editable = true;
                }

            }
            //
        }


        //TMY/Samia//061023
        area(factboxes)
        {
            part("Attached Documents"; "Document Attachment Factbox")
            {
                ApplicationArea = All;
                Caption = 'Attachments';
                SubPageLink = "Table ID" = CONST(50251),
                              "No." = FIELD("Booking No.");
            }
            systempart(BookingLinks; Links)
            {
                ApplicationArea = RecordLinks;
            }
            systempart(BookingNotes; Notes)
            {
                ApplicationArea = Notes;
            }
        }
    }


    actions
    {
        area(Reporting)
        {
            Description = 'Proforma Invoice';
            action("Container")
            {
                ApplicationArea = all;
                Promoted = true;
                PromotedIsBig = true;
                PromotedCategory = Report;
                Image = Report;
                Caption = 'Proforma Invoice-Container';

                trigger OnAction()
                var
                    ProfInvRep: report "Proforma Invoice";
                    RecBooking: Record "Booking Header_POC-Log_Shp";
                begin
                    RecBooking.Reset();
                    RecBooking.SetRange("Booking No.", rec."Booking No.");
                    if RecBooking.FindFirst() then begin
                        report.Run(50805, true, true, RecBooking);
                    end;

                end;
            }
            action("Call off Info")
            {
                ApplicationArea = all;
                Promoted = true;
                PromotedIsBig = true;
                PromotedCategory = Report;
                Image = Report;
                // Caption = 'Proforma Invoice-Container';

                trigger OnAction()
                var
                    // ProfInvRep: report "Proforma Invoice";
                    RecBooking: Record "Booking Header_POC-Log_Shp";
                begin
                    RecBooking.Reset();
                    RecBooking.SetRange("Booking No.", rec."Booking No.");
                    if RecBooking.FindFirst() then begin
                        report.Run(50052, true, true, RecBooking);
                    end;

                end;
            }

            action("Shipment File Front Page")
            {
                ApplicationArea = all;
                Promoted = true;
                PromotedIsBig = true;
                PromotedCategory = Report;
                Image = Report;
                // Caption = 'Proforma Invoice-Container';

                trigger OnAction()
                var
                    // ProfInvRep: report "Proforma Invoice";
                    RecBooking: Record "Booking Header_POC-Log_Shp";
                begin
                    RecBooking.Reset();
                    RecBooking.SetRange("Booking No.", rec."Booking No.");
                    if RecBooking.FindFirst() then begin
                        report.Run(50054, true, true, RecBooking);
                    end;

                end;
            }
            action("Shipment Advice")
            {
                ApplicationArea = all;
                Promoted = true;
                PromotedIsBig = true;
                PromotedCategory = Report;
                Image = Report;
                // Caption = 'Proforma Invoice-Container';

                trigger OnAction()
                var
                    // ProfInvRep: report "Proforma Invoice";
                    RecBooking: Record "Booking Header_POC-Log_Shp";
                begin
                    RecBooking.Reset();
                    RecBooking.SetRange("Booking No.", rec."Booking No.");
                    if RecBooking.FindFirst() then begin
                        report.Run(50055, true, true, RecBooking);
                    end;

                end;
            }
            action("Isotank")
            {
                ApplicationArea = all;
                Promoted = true;
                PromotedIsBig = true;
                PromotedCategory = Report;
                Image = Report;
                Caption = 'Proforma Invoice-Isotank';
                trigger OnAction()
                var
                    ProfInvRep: report "Proforma Invoice";
                    RecBooking: Record "Booking Header_POC-Log_Shp";
                begin
                    RecBooking.Reset();
                    RecBooking.SetRange("Booking No.", rec."Booking No.");
                    if RecBooking.FindFirst() then begin
                        report.Run(50901, true, true, RecBooking);
                    end;

                end;
            }
            action("Packign List")
            {
                ApplicationArea = all;
                Promoted = true;
                PromotedIsBig = true;
                PromotedCategory = Report;
                Image = Report;
                Caption = 'Packing List';
                trigger OnAction()
                var
                    ProfInvRep: report "Proforma Invoice";
                    RecBooking: Record "Booking Header_POC-Log_Shp";
                begin
                    RecBooking.Reset();
                    RecBooking.SetRange("Booking No.", rec."Booking No.");
                    if RecBooking.FindFirst() then begin
                        report.Run(60112, true, true, RecBooking);
                    end;
                end;
            }
            action("Shipment Instructions")
            {
                ApplicationArea = all;
                Promoted = true;
                PromotedIsBig = true;
                PromotedCategory = Report;
                Image = Report;
                Caption = 'SI To Finance';
                trigger OnAction()
                var
                    RecBooking: Record "Booking Header_POC-Log_Shp";
                begin
                    RecBooking.Reset();
                    RecBooking.SetRange("Booking No.", rec."Booking No.");
                    if RecBooking.FindFirst() then begin
                        report.Run(60120, true, true, RecBooking);
                    end;
                end;
            }
        }
        area(Processing)
        {
            action("AddCall-Off")
            {
                Caption = 'Add Call-Off';
                Image = NewRow;
                ApplicationArea = All;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;

                trigger OnAction()
                var
                    CallOffList: Page "SalesCall-offList_POC-Log_Shp";
                    CallOffLoc: Record "SalesCall-offHdr_POC-Log_Shp";
                    CallOff: Record "SalesCall-offHdr_POC-Log_Shp";
                    CallOff2: Record "SalesCall-offHdr_POC-Log_Shp";
                    BookNo: Code[20];
                    CustomerName: Text[100];
                    ShippingMethod: Code[20];
                    EquipmentType: option;
                    IncotermDestination: Text[50];
                    PortofLoading: Text[50];
                    PortofDischarge: Text[50];
                    FinalDestination: Text[50];
                    SalesCallOff: Record "SalesCall-offHdr_POC-Log_Shp";
                    Packing: Record Packings;
                begin
                    Rec.TestField("Booking No.");
                    Rec.TestField("Ship to Party");
                    BookNo := Rec."Booking No.";
                    CallOffList.LookupMode(true);
                    //TMY/Samia//031023//Only to show available call offs
                    CallOffLoc.Reset();
                    CallOffLoc.SetRange("Booking No.", '');
                    CallOffLoc.SetFilter("Customer Name", '=%1', rec."Customer Name");
                    // CallOffLoc.SetFilter("Shipping Method", '=%1', rec."Shipping Method"); 
                    CallOffLoc.SetFilter("Shipment Method Code", '=%1', rec."Shipping Method");

                    CallOffLoc.SetFilter("Incoterm Destination", '=%1', rec."Incoterm Destination");
                    CallOffLoc.SetFilter("Port of Loading", '=%1', rec."Port of Loading");
                    CallOffLoc.SetFilter("Port of Discharge", '=%1', rec."Port of Discharge");
                    CallOffLoc.SetFilter("Final Destination", '=%1', rec."Final Destination");
                    CallOffLoc.SetFilter("Equipment Type", '=%1', rec."Equipment Type");
                    // CallOffLoc.SetRange(Posted, true);
                    CallOffList.SetTableView(CallOffLoc);
                    //
                    if CallOffList.RunModal() = Action::LookupOK then begin
                        CallOffList.SetSelectionFilter(CallOff);
                        CallOff2.Reset();
                        CallOff2.SetRange("Booking No.", Rec."Booking No.");
                        if not CallOff2.FindFirst() then begin
                            ClearAll();
                            CallOff.SetCurrentKey(CallOff."Customer Name");
                            if CallOff.FindFirst() then
                                repeat
                                    if CustomerName <> '' then begin
                                        // if (CustomerName <> CallOff."Customer Name") or (ShippingMethod <> CallOff."Shipping Method") or (IncotermDestination <> CallOff."Incoterm Destination") or (PortofLoading <> CallOff."Port of Loading") or (PortofDischarge <> CallOff."Port of Discharge") or (FinalDestination <> CallOff."Final Destination") or (EquipmentType <> CallOff."Equipment Type") then
                                        //TMY/Samia//021023//Sales call of equipment type is changed to option
                                        if (CustomerName <> CallOff."Customer Name") or
                                        //  (ShippingMethod <> CallOff."Shipping Method") or
                                         (ShippingMethod <> CallOff."Shipment Method Code") or
                                         (IncotermDestination <> CallOff."Incoterm Destination") or
                                         (PortofLoading <> CallOff."Port of Loading") or
                                         (PortofDischarge <> CallOff."Port of Discharge") or (FinalDestination <> CallOff."Final Destination") or
                                         (EquipmentType <> (CallOff."Equipment Type")) then
                                            Error('The selected call-off does not match each other.');
                                    end
                                    else begin
                                        CustomerName := CallOff."Customer Name";
                                        // ShippingMethod := CallOff."Shipping Method";
                                        ShippingMethod := CallOff."Shipment Method Code";

                                        // EquipmentType := CallOff."Equipment Type";
                                        //TMY/Samia//021023//Sales call of equipment type is changed to option
                                        EquipmentType := (CallOff."Equipment Type");
                                        IncotermDestination := CallOff."Incoterm Destination";
                                        PortofLoading := CallOff."Port of Loading";
                                        PortofDischarge := CallOff."Port of Discharge";
                                        FinalDestination := CallOff."Final Destination";
                                    end;
                                    if CallOff."Booking No." <> '' then begin
                                        Error('Create Booking failed.\One of the selected Call-Off already in the booking');
                                        exit;
                                    end;
                                until CallOff.Next() = 0;
                            if CallOff.FindFirst() then begin
                                repeat
                                    CallOff."Booking No." := BookNo;
                                    CallOff.Modify();
                                until CallOff.Next() = 0;
                                // InsertSalesTripPlan(CallOff."Call-Off ID");//Not require any more
                                Message('The selected Call-Off successfully added');
                            end;
                        end
                        else begin
                            if CallOff.FindSet() then
                                repeat
                                    if CallOff."Booking No." <> '' then begin
                                        Error('Add Call-Off failed.\One of the selected Call-Off already in the booking');
                                        exit;
                                    end;
                                    if (CallOff2."Customer Name" = CallOff."Customer Name") and (CallOff2."Shipment Method Code" = CallOff."Shipment Method Code") and (CallOff2."Incoterm Destination" = CallOff."Incoterm Destination") and (CallOff2."Port of Loading" = CallOff."Port of Loading") and (CallOff2."Port of Discharge" = CallOff."Port of Discharge") and (CallOff2."FInal Destination" = CallOff."FInal Destination") and (CallOff2."Equipment Type" = CallOff."Equipment Type") and (CallOff2."Ship to Party" = CallOff."Ship to Party") then begin
                                        CallOff."Booking No." := BookNo;
                                        CallOff.Modify();
                                    end
                                    else begin
                                        Error('The selected Call-Off does not match with existed Call-Off in this Booking');
                                        exit;
                                    end;
                                until CallOff.Next() = 0;
                            Message('The selected Call-Off successfully added');
                        end;
                    end;

                    //TMY/Samia//061023 //To update the booking Header from the first call off. Didn't wanted to disturb the current process so did it seperately
                    SalesCallOff.Reset();
                    SalesCallOff.SetRange("Booking No.", Rec."Booking No.");
                    if SalesCallOff.FindFirst() then begin
                        Rec."Port of Discharge" := SalesCallOff."Port of Discharge";
                        Rec."Final Destination" := SalesCallOff."Final Destination";
                        Rec."Call-Off ID" := SalesCallOff."Call-off ID";
                        Rec."Sales Order No." := SalesCallOff."Sales Order No.";
                        Rec."Sales Line No." := SalesCallOff."Sales Line No.";
                        REc."Blanket Sales Order No." := SalesCallOff."Contract No.";
                        Rec."Cargo Readiness Date" := SalesCallOff."Cargo Readiness (LTO)";
                        // Rec."Cargo Location" := SalesCallOff."Warehouse Location";
                        // Rec."Shipping Method" := SalesCallOff."Shipping Method"; 
                        Rec."Shipping Method" := SalesCallOff."Shipment Method Code";

                        Rec."Incoterm Destination" := SalesCallOff."Incoterm Destination";
                        REc."Total No. of Equipments/Trips" := SalesCallOff."Number of Equipment";
                        Rec."Port of Loading" := SalesCallOff."Port of Loading";
                        //From New Mapping by Kenny
                        Rec."Freight Costing (per Eqpmnt)" := SalesCallOff."Freight Costing";
                        rec."Packing Types" := CallOff."Packing Types";
                        if rec."Packing Types" = CallOff."Packing Types" then begin
                            Packing.Reset();
                            Packing.SetRange(Code, CallOff."Packing Types");
                            if Packing.FindFirst() then
                                rec.Insurance := rec.Insurance + (110 / 100 * Packing."Insurance %" / 100);
                        end;
                        Rec."Carrier Booking No." := SalesCallOff."Carrier Ref. Booking No.";
                        Rec."Carrier " := SalesCallOff.Carrier;
                        Rec."Agent " := SalesCallOff."Forwarding Agent";
                        Rec."Port of Loading" := SalesCallOff."Port of Loading";
                        Rec."Carrier Booking No." := SalesCallOff."Carrier Ref. Booking No.";
                        Rec."Blanket Sales Order No." := SalesCallOff."Contract/Blanket Order No.";
                        Rec."Cargo Readiness Date" := SalesCallOff."Cargo Readiness (LTO)";
                        Rec."Cargo Location" := SalesCallOff."Warehouse Location";
                        Rec."Balance Vehicle To Truck In" := SalesCallOff."Bal. Vehicle to Truck In";
                        Rec."Balance Vehicle To Truck Out" := SalesCallOff."Bal. Vehicle to Truck Out";
                        Rec."Feeder Vessel" := SalesCallOff."Connecting Vessel";
                        Rec."Mother Vessel" := SalesCallOff."Vessel Name";
                        Rec.Surveyor := SalesCallOff.Surveyor;
                        Rec."Ocean Freight" := SalesCallOff."Ocean Freight";
                        Rec."PI Date" := SalesCallOff."PI Date";
                        Rec.Transporter := SalesCallOff.Transporter;
                        Rec."Balance Vehicle to Load" := SalesCallOff."Bal. Vehicle to Load";
                        Rec."K2 No." := SalesCallOff."K2 No.";
                        Rec."Remarks for Logistics" := SalesCallOff."Remarks for Logistic";
                        Rec."Remarks for Shipping" := SalesCallOff."Remarks for Shipping";
                        //
                        //TMY / AYAN / GMP flow
                        Rec."GMP+" := SalesCallOff."GMP+";
                        Rec.Modify();
                    end;
                end;
            }
            action("RemoveAllCall-Off")
            {
                Caption = 'Remove All Call-Off';
                Image = RemoveLine;
                ApplicationArea = All;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;

                trigger OnAction()
                var
                    CallOff: Record "SalesCall-offHdr_POC-Log_Shp";
                    SalesTripPlanner: Record "Sales_Trip_Planner_POC-Log_Shp";
                    TripHeader: Record "Sales Trip Plan Header";
                begin
                    Emtpy := false;
                    CallOff.SetRange("Booking No.", Rec."Booking No.");
                    if CallOff.FindFirst() then begin
                        // TripHeader.Reset();
                        // TripHeader.SetRange("Booking No", CallOff."Booking No.");
                        // if TripHeader.FindFirst() then 
                        // Error('Cannot remove because the call off exsits in the sales trip');

                        if Confirm('Remove all the call-off?', true) then begin
                            repeat
                                Clear(CallOff."Booking No.");
                                CallOff.Modify();
                            until CallOff.Next() = 0;
                            //TMY/Samia//040923//To remove all the sales trip planner lines related to the booking as the call offs are all removed
                            SalesTripPlanner.Reset();
                            SalesTripPlanner.SetRange("Booking No.", Rec."Booking No.");
                            if SalesTripPlanner.FindFirst() then
                                repeat
                                    if SalesTripPlanner."WB Ticket No." <> '' then Error('Call off %1 got the WB ticket No.', SalesTripPlanner."Call-Off No.");
                                    if SalesTripPlanner."WB Ticket No." <> '' then
                                        Emtpy := true
                                    else
                                        Emtpy := false;
                                until SalesTripPlanner.Next() = 0;

                            // TMY // Adarsh //29-08-24// not sure about the deletion of lines just for booking , as it can have multiple different call offs
                            if Emtpy = false then begin
                                SalesTripPlanner.Reset();
                                SalesTripPlanner.SetRange("Booking No.", Rec."Booking No.");
                                if SalesTripPlanner.FindSet() then
                                    repeat
                                        SalesTripPlanner.Delete();
                                    until SalesTripPlanner.Next() = 0;
                            end;

                            // TMY // Adarsh //29-08-24//

                            //TMY/Samia//061023//To remove the 13 mapped fields in the booking header that comes from the first call off
                            Rec."Port of Discharge" := '';
                            Rec."Final Destination" := '';
                            Rec."Call-Off ID" := '';
                            Rec."Sales Order No." := '';
                            Rec."Sales Line No." := 0;
                            REc."Blanket Sales Order No." := '';
                            Rec."Cargo Readiness Date" := 0D;
                            Rec."Cargo Location" := '';
                            Rec."Shipping Method" := '';
                            Rec."Incoterm Destination" := '';
                            REc."Total No. of Equipments/Trips" := 0;
                            Rec."Port of Loading" := '';
                            //From New Mapping by Kenny
                            Rec."Freight Costing (per Eqpmnt)" := 0;
                            Rec."Carrier Booking No." := '';
                            Rec."Carrier " := '';
                            Rec."Agent " := '';
                            Rec."Port of Loading" := '';
                            Rec."Carrier Booking No." := '';
                            Rec."Blanket Sales Order No." := '';
                            Rec."Cargo Readiness Date" := 0D;
                            Rec."Cargo Location" := '';
                            Rec."Balance Vehicle To Truck In" := 0;
                            Rec."Balance Vehicle To Truck Out" := 0;
                            Rec."Feeder Vessel" := '';
                            Rec."Mother Vessel" := '';
                            Rec.Surveyor := '';
                            Rec."Ocean Freight" := 0;
                            Rec."PI Date" := 0D;
                            Rec.Transporter := '';
                            Rec."Balance Vehicle to Load" := 0;
                            Rec."K2 No." := '';
                            Rec."Remarks for Logistics" := '';
                            Rec."Remarks for Shipping" := '';
                            rec.Insurance := 0;
                            //
                            Rec.Modify();
                            //
                            Message('All the call-off have been removed');
                        end;
                    end;
                end;
            }

            action(UpdateCallOffs)
            {
                ApplicationArea = All;
                Caption = 'Update Call Offs';
                Promoted = true;
                PromotedCategory = Process;
                Image = DocumentEdit;

                trigger OnAction()
                var
                    SCO: Record "SalesCall-offHdr_POC-Log_Shp";
                begin
                    SCO.Reset();
                    SCO.SetRange("Booking No.", Rec."Booking No.");
                    if SCO.FindSet() then begin
                        repeat
                            SCO."Booking No." := Rec."Booking No.";
                            SCO."Carrier Ref. Booking No." := Rec."Carrier Booking No.";
                            SCO."Shipping Agent Code" := Rec."Shipping Agent";
                            SCO."Port of Loading" := Rec."Port of Loading";
                            SCO."Port of Discharge" := Rec."Port of Discharge";
                            // SCO."Port of Discharge 2" := Rec."Port of Discharge 2";
                            SCO."Vessel Closing Rmks (ETD date)" := Rec."Vessel Closing Rmks (ETD date)";
                            SCO."Vessel Closing (Port System)" := Rec."Vessel Closing (Port System)";
                            SCO."Final Destination" := Rec."Final Destination";
                            SCO."Cargo Readiness Status" := Rec."Cargo Readiness Status";
                            SCO.Surveyor := Rec.Surveyor;
                            SCO."Ocean Freight" := Rec."Ocean Freight";
                            SCO."PI Date" := Rec."PI Date";
                            SCO."Incoterm Destination" := Rec."Incoterm Destination";
                            SCO.Transporter := Rec.Transporter;
                            SCO."Equipment Free Day" := Rec."Equipment Free Day";
                            SCO."MPOB Status" := Rec."MPOB Status";
                            SCO."K2 No." := Rec."K2 No.";
                            // TMY / ADARSH / 26-4-24
                            sco."Forwarding Agent" := rec."Forwarding Agent";
                            // tmy // adarsh / 7-2-25 no need to flow customer po to sales call off
                            // sco."Customer PO" := rec."Customer PO";
                            // tmy // adarsh / 7-2-25
                            sco."Sales PIC" := rec."Sales PIC";
                            sco."Status Forward to WB" := rec."Forward to WB Status";
                            sco."Cargo Readiness Date" := rec."Cargo Readiness Date";
                            sco.Carrier := rec."Carrier ";
                            // TMY /ADARSH / 14-10-24

                            // SCO."Ship to Party" := rec."Ship to Party";
                            // sco.Postcode := rec."Post Code";
                            // sco."Ship To" := rec."Ship To";
                            // sco."Address 2" := rec."Ship to (Address 2)";
                            // sco.City := rec.City; 

                            // TMY /ADARSH / 14-10-24



                            // TMY / ADARSH / 26-4-24



                            // adarsh 10-04-24
                            SCO."K2 Status" := rec."k2 Status";
                            SCO."Date receipt Email K2" := Rec."Date Receipt Email K2";
                            SCO."Date receipt Original K2" := rec."Date receipt Original K2";
                            // adarsh 10-04-24
                            SCO.Modify();
                        until SCO.Next() = 0;
                        Message('Related Call   Offs has been successfully updated.');
                    end;
                end;
            }
            action("Update Booking")
            {
                Caption = 'Update booking';
                Image = BookingsLogo;
                ApplicationArea = All;

                trigger OnAction()
                var
                    calloff: Record "SalesCall-offHdr_POC-Log_Shp";
                begin
                    calloff.Reset();
                    calloff.SetRange("Booking No.", Rec."Booking No.");

                    if calloff.FindFirst() then
                        Error('Remove all call off in order to Update Booking');

                    PAGE.Run(PAGE::"Booking Card New", Rec);
                end;
            }


            action("Local Changes")

            {
                ApplicationArea = All;
                Caption = 'Local Charges';
                Promoted = true;
                PromotedCategory = Process;
                Image = ListPage;
                Visible = true;

                trigger OnAction()
                var
                    LocalCharges: Record "Local Charges";
                    LocalPage: Page "Local Charges page";
                begin
                    LocalPage.SetTableView(LocalCharges);
                    // LocalPage.Editable(false);
                    LocalPage.RunModal();
                end;
            }
            action("Forwarding Agent list")
            {
                ApplicationArea = All;
                Caption = 'Forwarding Agent';
                Promoted = true;
                PromotedCategory = Process;
                Image = ListPage;
                Visible = true;
                trigger OnAction()
                var
                    ForwAgnt: Record "Forwarding agent";
                    Forwpage: Page "Forwarding Agent List Page";

                begin
                    Forwpage.SetTableView(ForwAgnt);
                    // Forwpage.Editable(false);
                    Forwpage.RunModal();
                end;
            }

            // TMY / AYAN / 210125 / adding Req for COA button
            group("Request for COA")
            {
                action("Req For COA")
                {
                    ApplicationArea = All;
                    Caption = 'Req For COA';
                    Promoted = true;
                    PromotedIsBig = true;
                    PromotedCategory = Process;
                    ToolTip = 'Click to Create the Inspection from Booking';
                    Image = Replan;
                    Visible = ShowReqForCOA;
                    trigger OnAction();
                    begin
                        Rec.ReqForCOA();
                    end;
                }
                action("Delete inspection")
                {
                    ApplicationArea = All;
                    Caption = 'Req For COA';
                    Promoted = true;
                    PromotedCategory = Category4;
                    ToolTip = 'Click to Create the Inspection from Booking';
                    Image = Replan;
                    Visible = false;
                    trigger OnAction();
                    var
                        inspect: Record "Inspection Datasheet Header";
                        salestripplan: Record "Sales_Trip_Planner_POC-Log_Shp";

                    begin
                        salestripplan.Reset();
                        salestripplan.SetRange("Booking No.", rec."Booking No.");
                        if salestripplan.FindSet() then
                            if salestripplan."Inspection Created" = true then
                                inspect.Reset();
                        inspect.SetRange("Spec ID", salestripplan."Spec ID");
                        inspect.SetRange("Sales Call-Off ID ", salestripplan."Call-Off No.");
                        inspect.SetRange("Sales Trip Line no", salestripplan."Line No.");
                        if inspect.FindFirst() then begin
                            if Confirm('Are you sure you want to delete Inspection ') then
                                inspect.Delete();
                            rec.Modify();
                        end
                        else
                            Message('Inspection cannot be found');
                    end;
                }
            }

            action("Surveyor List")

            {
                ApplicationArea = All;
                Caption = 'Surveyor';
                Promoted = true;
                PromotedCategory = Process;
                Image = ListPage;
                Visible = true;

                trigger OnAction()
                var
                    Surv: Record "Surveyor";
                    Survpage: Page "Surveyor List Page";
                begin
                    Survpage.SetTableView(Surv);
                    // Survpage.Editable(false);
                    Survpage.RunModal();
                end;
            }
            action("Haulage List")

            {
                ApplicationArea = All;
                Caption = 'Haulage';
                Promoted = true;
                PromotedCategory = Process;
                Image = ListPage;
                Visible = true;

                trigger OnAction()
                var
                    haulage: Record "Haulage table";
                    DepotOpt: Record "Depot Options";
                    DepotList: Record Depot;
                    haulagePege: Page "Haulage List page";
                begin
                    // DepotList.Reset();
                    // DepotList.SetRange("Booking No.", Rec."Booking No.");
                    // if DepotList.FindFirst() then begin
                    Haulage.Reset();
                    if haulage.FindFirst() then
                        haulagePege.SetTableView(haulage);
                    // haulagePege.Editable(false);
                    haulagePege.RunModal();
                end;
                // end;
            }
            action("Diversion Charges List")

            {
                ApplicationArea = All;
                Caption = 'Diversion Charges List';
                Promoted = true;
                PromotedCategory = Process;
                Image = ListPage;
                Scope = Repeater;

                trigger OnAction()
                var
                    Diversion: Record "Diversion Charges";
                    cargo: Record Cargo;
                    dievrsionPage: Page "Diversion Charges List Page";
                begin
                    // cargo.Reset();
                    // cargo.SetRange("Booking No.", rec."Booking No.");
                    // if cargo.Findset() then
                    //     Diversion.Reset();
                    // repeat
                    //     Diversion.SetFilter(Diversion."Cargo location", cargo."Location Code");
                    //     Diversion.setfilter("Bin Code", cargo."Cargo Location");
                    // until cargo.Next() = 0;
                    if Diversion.Findset() then
                        dievrsionPage.SetTableView(Diversion);
                    // dievrsionPage.Editable(false);
                    dievrsionPage.RunModal();
                end;
            }
            action("Stuffer List")

            {
                ApplicationArea = All;
                Caption = 'Stuffer';
                Promoted = true;
                PromotedCategory = Process;
                Image = ListPage;
                Visible = true;

                trigger OnAction()
                var
                    Stuffer: Record "Stuffing Charges";
                    stufferPage: Page "Stuffing Charges List Page";
                begin
                    stufferPage.SetTableView(Stuffer);
                    // Survpage.Editable(false);
                    stufferPage.RunModal();
                end;
            }

            action("Post")
            {
                ApplicationArea = All;
                Caption = 'Post';
                Promoted = true;
                PromotedCategory = Process;
                Image = Post;
                Visible = false;

                trigger OnAction()
                var
                    SalesCallOff1: Record "SalesCall-offHdr_POC-Log_Shp";
                begin
                    SalesCallOff1.Reset();
                    SalesCallOff1.SetRange("Booking No.", Rec."Booking No.");
                    SalesCallOff1.SetRange(Posted, false);
                    if SalesCallOff1.FindLast() then
                        Error('Sales Call-Off: %1 has not been posted.', SalesCallOff1."Call-off ID");

                    if Confirm('Do you want to Post this Booking?', true) then
                        Rec.Posted := true;
                end;
            }
        }
    }
    trigger OnAfterGetRecord()
    begin
        ShowReqForCOA := false;
        SalesAndRecivableSetup.Get();
        if SalesAndRecivableSetup."Disable Auto Inspect" then
            ShowReqForCOA := true else
            ShowReqForCOA := false;
    end;
    // trigger OnAfterGetCurrRecord()
    // var
    //     BookingHeader: Record "Booking Header_POC-Log_Shp";
    //     callofheader: Record "SalesCall-offHdr_POC-Log_Shp";
    // begin
    //     Iseditable := false;
    //     if rec."Payment Terms" <> 'Advance payment' then begin
    //         Iseditable := false;
    //     end;
    //     // adarsh 4/4/24
    //     callofheader.reset();
    //     callofheader.setrange("Booking No.", rec."Booking No.");
    //     if callofheader.findfirst() then begin
    //         rec.Equipment := callofheader.Equipment;
    //         rec."Equipment Type" := callofheader."Equipment Type";
    //         // rec."Number of Equipment" := callofheader."Number of Equipment";
    //         rec."Assigned Department" := callofheader."Assigned Department";
    //         // tmy / Adarsh /17-04-24
    //         rec."Sales PIC" := callofheader."Sales PIC";
    //         rec."Call-off Date" := callofheader."Call-off Date";
    //         rec."Customer Name" := callofheader."Customer Name";
    //         rec."Customer PO" := callofheader."Customer PO";
    //         rec.Description := callofheader.Description;
    //         rec."Description 2" := callofheader."Description 2";
    //         rec.Quantity := callofheader.Quantity;
    //         rec."Shipping Method" := callofheader."Shipping Method";
    //         // rec."Shipping Type" := callofheader."Shipping Type";
    //         rec."Cust Requested Delivery Date" := callofheader."Cust Requested Delivery Date";
    //         rec."Cust Requested Arrival Date" := callofheader."Cust Requested Arrival Date";
    //         rec."Veterinary Certificate" := callofheader."Veterinary Certificate";
    //         rec."Health Certificate" := callofheader."Health Certificate";
    //         rec."Radioactive Certificate" := callofheader."Radioactive Certificate";
    //         rec."Phytosanitary Certificate" := callofheader."Phytosanitary Certificate";
    //         rec."Payment Terms" := callofheader."Payment Terms";
    //         rec."Payment Status " := (callofheader."Payment Status ");
    //         // tmy / Adarsh /17-04-24

    //     end;
    // adarsh 4/4/24
    // end;

    Procedure InsertSalesTripPlan(CallOfID: Code[20])

    var
        SalesTripPlanner: Record "Sales_Trip_Planner_POC-Log_Shp";
        SalesTripPlanner2: Record "Sales_Trip_Planner_POC-Log_Shp";
        LineNo: Integer;
        CallOff: Record "SalesCall-offHdr_POC-Log_Shp";
        NoOfTrips: Integer;
        EntryNo: Integer;
    Begin
        Clear(NoOfTrips);
        Clear(EntryNo);
        CallOff.Reset();
        CallOff.SetRange("Call-off ID", CallOfID);
        if CallOff.FindFirst() then;
        SalesTripPlanner2.Reset();
        SalesTripPlanner2.SetRange("Booking No.", Rec."Booking No.");
        If SalesTripPlanner2.FindLast() then begin
            LineNo := SalesTripPlanner2."Booking Line No.";
            NoOfTrips := SalesTripPlanner2."No. of Trips/Equipment" + 1;
            EntryNo := SalesTripPlanner2."Entry No." + 1;
        end
        else begin
            NoOfTrips := 1;
            EntryNo := 1;
        end;

        /*
        SalesTripPlanner.Init();
        SalesTripPlanner."Booking No." := CallOff."Booking No.";
        SalesTripPlanner."Booking Line No." := CallOff."Booking Line No.";
        SalesTripPlanner."Ship to Party" := CallOff."Customer Name";
        SalesTripPlanner."Contract No." := CallOff."Contract No.";
        SalesTripPlanner."Call-Off No." := CallOff."Call-off ID";
        SalesTripPlanner."Sales Order No." := CallOff."Sales Order No.";
        SalesTripPlanner."Sales Order Line No." := CallOff."Sales Line No.";
        SalesTripPlanner."Customer PO No." := CallOff."Customer PO";
        SalesTripPlanner.Description := CallOff.Description;
        SalesTripPlanner."Description 2 " := CallOff."Description 2";
        SalesTripPlanner."Packaging Description " := CallOff."Packing Description";
        SalesTripPlanner."Loading Location" := CallOff."Warehouse Location";
        SalesTripPlanner."Equipment Type" := CallOff."Equipment Type";
        SalesTripPlanner."Equipment Type" := CallOff."Equipment Type";
        if not SalesTripPlanner.Insert() then
            SalesTripPlanner.Modify();
        */

        //TMY/Samia//040923//Ija's code had issues so fixed the entry no and no of trips here too 
        SalesTripPlanner.Init();
        SalesTripPlanner."Call-Off No." := CallOff."Call-off ID";
        SalesTripPlanner."Entry No." := EntryNo;
        SalesTripPlanner.Insert();
        SalesTripPlanner."Booking No." := CallOff."Booking No.";
        SalesTripPlanner."Spec ID" := CallOff."Specification ID";
        SalesTripPlanner."Booking Line No." := CallOff."Booking Line No.";
        SalesTripPlanner."Ship to Party" := CallOff."Customer Name";
        SalesTripPlanner."Contract No." := CallOff."Contract No.";
        SalesTripPlanner."Sales Order No." := CallOff."Sales Order No.";
        SalesTripPlanner."Sales Order Line No." := CallOff."Sales Line No.";
        SalesTripPlanner."Customer PO No." := CallOff."Customer PO";
        SalesTripPlanner.Description := CallOff.Description;
        SalesTripPlanner."Description 2 " := CallOff."Description 2";
        SalesTripPlanner."Packaging Types" := CallOff."Packing Types";
        SalesTripPlanner."Packaging Description " := CallOff."Packing Description";
        SalesTripPlanner."Loading Location" := CallOff."Warehouse Location";
        SalesTripPlanner."Equipment Type" := CallOff."Equipment Type";
        SalesTripPlanner."Equipment Type" := CallOff."Equipment Type";
        SalesTripPlanner."No. of Trips/Equipment" := NoOfTrips;
        // if not SalesTripPlanner.Insert() then
        SalesTripPlanner.Modify();
    End;

    var
        SalesAndRecivableSetup: Record "Sales & Receivables Setup";
        ShowReqForCOA: Boolean;
        Emtpy: Boolean;

        Text: text[100];
        Iseditable: Boolean;

}



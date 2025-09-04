page 50335 "Combined sales call off"
{
    ApplicationArea = All;
    Caption = 'Combined sales call off';
    PageType = List;
    SourceTable = "SalesCall-offHdr_POC-Log_Shp";
    UsageCategory = History;
    CardPageId = 50251;
    DeleteAllowed = false;
    InsertAllowed = false;
    // Editable = false;

    // SourceTableView = sorting("Customer Name", "Shipping Method", "Incoterm Destination", "Port of Loading", "Port of Discharge", "FInal Destination", "Equipment Type");
    layout
    {
        area(content)
        {
            repeater(General)
            {
                field("Call-off ID"; Rec."Call-off ID")
                {
                    ToolTip = 'Specifies the value of the Call-off ID field.';
                    StyleExpr = StyleExprText;
                    ApplicationArea = All;
                    Editable = false;
                }
                // Adarsh 10-04-23
                field("Combine Refer No."; "Combine Refer No.")
                {
                    ApplicationArea = all;
                }
                // Adarsh 10-04-23

                field("Contract/Blanket Order No."; "Contract/Blanket Order No.")
                {
                    ApplicationArea = all;
                }

                field("Call-off Date"; Rec."Call-off Date")
                {
                    ToolTip = 'Specifies the value of the Call-off Date field.';
                    ApplicationArea = All;
                    Editable = false;

                }
                field("Assigned User ID"; Rec."Assigned User ID")
                {
                    ToolTip = 'Specifies the value of the Assigned User ID field.';
                    ApplicationArea = All;
                    Editable = false;

                }
                field("Sales PIC"; Rec."Sales PIC")
                {
                    ToolTip = 'Specifies the value of the Sales PIC field.';
                    ApplicationArea = All;
                    Editable = false;

                }
                field("Ship To"; Rec."Ship To")
                {
                    ToolTip = 'Specifies the value of the Ship To field.';
                    ApplicationArea = All;
                    Editable = false;

                }
                field("Address 2"; Rec."Address 2")
                {
                    ToolTip = 'Specifies the value of the Address 2 field.';
                    ApplicationArea = All;
                    Editable = false;

                }
                field(City; Rec.City)
                {
                    ToolTip = 'Specifies the value of the City field.';
                    ApplicationArea = All;
                    Editable = false;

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
                    Editable = false;
                }
                field("Bill To"; Rec."Bill To")
                {
                    ToolTip = 'Specifies the value of the Bill To field.';
                    ApplicationArea = All;
                    Editable = false;

                }
                field("Lot No."; Rec."Lot No.")
                {
                    ToolTip = 'Specifies the value of the Lot No. field.';
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Contract No."; Rec."Contract No.")
                {
                    ToolTip = 'Specifies the value of the Contract No. field.';
                    ApplicationArea = All;
                    Editable = false;
                    Visible = false;
                }
                field("Customer Name"; Rec."Customer Name")
                {
                    ToolTip = 'Specifies the value of the Customer Name field.';
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Combined Qty. per Shpt"; Rec."Combined Qty. per Shpt")
                {
                    ToolTip = 'Specifies the value of the Combined Quantity per Shipment field.';
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Customer PO"; Rec."Customer PO")
                {
                    ToolTip = 'Specifies the value of the Customer PO field.';
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Booking No."; Rec."Booking No.")
                {
                    ToolTip = 'Specifies the value of the Booking No. field.';
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Item No. "; Rec."Item No. ")
                {
                    ToolTip = 'Specifies the value of the Item No.  field.';
                    ApplicationArea = All;
                    Editable = false;
                }
                field(Description; Rec.Description)
                {
                    ToolTip = 'Specifies the value of the Description field.';
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Description 2"; Rec."Description 2")
                {
                    ToolTip = 'Specifies the value of the Description 2 field.';
                    ApplicationArea = All;
                    Editable = false;
                }
                field(Quantity; Rec.Quantity)
                {
                    ToolTip = 'Specifies the value of the Quantity field.';
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Shipping Method"; Rec."Shipping Method")
                {
                    ToolTip = 'Specifies the value of the Shipping Method field.';
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Equipment Type"; Rec."Equipment Type")
                {
                    ToolTip = 'Specifies the value of the Equipment Type field.';
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Number of Equipment"; Rec."Number of Equipment")
                {
                    ToolTip = 'Specifies the value of the Number of Equipment field.';
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Freight Costing"; Rec."Freight Costing")
                {
                    ToolTip = 'Specifies the value of the Freight Costing field.';
                    ApplicationArea = All;
                    Editable = false;

                    // Blocked code becuase field type is chnaged to decimal but it is getting the value of code
                    // trigger OnLookup(var Text: Text): Boolean
                    // var
                    //     FreightComparison: Record "FreightComparison_POC-Log_Shp";
                    // begin
                    //     if Page.RunModal(Page::"FreightComparison_POC-Log_Shp", FreightComparison) = Action::LookupOK then begin
                    //         Rec."Freight Costing" := FreightComparison.Code;
                    //         Rec."Final Destination" := FreightComparison."Final Destination/Terminal";
                    //         Rec."Port of Loading" := FreightComparison."Port of Loading";
                    //         Rec."Port of Discharge" := FreightComparison."Port of Discharge";
                    //     end;
                    // end;
                }
                field("Destination "; Rec."Destination")
                {
                    ToolTip = 'Specifies the value of the Destination  field.';
                    Editable = false;
                    ApplicationArea = All;
                }
                field("Cust Requested Delivery Date"; Rec."Cust Requested Delivery Date")
                {
                    ToolTip = 'Specifies the value of the Customer Requested Delivery Date field.';
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Cust Requested Arrival Date"; Rec."Cust Requested Arrival Date")
                {
                    ToolTip = 'Specifies the value of the Customer Requested Arrival Date field.';
                    ApplicationArea = All;
                    Editable = false;

                }
                field("Payment Terms"; Rec."Payment Terms")
                {
                    ToolTip = 'Specifies the value of the Payment Terms field.';
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Payment Status "; Rec."Payment Status ")
                {
                    ToolTip = 'Specifies the value of the Payment Status  field.';
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Cargo Readiness (LTO)"; Rec."Cargo Readiness (LTO)")
                {
                    ToolTip = 'Specifies the value of the Cargo Readiness (LTO) field.';
                    ApplicationArea = All;
                    Editable = false;
                }
                field(Remarks; Rec.Remarks)
                {
                    ToolTip = 'Specifies the value of the Remarks field.';
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Sales Order No."; Rec."Sales Order No.")
                {
                    ToolTip = 'Specifies the value of the Sales Order No. field.';
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Sales Line No."; Rec."Sales Line No.")
                {
                    ToolTip = 'Specifies the value of the Sales Line No. field.';
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Booking Line No."; Rec."Booking Line No.")
                {
                    ToolTip = 'Specifies the value of the Booking Line No. field.';
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Responsible Department"; Rec."Responsible Department")
                {
                    ToolTip = 'Specifies the value of the Responsible Department field.';
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Marking No."; Rec."Marking No.")
                {
                    ToolTip = 'Specifies the value of the Marking No. field.';
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Other Comments No."; Rec."Other Comments No.")
                {
                    ToolTip = 'Specifies the value of the Other Comments No. field.';
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Packing Types"; Rec."Packing Types")
                {
                    ToolTip = 'Specifies the value of the Packing Types field.';
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Packing Description"; Rec."Packing Description")
                {
                    ToolTip = 'Specifies the value of the Packing field.';
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Agent Service"; Rec."Agent Service")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Agent Service field.';
                    Editable = false;
                }
                field("Shipping Code"; Rec."Shipping Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Shipping Code field.';
                    Editable = false;
                }
                field("Shipping Agent Code"; Rec."Shipping Agent Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Shipping Agent Code field.';
                    Editable = false;
                }
                field("Remarks for Shipping"; Rec."Remarks for Shipping")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Remarks for Shipping field.';
                    Editable = false;
                }
                field("Package Tracking No"; Rec."Package Tracking No")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Package Tracking No field.';
                    Editable = false;
                }
                field("Specification ID"; Rec."Specification ID")
                {
                    ToolTip = 'Specifies the value of the Specification ID field.';
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Incoterm Destination"; Rec."Incoterm Destination")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Incoterm Destination field.';
                    Editable = false;
                }
                field("HS Code"; Rec."HS Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the HS Code field.';
                    Editable = false;
                }
                field("Type"; Rec."Type")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Type field.';
                    Editable = false;
                }
                field("FInal Destination"; Rec."FInal Destination")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the FInal Destination field.';
                    Editable = false;
                }
                field("Port of Loading"; Rec."Port of Loading")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Port of Loading field.';
                    Editable = false;
                }
                field("Port of Discharge"; Rec."Port of Discharge")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Port of Discharge field.';
                    Editable = false;
                }
                //adarsh 
                field("Order Type"; Rec."Order Type")
                {
                    ApplicationArea = All;
                    Visible = true;

                    Editable = false;
                }
                field(Name; Rec.Name)
                {
                    ApplicationArea = All;
                    Visible = true;

                    Editable = false;
                }
                //adarsh
                field(Acknowledge; Rec.Acknowledge)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Acknowledge field.';
                    Editable = false;
                }
                field(Department; Rec.Department)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Department field.';
                    Editable = false;
                }
                field(Updated; Rec.Updated)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Updated field.';
                    Editable = false;
                }
                field("Last Updated"; Rec."Last Updated")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Last Updated field.';
                    Editable = false;
                }
            }
        }
        area(FactBoxes)
        {
            part(CommentList; 69)
            {
                Caption = 'Sales Comment List';
                ApplicationArea = Basic, Suite;
                SubPageLink = "No." = FIELD("Sales Order No.");
            }
            systempart(Notes; Notes)
            {
                ApplicationArea = all;
            }
        }
    }
    actions
    {
        area(Processing)
        {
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
                    PortPoc: Record "Port_POC-Log_Shp";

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
                                if (CustomerName <> CallOff."Customer Name") or (ShippingMethod <> CallOff."Shipping Method") or (IncotermDestination <> CallOff."Incoterm Destination") or (PortofLoading <> CallOff."Port of Loading") or (PortofDischarge <> CallOff."Port of Discharge") or (FinalDestination <> CallOff."Final Destination") or (EquipmentType <> CallOff."Equipment Type") then
                                    Error('The selected call-off does not match each other.');
                            end
                            else begin
                                CustomerName := CallOff."Customer Name";
                                ShippingMethod := CallOff."Shipping Method";
                                EquipmentType := CallOff."Equipment Type";
                                //TMY/Samia//021023//Sales call off equipment type is changed to option
                                // EquipmentType := Format(CallOff."Equipment Type");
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
                            BookingHeader."Port of Loading" := CallOff."Port of Loading";
                            BookingHeader."Port of Discharge" := CallOff."Port of Discharge";
                            BookingHeader."Final Destination" := CallOff."Final Destination";
                            BookingHeader."Sales Order No." := CallOff."Sales Order No.";
                            BookingHeader."Sales Line No." := CallOff."Sales Line No.";
                            BookingHeader."Cargo Readiness Status" := CallOff."Cargo Readiness Status"; //TMY/Samia
                            BookingHeader."Port of Loading" := CallOff."Port of Loading";
                            BookingHeader."Port of Discharge" := CallOff."Port of Discharge";
                            BookingHeader."Port of Discharge 2" := CallOff."Port of Discharge 2";
                            BookingHeader."Final Destination" := CallOff."Final Destination";
                            BookingHeader."Cargo Readiness Date" := CallOff."Cargo Readiness (LTO)";
                            // adarsh 4/5/24
                            BookingHeader.Equipment := CallOff.Equipment;
                            BookingHeader."Equipment Type" := CallOff."Equipment Type";
                            BookingHeader."Number of Equipment" := CallOff."Number of Equipment";
                            BookingHeader."K2 No." := CallOff."K2 No.";

                            //TMY /AYAN /141124 / Requested by arif
                            BookingHeader.Validate("Port of Discharge", CallOff."Port of Discharge");
                            BookingHeader.Validate("Port of Loading", CallOff."Port of Loading");
                            BookingHeader.Validate("Final Destination", CallOff."Final Destination");
                            BookingHeader.Validate("Final Destination Description", CallOff."Final Destination Description");
                            // adarsh 4/6/24

                            //TMY / AYAN / GMP flow
                            BookingHeader."GMP+" := CallOff."GMP+";
                            BookingHeader.Modify();
                            Message('Booking created');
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
        }
    }
    trigger OnAfterGetRecord()
    begin
        StyleExprText := ChangeColour(Rec.Updated)
    end;

    var
        StyleExprText: Text[50];

    procedure ChangeColour(var Updated: Boolean): Text[50]
    begin
        if Updated = true then
            exit('attention')
        else
            exit('standard');
    end;
}

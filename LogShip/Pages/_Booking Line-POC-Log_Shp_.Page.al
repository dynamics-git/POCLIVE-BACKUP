page 50260 "Booking Line-POC-Log_Shp"
{
    // ApplicationArea = All;
    Caption = 'Booking Line-POC-Log_Shp';
    PageType = ListPart;
    SourceTable = "SalesCall-offHdr_POC-Log_Shp";
    SourceTableView = sorting("Booking No.");
    Editable = false;
    DeleteAllowed = true;

    // AutoSplitKey = true;
    // DelayedInsert = true;

    layout
    {
        area(content)
        {
            repeater(General)
            {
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
                field("Part of "; "Part of ")
                {
                    ApplicationArea = all;
                }
                field("HS Code"; Rec."HS Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the HS Code field.';
                }
                field("Sales PIC"; Rec."Sales PIC")
                {
                    ToolTip = 'Specifies the value of the Sales PIC field.';
                    ApplicationArea = All;
                }
                field("Lot No."; Rec."Lot No.")
                {
                    ToolTip = 'Specifies the value of the Lot No. field.';
                    ApplicationArea = All;
                }
                field("Contract/Blanket Order No."; rec."Contract/Blanket Order No.")
                {
                    ToolTip = 'Specifies the value of the Contract No. field.';
                    ApplicationArea = All;
                    Caption = 'Contract No.';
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
                field("Shipping Method"; Rec."Shipping Method")
                {
                    ToolTip = 'Specifies the value of the Shipping Method field.';
                    ApplicationArea = All;
                }
                field("Equipment Type"; Rec."Equipment Type")
                {
                    ToolTip = 'Specifies the value of the Equipment Type field.';
                    ApplicationArea = All;
                }
                field("Number of Equipment"; Rec."Number of Equipment")
                {
                    ToolTip = 'Specifies the value of the Number of Equipment field.';
                    ApplicationArea = All;
                }
                field("Freight Costing "; Rec."Freight Costing")
                {
                    ToolTip = 'Specifies the value of the Freight Costing field.';
                    ApplicationArea = All;
                }
                field("Destination"; Rec."Destination")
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
                field(Remarks; Rec.Remarks)
                {
                    ToolTip = 'Specifies the value of the Remarks field.';
                    ApplicationArea = All;
                }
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
                field("Booking No."; Rec."Booking No.")
                {
                    ToolTip = 'Specifies the value of the Booking No. field.';
                    ApplicationArea = All;
                }
                field("Assigned Department"; "Assigned Department")
                {
                    ApplicationArea = all;
                    Visible = true;
                }
                field("Booking Line No."; Rec."Booking Line No.")
                {
                    ToolTip = 'Specifies the value of the Booking Line No. field.';
                    ApplicationArea = All;
                    Visible = false;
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
                field("Other Comments No."; Rec."Other Comments No.")
                {
                    ToolTip = 'Specifies the value of the Other Comments No. field.';
                    ApplicationArea = All;
                }
                field("Packing Description"; Rec."Packing Description")
                {
                    ToolTip = 'Specifies the value of the Packing field.';
                    ApplicationArea = All;
                }
                field("Specification ID"; Rec."Specification ID")
                {
                    ToolTip = 'Specifies the value of the Specification ID field.';
                    ApplicationArea = All;
                }
                field("Ship To"; Rec."Ship To")
                {
                    ToolTip = 'Specifies the value of the Ship To field.';
                    ApplicationArea = All;
                }
                field("Bill To"; Rec."Bill To")
                {
                    ToolTip = 'Specifies the value of the Bill To field.';
                    ApplicationArea = All;
                }
                field("Customer PO Date"; Rec."Customer PO Date")
                {
                    ToolTip = 'Specifies the value of the Customer PO Date field.';
                    ApplicationArea = All;
                }
                field(SystemCreatedAt; Rec.SystemCreatedAt)
                {
                    ToolTip = 'Specifies the value of the SystemCreatedAt field.';
                    ApplicationArea = All;
                }
                field("Sales Order Qty"; rec."Sales Order Qty")
                {

                }
                field(SystemCreatedBy; Rec.SystemCreatedBy)
                {
                    ToolTip = 'Specifies the value of the SystemCreatedBy field.';
                    ApplicationArea = All;
                }
                field(SystemId; Rec.SystemId)
                {
                    ToolTip = 'Specifies the value of the SystemId field.';
                    ApplicationArea = All;
                }
                field(SystemModifiedAt; Rec.SystemModifiedAt)
                {
                    ToolTip = 'Specifies the value of the SystemModifiedAt field.';
                    ApplicationArea = All;
                }
                field(SystemModifiedBy; Rec.SystemModifiedBy)
                {
                    ToolTip = 'Specifies the value of the SystemModifiedBy field.';
                    ApplicationArea = All;
                }
            }
        }
    }
    actions
    {
        area(Processing)
        {
            action("Show Document")
            {
                ApplicationArea = All;
                Caption = 'Show Document';
                Image = Document;

                trigger OnAction()
                var
                    CallOff: Record "SalesCall-offHdr_POC-Log_Shp";
                    CallOffCard: Page "SalesCall-offCard_POC-Log_Shp";
                begin
                    if CallOff.Get(Rec."Call-off ID") then begin
                        CallOffCard.SetRecord(CallOff);
                        CallOffCard.Run;
                    end;
                end;
            }
            action("RemoveCall-Off")
            {
                Caption = 'Remove Call-Off';
                Image = RemoveLine;
                ApplicationArea = All;

                trigger OnAction()
                var
                    CallOff: Record "SalesCall-offHdr_POC-Log_Shp";
                    salestrip: Record "Sales_Trip_Planner_POC-Log_Shp"; //for booking 755\

                begin
                    CallOff.Reset();
                    CallOff.SetRange("Call-off ID", rec."Call-off ID");
                    if CallOff.FindFirst() then begin
                        salestrip.Reset();
                        salestrip.SetRange("Call-Off No.", rec."Call-off ID");
                        if salestrip.FindFirst() then
                            repeat
                                if salestrip."Call-Off No." = CallOff."Call-off ID" then
                                    Error('Line cannot be deleted because Sales trip call off no %1 exists, please delete the call off from sales trip first', salestrip."Call-Off No.");
                            until salestrip.Next() = 0;
                        IF CONFIRM('Are you sure you want to remove this calloff? It will also delete the Existing Sales trip linked with this Call off', FALSE) THEN BEGIN
                            Clear(CallOff."Booking No.");
                            CallOff.Modify();
                        END;

                    end;
                end;
            }
            //MR
            action("CreateInspection")
            {
                ApplicationArea = All;
                Caption = 'Create Inspection';
                Image = CreateDocument;
                Visible = false;
                trigger OnAction()
                var
                    NoSeriesMgt: Codeunit NoSeriesManagement;
                    QualitySetup: Record "Quality Control Setup";
                    NoSeries: Record "No. Series";
                    InspectionHdr: Record "Inspection Datasheet Header";
                    CallOff: Record "SalesCall-offHdr_POC-Log_Shp";
                    SalesTripPlanner: Record "Sales_Trip_Planner_POC-Log_Shp";
                    Customer: Record Customer;
                    InspectionDataSheet: Page "Inspection Data Sheet";
                    InspData: Codeunit "Inspection Data Sheets";
                begin
                    InspectionHdr.Reset();
                    InspectionHdr.SetRange("Purch Call-Off Id", Rec."Call-off ID");
                    // InspectionHdr.SetRange("Purch Trip Planner Entry No", Rec."Entry No.");
                    if not InspectionHdr.FindFirst() then begin
                        // SalesTripPlanner.Reset();
                        // SalesTripPlanner.SetRange(SalesTripPlanner."Call-Off No.", Rec."Call-off ID");
                        // SalesTripPlanner.SetRange(SalesTripPlanner."Entry No.", Rec."Entry No.");
                        // if SalesTripPlanner.FindFirst() then begin
                        CallOff.Reset();
                        CallOff.SetRange(CallOff."Call-off ID", Rec."Call-off ID");
                        if CallOff.FindFirst() then begin
                            InspectionHdr.Init();
                            QualitySetup.Get();
                            NoSeriesMgt.TestManual(QualitySetup."Inspection Datasheet Nos.");
                            if NoSeries.Get(QualitySetup."Inspection Datasheet Nos.") then begin
                                InspectionHdr."No." := NoSeriesMgt.GetNextNo(QualitySetup."Inspection Datasheet Nos.", WORKDATE, true);
                            end;
                            InspectionHdr.Validate("Item No.", CallOff."Item No. ");
                            InspectionHdr."Item Description" := SalesTripPlanner.Description;
                            InspectionHdr."Description 2" := SalesTripPlanner."Description 2 ";
                            InspectionHdr."Order No" := Rec."Sales Order No.";
                            InspectionHdr."Sales Line No" := Rec."Sales Line No.";
                            InspectionHdr."Sales Order No." := Rec."Sales Order No.";
                            InspectionHdr."Customer No." := CallOff."Customer No.";
                            InspectionHdr."Spec ID" := CallOff."Specification ID";
                            InspectionHdr."Source Type" := InspectionHdr."Source Type"::"Out Bound";
                            if Customer.Get(InspectionHdr."Customer No.") then begin
                                InspectionHdr."Customer Name" := Customer.Name;
                                InspectionHdr."Customer Name" := Customer."Name 2";
                                InspectionHdr.Address := Customer.Address;
                                InspectionHdr."Address 2" := Customer."Address 2";
                                InspectionHdr."Contact Person" := Customer.Contact;
                            end;
                            InspectionHdr."Customer PO No." := CallOff."Customer PO";
                            InspectionHdr.Quantity := CallOff.Quantity;
                            InspectionHdr."Purch Call-Off Id" := Rec."Call-off ID";
                            InspectionHdr.Location := CallOff."Warehouse Location";
                            // InspectionHdr."Purch Trip Planner Entry No" := Rec."Entry No.";
                            InspectionHdr.Insert();
                            InspData.InsertInspectionDataHeaderFromCallOff(InspectionHdr."No.", CallOff."Specification ID");
                            //SalesTripPlanner.Modify();
                            Message('Inspection Data Sheet for selected trip planner created. \You will be directed to the document.');
                            if InspectionHdr.Get(InspectionHdr."No.") then begin
                                InspectionDataSheet.SetRecord(InspectionHdr);
                                InspectionDataSheet.Run();
                            end;
                            //   end;
                        end;
                    end
                    else begin
                        Message('Inspection data sheet already created for trip plan. \You will be directed to the document.');
                        if InspectionHdr.Get(InspectionHdr."No.") then begin
                            InspectionDataSheet.SetRecord(InspectionHdr);
                            InspectionDataSheet.Run();
                        end;
                    end;
                end;
            }

            action("Other Comments")
            {
                ApplicationArea = All;
                Caption = 'Other Comments';
                // Promoted = true;
                // PromotedCategory = Process;
                Image = ViewComments;

                trigger OnAction()
                var
                    SalesCommentLine: Record "Sales Comment Line";
                begin
                    //TMY/Samia//041023
                    SalesCommentLine.Reset();
                    SalesCommentLine.SetRange("No.", Rec."Sales Order No.");
                    SalesCommentLine.SetRange("Document Line No.", Rec."Sales Line No.");
                    Page.RunModal(Page::"Sales Comment Sheet", SalesCommentLine);
                end;
            }
            action("Description of Goods")
            {
                Caption = 'Description of Goods';
                Image = Comment;
                ApplicationArea = All;
                // Promoted = true;
                // PromotedCategory = Process;
                // PromotedIsBig = true;
                RunObject = page "Description of Goods";
                RunPageLink = "Call off ID" = field("Call-off ID");
            }
            action("Packing Description List")
            {
                Caption = 'Packing Description';
                Image = Comment;
                ApplicationArea = All;
                // Promoted = true;
                // PromotedCategory = Process;
                // PromotedIsBig = true;
                RunObject = page "Packing Description page";
                RunPageLink = "Call off ID" = field("Call-off ID");
            }
            ///TMY / AYAN / 240125 / adding show IDS button

            // New requiremnets 
            action(TogglePartOf)
            {
                ApplicationArea = All;
                Caption = 'Enable/Disable Part Of';
                Image = Completed;
                ToolTip = 'Toggle Part Of for selected lines or all lines with same Booking No.';

                trigger OnAction()
                var
                    BookingLine: Record "SalesCall-offHdr_POC-Log_Shp";
                    SelectedLines: Record "SalesCall-offHdr_POC-Log_Shp";
                    NewValue: Boolean;
                    AnySelected: Boolean;
                begin
                    // Check for selected lines
                    SelectedLines.CopyFilters(Rec);
                    CurrPage.SetSelectionFilter(SelectedLines);
                    AnySelected := not SelectedLines.IsEmpty();

                    if AnySelected then begin
                        // Toggle only selected lines
                        if SelectedLines.FindSet() then
                            repeat
                                SelectedLines."Part of " := not SelectedLines."Part of ";
                                SelectedLines.Modify();
                            until SelectedLines.Next() = 0;
                    end
                    else begin
                        // No selection - toggle all lines with same Booking No.
                        NewValue := not Rec."Part of ";

                        BookingLine.Reset();
                        BookingLine.SetRange("Booking No.", Rec."Booking No.");
                        if BookingLine.FindSet() then
                            repeat
                                BookingLine."Part of " := NewValue;
                                BookingLine.Modify();
                            until BookingLine.Next() = 0;
                    end;

                    CurrPage.Update(false);
                end;
            }

            action("Allowed Containers")
            {
                Caption = 'Allowed Containers';
                Image = Comment;
                ApplicationArea = All;
                RunObject = page "Container Boolean";
                RunPageLink = "Call off ID" = field("Call-off ID");
            }
            //New requirements
            action("Show IDS")
            {
                Caption = 'Show IDS';
                Image = Document;
                ApplicationArea = all;
                trigger OnAction()
                var
                    inspecDSHdr: Record "Inspection Datasheet Header";
                begin
                    inspecDSHdr.Reset();
                    inspecDSHdr.SetRange("Sales Call-Off ID ", rec."Call-off ID");
                    inspecDSHdr.SetFilter("Sales Trip Line no", '>%1', 0);

                    // inspecDSHdr.SetRange("Sales Order No.", rec."Sales Order No.");
                    // inspecDSHdr.SetRange("Item No.", rec."Item No. ");
                    // inspecDSHdr.SetRange("Spec ID", rec."Specification ID");
                    if inspecDSHdr.FindFirst() then
                        Page.RunModal(Page::"Inspection Data Sheet List", inspecDSHdr);
                end;
            }
            action("Show Posted IDS")
            {
                Caption = 'Show Posted IDS';
                Image = Document;
                ApplicationArea = all;
                trigger OnAction()
                var
                    inspecDSHdr: Record "Posted Inspect DatasheetHeader";
                // postedinspectsheet : Page "Posted Inspect Data Sheet List"
                begin
                    inspecDSHdr.Reset();
                    inspecDSHdr.SetRange("Sales Call-Off ID ", rec."Call-off ID");
                    inspecDSHdr.SetFilter("Sales Trip Line no", '>%1', 0);

                    // inspecDSHdr.SetRange("Sales Order No.", rec."Sales Order No.");
                    // inspecDSHdr.SetRange("Item No.", rec."Item No. ");
                    // inspecDSHdr.SetRange("Spec ID", rec."Specification ID");
                    if inspecDSHdr.FindFirst() then
                        Page.RunModal(Page::"Posted Inspect Data Sheet List", inspecDSHdr);
                end;
            }
            action("Show Sales Trip")

            {
                Caption = 'Show Sales Trip';
                Image = Document;
                ApplicationArea = all;

                trigger OnAction()
                var
                    STP: Record "Sales Trip Plan Header";
                begin
                    STP.Reset();
                    STP.SetRange("Booking No", rec."Booking No.");
                    if STP.FindFirst() then
                        page.RunModal(page::"Trip Plan Card", STP)
                    else
                        Error('Sales Trip Does not exist for Call Off %1 ', rec."Call-off ID");
                end;
            }

        }


    }


    var
        ToggleCaption: text[100];
        // [InDataSet]
        ToggleActionEnabled: Boolean;
        IsEnabled: Boolean;
}
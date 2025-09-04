page 50024 "Sales Trip Planner QC List"
{
    PageType = List;
    // ApplicationArea = All;
    // UsageCategory = Lists;
    SourceTable = "Sales Trip Planner QC";
    Caption = 'Sales trip Planner QC List';
    Editable = false;
    layout
    {
        area(Content)
        {
            repeater(GroupName)
            {

                field("No. of Trips/Equipment"; Rec."No. of Trips/Equipment")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the No. of Trips/Equipment field.';
                }
                field("Call-Off No."; Rec."Call-Off No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Call-Off No. field.';
                }
                field("Booking No."; Rec."Booking No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Booking No. field.';
                }
                field("Booking Line No."; Rec."Booking Line No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Booking Line No. field.';
                }
                field("Ship to Party"; Rec."Ship to Party")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Ship to Party field.';
                }
                field("Contract No."; Rec."Contract No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Contract No. field.';
                }
                field("Sales Order No."; Rec."Sales Order No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Sales Order No. field.';
                }
                field("Sales Order Line No."; Rec."Sales Order Line No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Sales Order Line No. field.';
                }
                field("Blanket Order Line No."; Rec."Blanket Order Line No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Blanket Order Line No. field.';
                }
                field("Customer PO No."; Rec."Customer PO No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Customer PO No. field.';
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Description field.';
                }
                field("Qty. Sending To Quality"; Rec."Qty. Sending To Quality")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Qty. Sending To Quality field.';
                }
                field("Qty. Sending To Quality(R)"; Rec."Qty. Sending To Quality(R)")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Qty. Sending To Quality(R) field.';
                }
                field("Qty. Sent To Quality"; Rec."Qty. Sent To Quality")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Qty. Sent To Quality field.';
                }
                field("Quality Before Receipt"; Rec."Quality Before Receipt")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Quality Before Receipt field.';
                }
                field("Quantity Accepted"; Rec."Quantity Accepted")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Quantity Accepted field.';
                }
                field("Quantity Loaded"; Rec."Quantity Loaded")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Quantity Loaded field.';
                }
                field("Quantity Rejected"; Rec."Quantity Rejected")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Quantity Rejected field.';
                }
                field("Quantity Rework"; Rec."Quantity Rework")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Quantity Rework field.';
                }
                field("Quantity to Load"; Rec."Quantity to Load")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Quantity to Load field.';
                }

                field("Spec ID"; Rec."Spec ID")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Spec ID field.';
                }

            }
        }
        area(Factboxes)
        {

        }
    }
    actions
    {
        area(Processing)
        {
            action("Show Call-Off Document")
            {
                ApplicationArea = All;
                Caption = 'Show Call-Off Document';
                Image = Document;

                trigger OnAction()
                var
                    CallOff: Record "SalesCall-offHdr_POC-Log_Shp";
                    CallOffCard: Page "SalesCall-offCard_POC-Log_Shp";
                begin
                    if CallOff.Get(Rec."Call-Off No.") then begin
                        CallOffCard.SetRecord(CallOff);
                        CallOffCard.Run;
                    end;
                end;
            }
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
                    // if InspectionHdr.Get(Rec."Spec ID") then begin
                    //     InspectionDataSheet.SetRecord(InspectionHdr);
                    //     InspectionDataSheet.Run;
                    // end;
                    InspectionHdr.Reset();
                    InspectionHdr.SetRange("Spec ID", Rec."Spec ID");
                    InspectionHdr.SetRange("Purch Call-Off Id", Rec."Call-Off No.");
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
            action("CreateInspection")
            {
                ApplicationArea = All;
                Caption = 'Create Inspection';
                Image = CreateDocument;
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
                    InspectionHdr.SetRange("Purch Call-Off Id", Rec."Call-Off No.");
                    InspectionHdr.SetRange("Purch Trip Planner Entry No", Rec."Entry No.");
                    if not InspectionHdr.FindFirst() then begin
                        SalesTripPlanner.Reset();
                        SalesTripPlanner.SetRange(SalesTripPlanner."Call-Off No.", Rec."Call-Off No.");
                        SalesTripPlanner.SetRange(SalesTripPlanner."Entry No.", Rec."Entry No.");
                        if SalesTripPlanner.FindFirst() then begin
                            CallOff.Reset();
                            CallOff.SetRange(CallOff."Call-off ID", SalesTripPlanner."Call-Off No.");
                            if CallOff.FindFirst() then begin
                                InspectionHdr.Init();
                                QualitySetup.Get();
                                NoSeriesMgt.TestManual(QualitySetup."Inspection Datasheet Nos.");
                                if NoSeries.Get(QualitySetup."Inspection Datasheet Nos.") then begin
                                    InspectionHdr."No." := NoSeriesMgt.GetNextNo(QualitySetup."Inspection Datasheet Nos.", WORKDATE, true);
                                end;
                                Rec."No. of Inspection" := Rec."No. of Inspection" + 1;
                                Rec.Modify();
                                InspectionHdr.Validate("Item No.", CallOff."Item No. ");
                                InspectionHdr."Spec ID" := CallOff."Specification ID";
                                InspectionHdr."Item Description" := SalesTripPlanner.Description;
                                InspectionHdr."Description 2" := SalesTripPlanner."Description 2 ";
                                InspectionHdr."Customer No." := CallOff."Customer No.";
                                InspectionHdr."Sales Order No." := CallOff."Sales Order No.";
                                InspectionHdr."Sales Line No" := CallOff."Sales Line No.";
                                InspectionHdr.Location := CallOff."Warehouse Location";
                                InspectionHdr."Document Type" := InspectionHdr."Document Type"::Shipment;
                                if Customer.Get(InspectionHdr."Customer No.") then begin
                                    InspectionHdr."Customer Name" := Customer.Name;
                                    InspectionHdr."Customer Name 2" := Customer."Name 2";
                                    InspectionHdr."Customer Address" := Customer.Address;
                                    InspectionHdr."Customer Address2" := Customer."Address 2";
                                    InspectionHdr."Contact Person" := Customer.Contact;
                                end;
                                InspectionHdr."Customer PO No." := CallOff."Customer PO";
                                InspectionHdr."Purch Call-Off Id" := Rec."Call-Off No.";
                                InspectionHdr."Purch Trip Planner Entry No" := Rec."Entry No.";
                                InspectionHdr.Insert();
                                InspData.InsertInspectionDataHeaderFromCallOff(InspectionHdr."No.", Rec."Spec ID");
                                //  SalesTripPlanner.Modify();
                                Message('Inspection Data Sheet for selected trip planner created. \You will be directed to the document.');
                                if InspectionHdr.Get(InspectionHdr."No.") then begin
                                    InspectionDataSheet.SetRecord(InspectionHdr);
                                    InspectionDataSheet.Run();
                                end;
                            end;
                        end;
                    end
                    else begin
                        Message('Inspection data sheet already created for selected trip plan. \You will be directed to the document.');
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
                    SalesCommentLine.SetRange("Document Line No.", Rec."Sales Order Line No.");
                    Page.RunModal(Page::"Sales Comment Sheet", SalesCommentLine);
                end;
            }


        }
    }
}
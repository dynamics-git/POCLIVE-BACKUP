page 50407 "Inspection Data Sheet"
{
    // version QC1.00

    //  Software Technologies
    // -----------------------------------------
    // Project : Quality Control Addon
    // QC1.00.00
    // No. Sign          Dev     Date            Description
    // --------------------------------------------------------------------------
    // 01  QC1.00.00     GB   07-20-09  New Page.
    // 02  NAV2013            07Nov12   Deleted the DocDim local varible's and commented the code in Dimensions "On Action".
    // 03  PJ                    08Nov12   Added the Code in "OnActions"

    Caption = 'Inspection Data Sheet';
    DeleteAllowed = true;//TMMMY / AYAN / 11124 / temp delete open
    InsertAllowed = true;
    PageType = Document;
    SourceTable = "Inspection Datasheet Header";
    ApplicationArea = All;
    //UsageCategory = Administration;
    UsageCategory = Documents;
    DelayedInsert = false;



    layout
    {
        area(content)
        {
            group(General)
            {
                Caption = 'General';
                Editable = true;
                field("No."; rec."No.")
                {
                    ApplicationArea = all;
                    Editable = IsEditable;
                    // trigger OnValidate()
                    // var
                    //     NoSeriesMgt: Codeunit NoSeriesManagement;
                    //     QualitySetup: Record "Quality Control Setup";
                    // begin
                    //     QualitySetup.get();
                    //     QualitySetup.TestField("Inspection Datasheet Nos.");
                    //     rec."No." := NoSeriesMgt.GetNextNo(QualitySetup."Inspection Datasheet Nos.", 0D, true);
                    // end;

                }
                field("Source Type"; "Source Type")
                {
                    ApplicationArea = all;
                    Editable = IsEditable;
                    Caption = 'QC type';
                    // Visible = isDispatch;


                    // Editable = false;
                }
                field("QC Type"; Rec."QC Type")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the QC Type field.';
                    Editable = IsEditable;
                    Visible = false;

                }
                field("Document Creation Date & Time"; Rec."Document Creation Date & Time")
                {
                    ApplicationArea = all;
                    Visible = false;
                }
                field(SystemCreatedAt; SystemCreatedAt)
                {
                    ApplicationArea = all;
                    Editable = IsEditable;

                }
                field(Description; Description)
                {
                    ApplicationArea = all;
                    Editable = IsEditable;
                    Visible = isIncomingAndDispatch;

                }
                field("Item No."; "Item No.")
                {
                    ApplicationArea = all;
                    Editable = IsEditable;

                    trigger OnLookup(var Text: Text): Boolean
                    var
                        Items: Record Item;
                    begin
                        Items.Reset();
                        if Page.RunModal(Page::"Item List", Items) = Action::LookupOK then begin
                            "Item No." := Items."No.";
                            "Item Description" := Items.Description;
                            "Unit of Measure Code" := Items."Base Unit of Measure";
                        end;
                        // end;
                    end;
                }
                field("Item Description"; "Item Description")
                {
                    ApplicationArea = all;
                    Editable = IsEditable;

                }
                field(Quantity; Quantity)
                {
                    ApplicationArea = all;
                    Editable = IsEditable;
                    Visible = isIncomingAndDispatch;


                    // DecimalPlaces = 0 : 0;
                }
                field("Quantity Loaded"; "Quantity Loaded")
                {
                    ApplicationArea = all;
                    // Editable = false;
                    Editable = IsEditable;
                    Visible = OnlyIncoming;

                }
                field("Quantity from WB"; "Quantity from WB")
                {
                    ApplicationArea = all;
                    // Editable = false;
                    Editable = IsEditable;
                    Visible = isDispatch;

                }
                field("Unit of Measure Code"; "Unit of Measure Code")
                {
                    ApplicationArea = all;
                    Editable = IsEditable;

                }
                field(Sample; Sample)
                {
                    ApplicationArea = all;
                    Editable = IsEditable;
                    Visible = OnlyIncoming;

                    trigger OnValidate()
                    begin
                        if rec.Sample = true then
                            rec.Vehicle := false;
                        rec.Isotank := false;
                        rec.Vessel := false;
                        rec.Container := false;
                    end;
                }
                field("Spec ID"; "Spec ID")
                {
                    ApplicationArea = all;
                    Editable = IsEditable;
                    trigger OnValidate()
                    var
                        specLine: Record "Specification Line";
                    begin
                        SpecLine.Reset();
                        SpecLine.SetRange("Spec ID", rec."Spec ID");
                        SpecLine.SetFilter("Character Type", '= %1', SpecLine."Character Type"::"Begin");
                        if SpecLine.FindFirst() then
                            rec."Inspection Group Code" := SpecLine."Inspection Group Code";
                    end;
                }
                //TMY / AYAN / 241224 / adding newly added fields.

                field("Production Order No"; Rec."Production Order No")
                {
                    ToolTip = 'Specifies the value of the Production Order No field.', Comment = '%';
                    Visible = isIncomingAndDispatch;

                }

                field("Feed Tank"; Rec."Feed Tank")
                {
                    ToolTip = 'Specifies the value of the Feed Tank field.', Comment = '%';
                    Visible = isIncomingAndDispatch;

                }
                field("Discharge Tank"; Rec."Discharge Tank")
                {
                    ToolTip = 'Specifies the value of the Discharge Tank field.', Comment = '%';
                    Visible = isDispatch;

                }
                field("Product Code"; Rec."Product Code")
                {
                    ToolTip = 'Specifies the value of the Product Code field.', Comment = '%';
                    Visible = isIncomingAndDispatch;

                }
                field(Feed; Rec.Feed)
                {
                    ToolTip = 'Specifies the value of the Feed field.', Comment = '%';
                    Visible = isIncomingAndDispatch;

                }
                field(Fraction; Rec.Fraction)
                {
                    ToolTip = 'Specifies the value of the Fraction field.', Comment = '%';
                    Visible = isIncomingAndDispatch;

                }

                field("Spec Version"; "Spec Version")
                {
                    ApplicationArea = all;
                    Editable = IsEditable;
                    Visible = isIncomingAndDispatch;


                }
                field("Base Unit of Measure"; "Base Unit of Measure")
                {
                    ApplicationArea = all;
                    Editable = IsEditable;
                    Visible = isIncomingAndDispatch;


                }
                field("Quantity (Base)"; "Quantity (Base)")
                {
                    ApplicationArea = all;
                    Editable = IsEditable;
                    Visible = isIncomingAndDispatch;


                }
                field("Inspection Group Code"; "Inspection Group Code")
                {
                    ApplicationArea = all;
                    Editable = IsEditable;
                    Visible = isIncomingAndDispatch;



                    trigger OnLookup(var Text: Text): Boolean
                    var
                        SpecLine: Record "Specification Line";
                    begin
                        SpecLine.Reset();
                        SpecLine.SetRange("Spec ID", rec."Spec ID");
                        SpecLine.SetFilter("Character Type", '= %1', SpecLine."Character Type"::"Begin");
                        if SpecLine.FindFirst() then
                            if page.RunModal(page::"Specification Subform", SpecLine) = Action::ok
                            then
                                rec."Inspection Group Code" := SpecLine."Inspection Group Code";
                    end;
                }
                field("Posting Date"; "Posting Date")
                {
                    ApplicationArea = all;
                    Editable = IsEditable;
                    Visible = isDispatch;


                }
                field("Document Date"; "Document Date")
                {
                    ApplicationArea = all;
                    Editable = IsEditable;
                    Visible = isDispatch;


                }
                field("Inspection Receipt No."; "Inspection Receipt No.")
                {
                    ApplicationArea = all;
                    Editable = IsEditable;
                    Visible = isIncomingAndDispatch;


                }
                field("Rework Reference No."; "Rework Reference No.")
                {
                    ApplicationArea = all;
                    Editable = IsEditable;
                    Visible = isIncomingAndDispatch;


                }

                field(Plant; Rec.Plant)
                {
                    ApplicationArea = all;
                    Editable = IsEditable;
                    Visible = isIncomingAndDispatch;


                    // Editable = false;
                }
                field(Section; Rec.Section)
                {
                    ApplicationArea = all;
                    Editable = IsEditable;
                    Visible = isIncomingAndDispatch;


                    // Editable = false;
                }
                field("Inspection Time"; Rec."Inspection Time")
                {
                    ApplicationArea = all;
                    Visible = isDispatch;
                    Editable = isIncomingAndDispatch;


                    // Editable = false;
                }
                field(Status; Status)
                {
                    ApplicationArea = all;
                    // Editable = false;
                    Editable = false;
                    Visible = false;


                }
                field("Lot No."; "Lot No.")
                {
                    ApplicationArea = all;
                    Editable = IsEditable;
                    Visible = isIncomingAndDispatch;


                }
                field(Location; Location)
                {
                    ApplicationArea = all;
                    Editable = isIncomingAndDispatch;

                }
                field("Dimension Set ID"; "Dimension Set ID")
                {
                    ApplicationArea = all;
                    Editable = IsEditable;
                    Visible = isIncomingAndDispatch;


                }
                //ija(11/7/23)
                field("Lab Type"; Rec."Lab Type")
                {
                    ApplicationArea = All;
                    Editable = IsEditable;
                    Visible = isIncomingAndDispatch;


                    ToolTip = 'Specifies the value of the Lab Type field.';

                    trigger OnValidate()
                    begin
                        InitializeVariables();
                    end;
                }
                field(WbTicketReferance; WbTicketReferance)
                {
                    ApplicationArea = all;
                }
                field("WB Ticket No"; Rec."WB Ticket No")
                {
                    ApplicationArea = All;
                    Editable = false;

                    ToolTip = 'Specifies the value of the WB Ticket No field.';
                }
                field("Vehicle No"; Rec."Vehicle No")
                {
                    ApplicationArea = All;
                    Editable = IsEditable;

                    ToolTip = 'Specifies the value of the Vehicle No field.';

                }
                field(Vehicle; rec.Vehicle)
                {
                    ApplicationArea = all;
                    Editable = IsEditable;

                    trigger OnValidate()
                    begin
                        if rec.Sample = true then
                            Error('Sample is true make it False in order to use this Boolean');
                        if rec.Vehicle = true then
                            rec.Vessel := false;
                    end;
                }
                field("Container No"; Rec."Container No")
                {
                    ApplicationArea = All;
                    Editable = IsEditable;
                    Visible = isDispatch;
                    ToolTip = 'Specifies the value of the Container No field.';

                }
                field(Container; rec.Container)
                {
                    ApplicationArea = all;
                    Editable = IsEditable;
                    Visible = isDispatch;
                    // trigger OnValidate()
                    // begin
                    //     if rec.Sample = true then
                    //         Error('Sample is true make it False in order to use this Boolean');
                    //     if rec.Container = true then
                    //         rec.Isotank := false;
                    // end;
                }

                field("Blanket Sales Order No"; Rec."Blanket Sales Order No")
                {
                    ApplicationArea = All;
                    Editable = IsEditable;
                    ToolTip = 'Specifies the value of the Blanket Sales Order No field.';
                    Visible = OnlyIncoming;

                    trigger OnLookup(var Text: Text): Boolean
                    var
                        BlanketSalesOrder: Record "Sales Header";
                    begin
                        BlanketSalesOrder.Reset();
                        if Page.RunModal(Page::"Blanket Sales Orders", BlanketSalesOrder) = Action::LookupOK then
                            Rec.Validate("Blanket Sales Order No", BlanketSalesOrder."No.");
                    end;
                }
                field("Blanket Order Line No."; Rec."Blanket Order Line No")
                {
                    ToolTip = 'Specifies the value of the Blanket Line No. field.', Comment = '%';
                    Visible = isIncomingAndDispatch;

                }
                field("Blanket Bin Code"; Rec."Blanket Bin Code")
                {
                    ToolTip = 'Specifies the value of the Blanket Bin Code field.', Comment = '%';
                    Visible = isIncomingAndDispatch;

                }
                field("Isotank No."; "Isotank No.")
                {
                    ApplicationArea = all;
                    Editable = IsEditable;

                }
                field(Isotank; Rec.Isotank)
                {
                    ApplicationArea = All;
                    Editable = IsEditable;

                    ToolTip = 'Specifies the value of the Isotank field.';
                    MultiLine = true;
                    trigger OnValidate()
                    begin
                        if rec.Sample = true then
                            Error('Sample is true make it False in order to use this Boolean');
                        if rec.Isotank = true then
                            rec.Container := false;
                    end;
                }

                field("Tanker No."; rec."Tanker No.")
                {
                    ApplicationArea = all;
                    // Visible = Hide;
                }
                field(Mill; Mill)
                {
                    ApplicationArea = all;
                }
                field("Manufacturing Date"; Rec."Manufacturing Date")
                {
                    ApplicationArea = All;
                    Editable = IsEditable;
                    Visible = OnlyIncoming;

                    ToolTip = 'Specifies the value of the Manufacturing Date field.';
                }
                field("Oil Loading Date"; Rec."Oil Loading Date")
                {
                    ApplicationArea = All;
                    Editable = IsEditable;
                    Visible = OnlyIncoming;

                    ToolTip = 'Specifies the value of the Oil Loading Date field.';
                }
                field("Re-test Date"; Rec."Re-test Date")
                {
                    ApplicationArea = All;
                    Editable = IsEditable;
                    Visible = OnlyIncoming;

                    ToolTip = 'Specifies the value of the Re-test Date field.';
                    // Visible = DateVisible;
                    trigger OnValidate()
                    begin
                        if rec."Expiry Date" <> '' then Error('Cannot add Re-test Date if Exipry Date got value');

                    end;
                }
                field("Expiry Date"; rec."Expiry Date")
                {
                    ApplicationArea = all;
                    Editable = IsEditable;
                    Visible = OnlyIncoming;
                    trigger OnValidate()
                    begin
                        if rec."Re-test Date" <> '' then Error('Cannot add Expiry Date if Re-test Date got value');
                    end;
                }
                field("COA Issued"; Rec."COA Issued")
                {
                    ApplicationArea = All;
                    Editable = IsEditable;
                    Visible = OnlyIncoming;


                    ToolTip = 'Specifies the value of the COA Issued field.';
                }
                field(Chemist; Rec.Chemist)
                {
                    ApplicationArea = All;
                    Editable = IsEditable;
                    Visible = OnlyIncoming;

                    ToolTip = 'Specifies the value of the Chemist field.';

                }
                field("COA without Spec"; Rec."COA without Spec")
                {
                    ApplicationArea = All;
                    Visible = OnlyIncoming;
                    Editable = IsEditable;

                    ToolTip = 'Specifies the value of the COA without Spec field.';
                    trigger OnValidate()
                    begin
                        if (rec."COA without Spec" = true) AND (rec."COA with Test Method" = true) then
                            Error('COA without spec is enabled, COA with QC test method cannot be edited');
                    end;

                }
                field("COA with Test Method"; Rec."COA with Test Method")
                {
                    ApplicationArea = All;
                    Editable = IsEditable;
                    Visible = OnlyIncoming;

                    ToolTip = 'Specifies the value of the COA with Test Method field.';
                    // Editable = false;
                    trigger OnValidate()
                    begin
                        if rec."COA without Spec" = true then
                            Error('COA without spec is enabled, COA with QC test method cannot be edited');
                    end;
                }
                field("COA without Container No"; Rec."COA without Container No")
                {
                    ApplicationArea = All;
                    Editable = IsEditable;
                    Visible = OnlyIncoming;

                    ToolTip = 'Specifies the value of the COA without Container No field.';
                }
                field("Purch Call-Off Id"; "Purch Call-Off Id")
                {
                    ApplicationArea = All;
                    Editable = IsEditable;
                    Visible = isIncomingAndDispatch;


                    ToolTip = 'Specifies the value of the Purch Call-Off Id field.';
                    trigger OnLookup(var Text: Text): Boolean
                    var
                        calloff: Record "SalesCall-offHdr_POC-Log_Shp";
                    begin
                        calloff.Reset();
                        if calloff.FindFirst() then begin
                            if Page.RunModal(page::"Sales CallOff List", calloff) = Action::LookupOK then rec."Purch Call-Off Id" := calloff."Call-off ID";
                        end;
                    end;
                }
                field("Sales Call-Off ID "; rec."Sales Call-Off ID ")
                {
                    ApplicationArea = all;
                    Editable = IsEditable;
                    Visible = isIncomingAndDispatch;

                }
                field("Purch Trip Planner Entry No"; "Purch Trip Planner Entry No")
                {
                    ApplicationArea = All;
                    Editable = IsEditable;
                    Visible = isIncomingAndDispatch;


                    ToolTip = 'Specifies the value of the Purch Trip Planner Entry No field.';
                }
                field("Marking No."; "Marking No.")
                {
                    ApplicationArea = all;
                    Editable = IsEditable;
                    // Visible = isIncomingAndDispatch; // Arif remark 17-4-25
                    Visible = true;
                }
                field("WB Ticket Referance"; WbTicketReferance)
                {
                    Caption = 'WB Ticket Ref.';
                    ApplicationArea = All;
                    MultiLine = true;
                    Editable = false;
                    Visible = isDispatch;

                }
                field(Remark; rec.Remark)
                {
                    ApplicationArea = all;
                    MultiLine = true;
                    Editable = true;
                }
            }
            group("Approval By")
            {

                field("Approved by"; Rec."Approved by")
                {
                    ApplicationArea = All;
                    Editable = IsEditable;

                    ToolTip = 'Specifies the value of the Approved by field.';
                }
                field("Date & Time"; Rec."Date & Time")
                {
                    ApplicationArea = All;
                    Editable = IsEditable;

                    ToolTip = 'Specifies the value of the Date & Time field.';
                }
                field("Authorised Remark"; Rec."Authorised Remark")
                {
                    ApplicationArea = All;
                    Editable = IsEditable;

                    ToolTip = 'Specifies the value of the Authorised Remark field.';
                    MultiLine = true;
                }
                field("Approval Status"; Rec."Approval Status")
                {
                    ApplicationArea = All;
                    Editable = false;

                    ToolTip = 'Specifies the value of the Status field.';
                }
                field("Batch No."; Rec."Batch No.")
                {
                    ApplicationArea = All;
                    Editable = IsEditable;

                    ToolTip = 'Specifies the value of the Batch No. field.';
                }
                field("Vessel Name"; Rec."Vessel Name")
                {
                    ApplicationArea = All;
                    Editable = IsEditable;

                    ToolTip = 'Specifies the value of the Vessel Name field.';
                }
                field(Vessel; rec.Vessel)
                {
                    ApplicationArea = all;
                    Editable = IsEditable;

                    trigger OnValidate()
                    begin
                        if rec.Sample = true then
                            Error('Sample is true make it False in order to use this Boolean');
                        if rec.Vessel = true then
                            rec.Vehicle := false;
                    end;
                }
                field(ETD; Rec.ETD)
                {
                    ApplicationArea = All;
                    Editable = IsEditable;

                    ToolTip = 'Specifies the value of the ETD field.';
                }
            }
            group("Lab Despatch Other COA Data Entry")
            {
                Visible = LabDespatchOtherCOADataEntryVisible;
                field("Order Line"; Rec."Order Line")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Order Line field.';
                }
                field("Agreement No"; Rec."Agreement No")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Agreement No field.';
                }
                field("Vehicle Type"; Rec."Vehicle Type")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Vehicle Type field.';
                }
                field("Net Weight"; Rec."Net Weight")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Net Weight field.';
                }
                // field("Vessel Name"; Rec."Vessel Name")
                // {
                //     ApplicationArea = All;
                //     ToolTip = 'Specifies the value of the Vessel Name field.';
                // }
                // field(Vessel; rec.Vessel)
                // {
                //     ApplicationArea = all;
                // }
                // field(ETD; Rec.ETD)
                // {
                //     ApplicationArea = All;
                //     ToolTip = 'Specifies the value of the ETD field.';
                // }
                field("Delivery Date"; Rec."Delivery Date")
                {
                    ApplicationArea = All;
                    Editable = IsEditable;

                    ToolTip = 'Specifies the value of the Delivery Date field.';
                }
                field("Delivery Term"; Rec."Delivery Term")
                {
                    ApplicationArea = All;
                    Editable = IsEditable;

                    ToolTip = 'Specifies the value of the Delivery Term field.';
                }
                field("Delivery Order No"; Rec."Delivery Order No")
                {
                    ApplicationArea = All;
                    Editable = IsEditable;

                    ToolTip = 'Specifies the value of the Delivery Order No field.';
                }
                field(Warehouse; Rec.Warehouse)
                {
                    ApplicationArea = All;
                    Editable = IsEditable;

                    ToolTip = 'Specifies the value of the Warehouse field.';
                }
                field(Tank; Rec.Tank)
                {
                    ApplicationArea = All;
                    Editable = IsEditable;

                    ToolTip = 'Specifies the value of the Tank field.';
                }
                field("Pack Txt ID"; Rec."Pack Txt ID")
                {
                    ApplicationArea = All;
                    Editable = IsEditable;

                    ToolTip = 'Specifies the value of the Pack Txt ID field.';
                }
                field("MarkTxt ID"; Rec."MarkTxt ID")
                {
                    ApplicationArea = All;
                    Editable = IsEditable;

                    ToolTip = 'Specifies the value of the MarkTxt ID field.';
                }
            }

            part("Add Batch No."; "Add Batch No.")
            {
                SubPageLink = "Document No." = field("No.");
                ApplicationArea = all;
                Editable = IsEditable;

                // UpdatePropagation = Both;
            }

            part(ProdSubform; "Inspection Data Sheet Subform")
            {
                SubPageLink = "Document No." = FIELD("No.");
                ApplicationArea = all;
                Editable = IsEditable;
                Visible = Rec."Source Type" <> Rec."Source Type"::WIP;

            }
            part(WIPSubform; "WIP Inspec. Datasheet Subform")
            {
                SubPageLink = "Document No." = FIELD("No.");
                ApplicationArea = all;
                Editable = IsEditable;
                Visible = Rec."Source Type" = Rec."Source Type"::WIP;


            }
            group(Receipt)
            {
                Caption = 'Receipt';
                Editable = true;
                Visible = isDispatch;
                field("Vendor No."; "Vendor No.")
                {
                    ApplicationArea = all;
                    Editable = IsEditable;

                }
                field("Vendor Name"; "Vendor Name")
                {
                    ApplicationArea = all;
                    Editable = IsEditable;

                }
                field("Vendor Name 2"; "Vendor Name 2")
                {
                    ApplicationArea = all;
                    Editable = IsEditable;

                }
                field(Address; Address)
                {
                    ApplicationArea = all;
                    Editable = IsEditable;

                }
                field("Address 2"; "Address 2")
                {
                    ApplicationArea = all;
                    Editable = IsEditable;

                }
                field("Receipt No."; "Receipt No.")
                {
                    ApplicationArea = all;
                    Editable = IsEditable;

                }

                field("Purchase Order No."; Rec."Purchase Order No.")
                {
                    ApplicationArea = all;
                    // Editable = false;
                    Editable = IsEditable;
                    Visible = isDispatch;


                }
                field("Purch. Line No"; Rec."Purch. Line No")
                {
                    ApplicationArea = all;
                    // Editable = false;
                    Visible = isDispatch;

                    Editable = IsEditable;

                }
                field("Purchase Consignment No."; "Purchase Consignment No.")
                {
                    ApplicationArea = all;
                    Visible = isDispatch;
                    Editable = IsEditable;

                }
                field("External Document No."; "External Document No.")
                {
                    ApplicationArea = all;
                    Editable = IsEditable;

                }
                field("Item Tracking Exists"; "Item Tracking Exists")
                {
                    ApplicationArea = all;
                    Editable = IsEditable;
                    Visible = isDispatch;


                }
                field("Quality Before Receipt"; "Quality Before Receipt")
                {
                    ApplicationArea = all;
                    Visible = isDispatch;
                    Editable = IsEditable;

                }

            }
            group(Production)
            {
                Caption = 'Production';
                // Editable = true;
                Editable = IsEditable;
                Visible = isIncomingAndDispatch;

                field("Prod. Order No."; "Prod. Order No.")
                {
                    ApplicationArea = all;
                    Editable = IsEditable;

                }
                field("Prod. Order Line"; "Prod. Order Line")
                {
                    ApplicationArea = all;
                    Editable = IsEditable;

                }
                field("Prod. Description"; "Prod. Description")
                {
                    ApplicationArea = all;
                    Editable = IsEditable;

                }
                field("Production Batch No."; "Production Batch No.")
                {
                    ApplicationArea = all;
                    Editable = IsEditable;

                }
                field("Routing No."; "Routing No.")
                {
                    ApplicationArea = all;
                    Editable = IsEditable;

                }
                field("Routing Reference No."; "Routing Reference No.")
                {
                    ApplicationArea = all;
                    Editable = IsEditable;

                }
                field("Operation No."; "Operation No.")
                {
                    ApplicationArea = all;
                    Editable = IsEditable;

                }
                field("Operation Description"; "Operation Description")
                {
                    ApplicationArea = all;
                    Editable = IsEditable;

                }
                field("Sub Assembly Code"; "Sub Assembly Code")
                {
                    ApplicationArea = all;
                    Editable = IsEditable;

                }
                field("Sub Assembly Description"; "Sub Assembly Description")
                {
                    ApplicationArea = all;
                    Editable = IsEditable;

                }
                field("In Process"; "In Process")
                {
                    ApplicationArea = all;
                    Editable = IsEditable;

                }
            }
            group(Ship)
            {
                Visible = OnlyIncoming;
                field("Sales Order No."; "Sales Order No.")
                {
                    ApplicationArea = all;
                    // Editable = false;
                    Editable = IsEditable;

                    trigger OnLookup(var Text: Text): Boolean
                    var
                        SalesOrder: Record "Sales Header";
                        Customer: Record Customer;
                    begin
                        SalesOrder.Reset();
                        if Page.RunModal(Page::"Sales Order List", SalesOrder) = Action::LookupOK then begin
                            Rec."Sales Order No." := SalesOrder."No.";
                            Rec."Customer PO No." := SalesOrder."Your Reference";
                            rec.Validate("Marking No.", SalesOrder."Marking No.");
                            Customer.Reset();
                            Customer.SetRange("No.", SalesOrder."Sell-to Customer No.");
                            if Customer.FindFirst() then
                                rec.Address := Customer.Address;
                            rec."Address 2" := Customer."Address 2";
                            rec."Customer Name" := Customer.Name;
                            rec."Customer No." := Customer."No.";
                        end;
                    end;
                }
                field("Sales Line No"; Rec."Sales Line No")
                {
                    ApplicationArea = All;
                    // Editable = false;
                    Editable = IsEditable;

                    ToolTip = 'Specifies the value of the Sales Line No field.';
                }
                field("Customer PO No."; Rec."Customer PO No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Customer PO No. field.';
                    // Editable = false;
                    Editable = IsEditable;

                }
                field("Customer Name"; "Customer Name")
                {
                    ApplicationArea = all;
                }
                field("Customer Address"; "Customer Address")
                {
                    ApplicationArea = all;
                }
                field("Customer Address2"; "Customer Address2")
                {
                    ApplicationArea = all;
                }
                field("Customer No."; "Customer No.")
                {
                    ApplicationArea = all;
                }
                field("Contact Person"; "Contact Person")
                {
                    ApplicationArea = all;
                    Editable = IsEditable;
                }
                // aaaaaa
            }
            group(Transfer)
            {
                visible = isIncomingAndDispatch;
                field("Transfer Order No."; "Transfer Order No.")
                {
                    ApplicationArea = all;
                    // Editable = false;
                    Editable = IsEditable;
                    Visible = isDispatch;
                }
                field("TO Line No."; rec."TO Line No.")
                {
                    ApplicationArea = all;
                    // Editable = false;
                    Editable = IsEditable;
                    Visible = isDispatch;
                }
                field("Transfer To Bin No."; "Transfer To Bin No.")
                {
                    ApplicationArea = all;
                    Editable = IsEditable;
                    Visible = isDispatch;
                }
                field("Transfer To Bin Line No."; "Transfer To Bin Line No.")
                {
                    ApplicationArea = all;
                    Visible = isDispatch;
                    Editable = IsEditable;
                }

            }
        }
    }

    actions
    {
        area(navigation)
        {
            group("&Item")
            {
                Caption = '&Item';
                action(Dimensions)
                {
                    Caption = 'Dimensions';
                    Image = Dimensions;
                    ApplicationArea = all;
                    trigger OnAction();
                    begin
                        //NAV2013>>
                        /*
                        DocDim.SETRANGE("Table ID",DATABASE::"Purchase Line");
                        DocDim.SETRANGE("Document No.","Order No.");
                        DocDim.SETRANGE("Line No.","Purch. Line No");
                        DocDimensions.SETTABLEVIEW(DocDim);
                        DocDimensions.RUNMODAL;
                        */
                        //NAV2013<<
                        //PJ
                        ShowDocDim;
                        //PJ

                    end;
                }
            }
            group("&Data Sheet")
            {
                Caption = '&Data Sheet';
                separator(Separator1000000049)
                {
                }
                action("Purch. Receipt")
                {
                    ApplicationArea = all;
                    Caption = 'Purch. Receipt';
                    Image = Purchase;
                    RunObject = Page "Posted Purchase Receipts";
                    RunPageLink = "No." = FIELD("Receipt No.");
                }
                action("insert lines")
                {
                    ApplicationArea = all;
                    Caption = 'Insert Lines';
                    Image = Purchase;

                    trigger OnAction()
                    var
                        InpsectDataehader: Record "Inspection Datasheet Header";
                        InspDataSheet: CODEUNIT "Inspection Data Sheets";
                    begin
                        InspectDataSheet.Reset();
                        InspectDataSheet.SetRange("Purchase Order No.", rec."Purchase Order No.");
                        if InspectDataSheet.FindFirst() then begin
                            InspDataSheet.InsertInspectionDataManual(Rec);
                        end;
                    end;
                }
                action(Action1102152012)
                {
                    ApplicationArea = all;
                    Caption = 'Dimensions';
                    Image = Dimensions;

                    trigger OnAction();
                    begin
                        //NAV2013>>
                        /*
                        DocDim.SETRANGE("Table ID",DATABASE::"Purchase Line");
                        DocDim.SETRANGE("Document No.","Order No.");
                        DocDim.SETRANGE("Line No.","Purch. Line No");
                        DocDimensions.SETTABLEVIEW(DocDim);
                        DocDimensions.RUNMODAL;
                        */
                        //NAV2013<<
                        //PJ
                        ShowDocDim;
                        //PJ

                    end;
                }
            }
        }
        area(processing)
        {
            group("F&unctions")
            {
                Caption = 'F&unctions';
                action("&CreateInspLine")
                {
                    ApplicationArea = all;
                    Caption = '&Create Inspection Line';
                    Ellipsis = true;
                    Image = Create;
                    Promoted = true;
                    PromotedCategory = Process;
                    trigger OnAction();
                    var
                        InspDataSheet: Codeunit "Inspection Data Sheets";
                    begin
                        Rec.TestField("Inspection Group Code");
                        Rec.TestField("Spec ID");
                        // Rec.TestField(Quantity);
                        InspDataSheet.InsertInspectionDataManual(Rec);
                    end;
                }
                action("Re&lease")
                {
                    ApplicationArea = all;
                    Caption = 'Re&lease';
                    Image = ReleaseDoc;
                    Promoted = true;
                    PromotedCategory = Process;
                    ShortCutKey = 'Ctrl+F9';

                    trigger OnAction();
                    var
                        "Count": Integer;
                        InspectHeader: Record "Inspection Datasheet Header";
                    begin
                        if rec.Status = rec.Status::"Pending for approval" then
                            Error('Please Approve first before Releasing');
                        Count := 0;
                        //TMY / AYAN / 241224 / adding WIP bypass
                        IF Rec."Source Type" <> Rec."Source Type"::WIP then begin
                            DataSheetLine.SETRANGE("Document No.", "No.");
                            if DataSheetLine.FIND('-') then
                                repeat
                                    check := false;
                                    if (DataSheetLine."Normal Value (Text)" <> '') or (DataSheetLine."Min. Value (Text)" <> '') or
                                       (DataSheetLine."Max. Value (Text)" <> '')
                                    then
                                        if DataSheetLine."Actual  Value (Text)" = '' then begin
                                            Count := Count + 1;
                                            check := true;
                                        end;
                                    if (check = false) and ((DataSheetLine."Normal Value (Num)" <> 0) or (DataSheetLine."Min. Value (Num)" <> 0) or
                                       (DataSheetLine."Max. Value (Num)" <> 0))
                                    then
                                        if DataSheetLine."Actual Value (Num)" = 0 then
                                            Count := Count + 1;
                                until DataSheetLine.NEXT = 0;
                        end;

                        InspectHeader.GET("No.");
                        if Count = 0 then begin
                            if CONFIRM(Text001, false, Count) then
                                InspectHeader.Status := InspectHeader.Status::Released;
                        end else
                            if CONFIRM(Text000, false, Count) then
                                InspectHeader.Status := InspectHeader.Status::Released;
                        InspectHeader.MODIFY;
                    end;
                }
                action("Re&open")
                {
                    ApplicationArea = all;
                    Caption = 'Re&open';
                    Image = ReOpen;
                    Promoted = true;
                    PromotedCategory = Process;

                    trigger OnAction();
                    begin
                        if rec.Status = rec.Status::"Pending for approval" then
                            Error('Please Release First');

                        Status := Status::Open;
                        "Approval Status" := "Approval Status"::Open;
                        CurrPage.UPDATE;

                    end;
                }
            }
            group("P&osting")
            {
                Caption = 'P&osting';
                action("P&ost")
                {
                    ApplicationArea = all;
                    Caption = 'P&ost';
                    Image = Post;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;
                    ShortCutKey = 'F9';

                    trigger OnAction();
                    var
                        InspDataLine: record "Inspection Datasheet Line";
                        NewStatus: Option;
                        InspectHeader: Record "Inspection Datasheet Header";
                        outofspeccount: Integer;
                        postcount: Integer;

                    begin
                        postcount := 0;
                        outofspeccount := 0;
                        rec.TestField("Item No.");
                        rec.TestField("Spec ID");
                        if CONFIRM(Text002) then begin
                            if ("Purchase Order No." <> '') AND ("Quantity from WB" = 0) AND ("Sales Order No." = '') AND (rec."Approval Status" <> rec."Approval Status"::Rejected) then begin
                                postcount += 1;
                                Error('Quantity from WB can’t be 0 for incoming IDS.');
                            end;

                            if (rec."Approval Status" <> rec."Approval Status"::Approved) AND (rec."Approval Status" <> rec."Approval Status"::Rejected) then
                                Error('Approval Status must be Approved Or Rejected in order to Post Inspection.');

                            if postcount = 0 then
                                PostInspectData.RUN(Rec);
                        end;

                    end;
                }
                action("&Print")
                {
                    ApplicationArea = all;
                    Caption = '&Print';
                    Ellipsis = true;
                    Image = Print;
                    Promoted = true;
                    PromotedCategory = Process;

                    trigger OnAction();
                    begin
                        InspectDataSheet.SETRANGE("No.", "No.");
                        REPORT.RUN(50400, true, false, InspectDataSheet);
                    end;
                }
            }
            action(Comment)
            {
                ApplicationArea = all;
                Caption = 'Comment';
                Image = ViewComments;
                Promoted = true;
                PromotedCategory = Process;
                RunObject = Page "Quality Comment Sheet";
                RunPageLink = Type = CONST("Inspection Data Sheets"),
                              "No." = FIELD("No.");
                ToolTip = 'Comment';
            }
            group(Approval)
            {
                action("Send Approval Request")
                {
                    ApplicationArea = all;
                    Caption = 'Send Approval Request';
                    Image = SendApprovalRequest;
                    Promoted = true;
                    PromotedCategory = Process;
                    Visible = Rec."Approval Status" <> Rec."Approval Status"::Pending;

                    trigger OnAction();
                    var
                        InspectHeader: Record "Inspection Datasheet Header";
                    begin
                        rec.TestField("Item No.");
                        rec.TestField("Spec ID");
                        InspectHeader.SETRANGE("No.", Rec."No.");
                        if InspectHeader.FindFirst() then begin
                            InspectHeader."Approval Status" := InspectHeader."Approval Status"::Pending;
                            InspectHeader.Status := InspectHeader.Status::"Pending for approval";

                            InspectHeader.Modify();
                            Message('The inspection have been sent for approval.');
                            if InspectHeader."Approval Status" = InspectHeader."Approval Status"::Pending then
                                IsEditable := false;
                        end;
                    end;

                }
                action("Cancel Approval Request")
                {
                    ApplicationArea = all;
                    Caption = 'Cancel Approval Request';
                    Image = CancelApprovalRequest;
                    Promoted = true;
                    PromotedCategory = Process;
                    Visible = Rec."Approval Status" = Rec."Approval Status"::Pending;
                    trigger OnAction();
                    var
                        InspectHeader: Record "Inspection Datasheet Header";
                    begin

                        InspectHeader.SETRANGE("No.", Rec."No.");
                        if InspectHeader.FindFirst() then begin
                            IF (InspectHeader."Approval Status" <> InspectHeader."Approval Status"::Pending) AND (InspectHeader.status <> InspectHeader.Status::"Pending for approval") then
                                Error('No Approval Request found!');

                            InspectHeader."Approval Status" := InspectHeader."Approval Status"::Open;
                            InspectHeader.Status := InspectHeader.Status::Open;

                            InspectHeader.Modify();
                            Message('The inspection approval request have been cancelled.');
                            if InspectHeader."Approval Status" = InspectHeader."Approval Status"::Open then
                                IsEditable := true;
                        end;
                    end;

                }
                action(Approve)
                {
                    ApplicationArea = all;
                    Caption = 'Approve';
                    Image = Approve;
                    Promoted = true;
                    PromotedCategory = Process;
                    Visible = false;

                    trigger OnAction();
                    var
                        InspectHeader: Record "Inspection Datasheet Header";
                    begin
                        InspectHeader.SETRANGE("No.", Rec."No.");
                        if InspectHeader.FindFirst() then begin
                            InspectHeader."Approval Status" := InspectHeader."Approval Status"::Approved;
                            InspectHeader.Status := InspectHeader.Status::Approved;
                            InspectHeader."Date & Time" := CurrentDateTime;
                            InspectHeader."Approved by" := USERID;
                            InspectHeader.Modify();
                            Message('The inspection have been approved.');
                            if InspectHeader."Approval Status" = InspectHeader."Approval Status"::Approved then
                                IsEditable := false;
                        end;
                    end;
                }
                action(Reject)
                {
                    ApplicationArea = all;
                    Caption = 'Reject';
                    Image = Reject;
                    Promoted = true;
                    PromotedCategory = Process;
                    Visible = false;

                    trigger OnAction();
                    var
                        InspectHeader: Record "Inspection Datasheet Header";
                    begin
                        InspectHeader.SETRANGE("No.", Rec."No.");
                        if InspectHeader.FindFirst() then begin
                            InspectHeader."Approval Status" := InspectHeader."Approval Status"::Rejected;
                            InspectHeader.Status := InspectHeader.Status::Rejected;
                            if InspectHeader.Status = InspectHeader.Status::Rejected then begin
                                CurrPage.Update();
                                rec.Modify()
                            end;
                            InspectHeader."Date & Time" := CurrentDateTime;
                            InspectHeader."Approved by" := USERID;
                            InspectHeader.Modify();
                            InspectHeader.Status := InspectHeader.Status::Open;
                            Message('The inspection have been rejected.');
                            if InspectHeader."Approval Status" = InspectHeader."Approval Status"::Rejected then
                                IsEditable := true;
                        end;
                    end;
                }


            }
            group("QC & Marking")
            {
                // action(EditMarking)
                // {
                //     Caption = 'Edit Marking';
                //     ApplicationArea = all;
                //     Promoted = true;
                //     PromotedCategory = Process;

                //     trigger OnAction()
                //     var

                //         MarkingPage: Page "Markings_POC-Sales";
                //         Marking: Record "Marking Header_POC-Sales";
                //         BlanketSalesOrder: Record "Sales Header";
                //     begin
                //         BlanketSalesOrder.Reset();
                //         BlanketSalesOrder.SetRange("No.", "Blanket Sales Order No");
                //         if BlanketSalesOrder.FindFirst() then begin
                //             if Marking.Get(BlanketSalesOrder."Marking No.") then begin
                //                 MarkingPage.SetRecord(Marking);
                //                 MarkingPage.Run();
                //             end;
                //         end;
                //     end;
                // }

                action("Show Marking")
                {
                    Caption = 'Show Marking';
                    ApplicationArea = all;
                    Promoted = true;
                    PromotedCategory = Process;

                    // trigger OnAction()
                    // var

                    //     MarkingPage: Page "Markings_POC-Sales";
                    //     Marking: Record "Marking Header_POC-Sales";
                    // // BlanketSalesOrder: Record "Sales Header";
                    // begin
                    //     Marking.Reset();
                    //     Marking.SetRange("Marking No.", rec."Marking No.");
                    //     if Marking.FindFirst() then begin
                    //         // if Marking.Get(BlanketSalesOrder."Marking No.") then begin
                    //         //     MarkingPage.SetRecord(Marking);
                    //         page.RunModal(Page::"Markings_POC-Sales", Marking);
                    //     end;
                    // end;
                    trigger OnAction()
                    var
                        MarkingHeader: Record "POC Marking Line";
                    begin
                        InsertnewMarking();
                        // MarkingHeader.Reset();
                        // MarkingHeader.SetRange("Document Type", MarkingHeader."Document Type"::Order);
                        // MarkingHeader.SetRange("No.", rec."Sales Order No.");
                        // MarkingHeader.SetRange("Marking No.", Rec."Marking No.");
                        // if MarkingHeader.FindFirst() then begin
                        //     if Page.RunModal(Page::"POC Marking Line Sheet", MarkingHeader) = Action::LookupOK then Rec."Marking No." := MarkingHeader."Marking No."
                        // end
                        // else
                        //     Message('Marking No. does not exist.');
                    end;
                    // end;
                }

                action("Show Description OF Goods")
                {
                    Caption = 'Show Description of Goods';
                    ApplicationArea = all;
                    Promoted = true;
                    PromotedCategory = Process;

                    trigger OnAction()
                    var

                        // Descpage: Page "Description of Goods";
                        DescGoods: Record "Description of Goods";
                    // BlanketSalesOrder: Record "Sales Header";
                    begin
                        DescGoods.Reset();
                        DescGoods.SetRange("Call off ID", rec."Sales Call-Off ID ");
                        if DescGoods.FindFirst() then begin
                            // if Marking.Get(BlanketSalesOrder."Marking No.") then begin
                            //     MarkingPage.SetRecord(Marking);
                            page.RunModal(Page::"Description of Goods", DescGoods);
                        end;
                    end;
                    // end;
                }
                action("CosQC")
                {
                    Caption = 'COA-QC';
                    ApplicationArea = all;
                    Promoted = true;
                    PromotedCategory = Report;
                    PromotedIsBig = true;
                    // RunObject = report 50807;


                    trigger OnAction()
                    var
                        InspectDataHeader: Record "Inspection Datasheet Header";
                        CosQcRep: Report "COA-QC";
                    begin
                        if GuiAllowed() then
                            Commit();
                        if InspectDataHeader.Get(rec."No.") then begin
                            InspectDataHeader.SetRecFilter();
                            report.Run(50811, true, false, InspectDataHeader);
                            // report.Run(50807, true, false, InspectDataHeader);
                        end;
                    end;
                    // end;
                }
                action("CosQC Copy")
                {
                    Caption = 'COA-QC Copy';
                    ApplicationArea = all;
                    Promoted = true;
                    PromotedCategory = Report;
                    PromotedIsBig = true;
                    Visible = false;
                    // RunObject = report 50807;


                    trigger OnAction()
                    var
                        InspectDataHeader: Record "Inspection Datasheet Header";
                        CosQcRep: Report "COA-QC";
                    begin
                        // InspectDataHeader.Reset();
                        // InspectDataHeader.SetRange("No.", rec."No.");
                        // if InspectDataHeader.FindFirst() then begin
                        if GuiAllowed() then
                            Commit();
                        if InspectDataHeader.Get(rec."No.") then begin
                            InspectDataHeader.SetRecFilter();
                            report.Run(60103, true, false, InspectDataHeader);
                        end;
                    end;
                    // end;
                }
                action("Cos QC New")
                {
                    Caption = 'COA-Tanker';
                    ApplicationArea = all;
                    Promoted = true;
                    PromotedCategory = Report;
                    PromotedIsBig = true;
                    trigger OnAction()
                    var
                        InspectDataHeader: Record "Inspection Datasheet Header";
                        CosQcRep: Report "COA-QC";
                    begin
                        if GuiAllowed() then
                            Commit();
                        if InspectDataHeader.Get(rec."No.") then begin
                            InspectDataHeader.SetRecFilter();
                            report.Run(50812, true, false, InspectDataHeader);
                        end;
                    end;
                }
                action("COA Sample")
                {
                    Caption = 'COA-Sample';
                    ApplicationArea = all;
                    Promoted = true;
                    PromotedCategory = Report;
                    PromotedIsBig = true;
                    trigger OnAction()
                    var
                        InspectDataHeader: Record "Inspection Datasheet Header";
                        CosQcRep: Report "COA-QC";
                    begin
                        if GuiAllowed() then
                            Commit();
                        if InspectDataHeader.Get(rec."No.") then begin
                            InspectDataHeader.SetRecFilter();
                            report.Run(50815, true, false, InspectDataHeader);
                        end;
                    end;
                }
            }
        }
    }

    // trigger OnAfterGetRecord();
    // var
    //     salestrip: Record "Sales_Trip_Planner_POC-Log_Shp";
    // begin
    //     // DateVisible := true;
    //     // DateVisible2 := true;
    //     OnAfterGetCurrRecordGET;
    //     OurSpec(Rec);
    //     //  InspectionHdr.SetRange("Spec ID", Rec."Spec ID");
    //     //             InspectionHdr.SetRange("Purch Call-Off Id", Rec."Call-Off No.");
    //     //             InspectionHdr.SetRange("Sales Trip Line no", rec."Line No.");
    //     salestrip.Reset();
    //     salestrip.SetRange("Spec ID", rec."Spec ID");
    //     salestrip.SetRange("Call-Off No.", rec."Purch Call-Off Id");
    //     salestrip.SetRange("Line No.", rec."Sales Trip Line no");
    //     if salestrip.FindFirst() then begin
    //         rec."WB Ticket No" := salestrip."WB Ticket No.";
    //         rec."Vehicle No" := salestrip."Vehicle/Equipment No.";
    //     end;
    // end;

    trigger OnNewRecord(BelowxRec: Boolean);
    begin
        // OnAfterGetCurrRecordGET;
    end;

    trigger OnOpenPage();
    begin
        IF REC.IsEmpty() THEN
            REC.Insert();
        InitializeVariables();
        // OurSpec(Rec);
        IsEditable := true;
        isDispatch := (Rec."Source Type" <> rec."Source Type"::"Out Bound");
        isIncomingAndDispatch := (Rec."Source Type" <> rec."Source Type"::"In Bound") AND (Rec."Source Type" <> rec."Source Type"::"Out Bound");
        // isProductionAndDispatchIncom := (rec."Production Order No" = '') AND (Rec."Sales Order No." = '') and (Rec."Purchase Order No." = '');
        OnlyIncoming := (Rec."Source Type" <> rec."Source Type"::"In Bound")
    end;

    procedure InsertnewMarking()
    var
        MarkingLine: Record "POC Marking Line";
        MarkingLine2: Record "POC Marking Line";

        MarkingLineForDelete: Record "POC Marking Line";
        MarkingLinePOCSales: Record "Marking Line_POC-Sales";
        NextLineNo: Integer;
    begin
        MarkingLine2.Reset();
        MarkingLine2.setrange("Document Type", MarkingLine2."Document Type"::Order);
        MarkingLine2.SetRange("No.", Rec."Sales Order No.");
        if MarkingLine2.FindFirst() then begin
            if Page.RunModal(Page::"POC Marking Line Sheet", MarkingLine2) = Action::LookupOK then Rec."Sales Order No." := MarkingLine2."No."
        end
        else begin
            NextLineNo := 1000;
            MarkingLine.Reset();
            MarkingLine.SetRange("Document Type", MarkingLine."Document Type"::Order);
            MarkingLine.SetRange("No.", Rec."Sales Order No.");
            if MarkingLine.FindLast() then
                NextLineNo := MarkingLine."Line No." + 1000
            else
                NextLineNo := 1000;

            MarkingLinePOCSales.Reset();
            MarkingLinePOCSales.SetRange("Marking No.", Rec."Marking No.");
            if MarkingLinePOCSales.FindSet() then
                repeat
                    MarkingLine.Init();
                    MarkingLine."Document Type" := MarkingLine."Document Type"::Order;
                    MarkingLine."No." := Rec."Sales Order No.";
                    MarkingLine."Line No." := NextLineNo;
                    MarkingLine."Marking No." := Rec."Marking No.";
                    MarkingLine.Detail := MarkingLinePOCSales."Detail";
                    MarkingLine.Value := MarkingLinePOCSales."Detail Value";
                    MarkingLine."User ID" := UserId;
                    MarkingLine.Insert();
                    NextLineNo := NextLineNo + 1000;
                until MarkingLinePOCSales.Next() = 0;
            Commit();
            MarkingLine2.Reset();
            MarkingLine2.SetRange("Document Type", MarkingLine2."Document Type"::Order);
            MarkingLine2.SetRange("No.", Rec."Sales Order No.");
            if MarkingLine2.FindFirst() then begin
                if Page.RunModal(Page::"POC Marking Line Sheet", MarkingLine2) = Action::LookupOK then Rec."Sales Order No." := MarkingLine2."No."
            end
            else
                Message('No Data Found.');
        end;
    end;

    var
        isProductionAndDispatchIncom: Boolean;
        OnlyIncoming: Boolean;
        isIncomingAndDispatch: Boolean;
        isDispatch: Boolean;
        Hide: Boolean;


        IsEditable: Boolean;
        DateVisible2: Boolean;
        DateVisible: boolean;
        Text000: Label 'Actual Values are not entered for %1 lines.\Do You want to release the Document?';
        DataSheetLine: Record "Inspection Datasheet Line";
        PostInspectData: Codeunit "Post-Inspection Data Sheet";
        check: Boolean;
        Text001: Label 'Do you want to release the document?';
        InspectDataSheet: Record "Inspection Datasheet Header";
        Text002: Label 'Do you want to post the Inspection Data Sheets?';

        [InDataSet] //ija(11/7/23)
        LabDespatchOtherCOADataEntryVisible: Boolean;

        ///for reading blob
        WbTicketReferance: Text;
    ///for reading blob
    procedure GetLargeText() NewLargeText: Text
    var
        TypeHelper: Codeunit "Type Helper";
        InStream: InStream;
    begin
        Rec.CalcFields("WB Ticket Referance");
        Rec."WB Ticket Referance".CreateInStream(InStream, TEXTENCODING::UTF8);
        exit(TypeHelper.TryReadAsTextWithSepAndFieldErrMsg(InStream, TypeHelper.LFSeparator(), Rec.FieldName("WB Ticket Referance")));
    end;

    trigger OnAfterGetRecord()
    begin
        WbTicketReferance := GetLargeText();
        // Hide := (Rec."Purchase Order No." <> '');
        // CurrPage.Update();
    end;

    local procedure OnAfterGetCurrRecordGET();
    begin
        xRec := Rec;
        SETRANGE("No.");
    end;

    // local procedure OurSpec(var IDH: Record "Inspection Datasheet Header")
    // var
    //     IDL: Record "Inspection Datasheet Line";
    // begin
    //     IDL.Reset();
    //     IDL.SetRange("Document No.", IDH."No.");
    //     if IDL.FindSet() then
    //         repeat
    //             if (IDL."Actual Value (Num)" <> 0) AND ((IDL."Actual Value (Num)" < IDL."Min. Value (Num)") or (IDL."Actual Value (Num)" > IDL."Max. Value (Num)")) then
    //                 IDL."Our Spec" := true
    //             else
    //                 IDL."Our Spec" := false;
    //             IDL.Modify();
    //         until IDL.Next() = 0;

    // end;

    //ija(11/7/23)
    local procedure InitializeVariables()
    begin
        case Rec."Lab Type" of
            Rec."Lab Type"::" ":
                SetFieldsVisible(false);
            Rec."Lab Type"::"Lab Despatch Data Entry":
                SetFieldsVisible(false);
            Rec."Lab Type"::"Lab Despatch Other COA Data Entry":
                SetFieldsVisible(true);
        end;
    end;

    local procedure SetFieldsVisible(NewLabDespatchOtherCOADataEntryVisible: Boolean)
    begin
        LabDespatchOtherCOADataEntryVisible := NewLabDespatchOtherCOADataEntryVisible;
    end;

    procedure AprovalCheck()
    begin
        rec.Status := rec.Status::"Pending for approval";
    end;

}


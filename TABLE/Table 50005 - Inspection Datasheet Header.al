table 50405 "Inspection Datasheet Header"
{
    Caption = 'Inspection Datasheet Header';
    LookupPageID = "Inspection Data Sheet List";
    DataClassification = CustomerContent;

    fields
    {
        field(1; "No."; Code[20])
        {
            Caption = 'No.';
            // trigger OnValidate()
            // begin
            //     if ("No." <> xRec."No.") OR ("No." = '') then begin
            //         QualitySetup.Get();
            //         QualitySetup.TestField("Inspection Datasheet Nos.");
            //         "No." := NoSeriesMgt.GetNextNo(QualitySetup."Inspection Datasheet Nos.", WORKDATE, true);
            //     end;
            // end;
        }
        field(2; Description; Text[100])
        {
            Caption = 'Description';
        }
        field(3; "Receipt No."; Code[20])
        {
            Caption = 'Receipt No.';
            TableRelation = "Purch. Rcpt. Header"."No.";
        }
        field(44; "Shipment No."; Code[20])
        {
            Caption = 'Shipment No.';
            TableRelation = "Purch. Rcpt. Header"."No.";
        }
        field(4; "Sales Order No."; Code[20])
        {
            Caption = 'Sales Order No.';
            //TMY / AYAN / 200125 / if SO is seleted then validate:sales call off id, marking no
            trigger OnValidate()
            var
                SalesOrderHdr: Record "Sales Header";
                SalesOrderLine: Record "Sales Line";
            begin
                SalesOrderLine.Reset();
                SalesOrderLine.SetRange("Document Type", SalesOrderLine."Document Type"::Order);
                SalesOrderLine.SetRange("Document No.", Rec."Sales Order No.");
                if SalesOrderLine.FindFirst() then begin
                    rec.Validate("Sales Line No", SalesOrderLine."Line No.");
                end;
            end;
        }
        field(5; "Posting Date"; Date)
        {
            Caption = 'Posting Date';
        }
        field(6; "Document Date"; Date)
        {
            Caption = 'Document Date';
        }
        field(7; "Vendor No."; Code[20])
        {
            Caption = 'Vendor No.';
            TableRelation = Vendor."No.";
        }
        field(8; "Vendor Name"; Text[100])
        {
            Caption = 'Vendor Name';
        }
        field(9; "Vendor Name 2"; Text[50])
        {
            Caption = 'Vendor Name 2';
        }
        field(10; Address; Text[100])
        {
            Caption = 'Address';
        }
        field(11; "Address 2"; Text[50])
        {
            Caption = 'Address 2';
        }
        field(12; "Contact Person"; Text[50])
        {
            Caption = 'Contact Person';
        }
        field(13; "Item No."; Code[20])
        {
            Caption = 'Item No.';
            trigger OnValidate()
            var
                RecItem: Record Item;
            begin
                if RecItem.get("Item No.") then begin
                    "Unit of Measure Code" := RecItem."Base Unit of Measure";
                    "Item Description" := RecItem.Description;
                end;
            end;
            //TableRelation = Item;
        }
        field(14; "Item Description"; Text[100])
        {
            Caption = 'Item Description';
        }
        field(15; Quantity; Decimal)
        {
            Caption = 'Quantity';
            DecimalPlaces = 0 : 3;
            trigger OnValidate()
            begin
                "Quantity (Base)" := Quantity;
            end;
        }
        field(16; "Spec ID"; Code[20])
        {
            Caption = 'Spec ID';
            TableRelation = "Specification Header"."Spec ID";
            trigger OnValidate()
            Var
                SpecHeader: Record "Specification Header";
            begin

            end;
        }
        field(17; "No. Series"; Code[20])
        {
            Caption = 'No. Series';
        }
        field(18; "Inspection Group Code"; Code[20])
        {
            Caption = 'Inspection Group Code';
            // TableRelation = "Specification Line"."Inspection Group Code" where("Character Type" = const("Begin"), "Spec ID" = field("Spec ID"));
            // /*  trigger OnValidate()
            //  var
            //      SpecLine: Record "Specification Line";
            //  begin
            //      SpecLine.Reset();
            //      SpecLine.SetRange("Spec ID", "Spec ID");
            //      SpecLine.SetRange("Inspection Group Code", "Inspection Group Code");
            //      if not SpecLine.FindFirst() then
            //          Error('Inspection group Code %1 not found in Specification %2', "Inspection Group Code", "Spec ID");
            //  end; */
        }
        field(19; Status; Option)
        {
            Caption = 'Status';
            OptionCaption = 'Open,Released,Pending for approval';
            OptionMembers = "Open","Released","Pending for approval","Approved","Rejected"; // adarsh 4/4/24
            Editable = false;
        }
        field(20; "Purch. Line No"; Integer)
        {
            Caption = 'Purch. Line No';
        }
        field(45; "Sales Line No"; Integer)
        {
            Caption = 'Sales Line No';
            //TMY / AYAN / 200125 / if SO is seleted then validate:sales call off id, marking no
            TableRelation = "Sales Line"."Line No." where("Document Type" = const(Order), "Document No." = field("Sales Order No."));
            trigger OnValidate()
            var
                SalesOrderHdr: Record "Sales Header";
                SalesOrderLine: Record "Sales Line";
            begin
                SalesOrderLine.Reset();
                SalesOrderLine.SetRange("Document Type", SalesOrderLine."Document Type"::Order);
                SalesOrderLine.SetRange("Document No.", Rec."Sales Order No.");
                SalesOrderLine.SetRange("Line No.", Rec."Sales Line No");
                if SalesOrderLine.FindFirst() then begin
                    rec.Validate("Sales Call-Off ID ", SalesOrderLine."Call-Off No");
                end;
                Rec.Modify();
            end;
        }
        field(21; "Lot No."; Code[20])
        {
            Caption = 'Lot No.';
        }
        field(22; "Created By"; Code[40])
        {
            Caption = 'Created By';
            Description = 'For NAV 7 Size is Increase from 20 to 40';
            TableRelation = User;
        }
        field(23; "Created Date"; Date)
        {
            Caption = 'Created Date';
        }
        field(24; "Created Time"; Time)
        {
            Caption = 'Created Time';
            ObsoleteState = Removed;
        }
        field(25; "Posted Date"; Date)
        {
            Caption = 'Posted Date';
        }
        field(26; "Posted Time"; Time)
        {
            Caption = 'Posted Time';
        }
        field(27; "Posted By"; Code[20])
        {
            Caption = 'Posted By';
            TableRelation = User;
        }
        field(28; "Data Entered By"; Code[20])
        {
            Caption = 'Data Entered By';
            TableRelation = User;
        }
        field(29; "Inspection Receipt No."; Code[20])
        {
            Caption = 'Inspection Receipt No.';
            TableRelation = "Inspection Receipt Header"."No.";
        }
        field(30; Location; Code[20])
        {
            Caption = 'Location';
            TableRelation = Location.Code;
        }
        field(31; "New Location"; Code[20])
        {
            Caption = 'New Location';
            TableRelation = Location;
        }
        field(32; "Rework Level"; Integer)
        {
            Caption = 'Rework Level';
        }
        field(33; "Rework Reference No."; Code[20])
        {
            Caption = 'Rework Reference No.';
            TableRelation = "Inspection Receipt Header"."No.";
        }
        field(34; "Item Ledger Entry No."; Integer)
        {
            Caption = 'Item Ledger Entry No.';
            TableRelation = "Item Ledger Entry";
        }
        field(35; "Item Tracking Exists"; Boolean)
        {
            Caption = 'Item Tracking Exists';
        }
        field(36; "Source Type"; Option)
        {
            Caption = 'Source Type';
            // OptionMembers = "In Bound",WIP,Calibration,"Out Bound";
            OptionMembers = "In Bound",WIP,"Out Bound","Production";
        }
        field(37; "Quality Before Receipt"; Boolean)
        {
            Caption = 'Quality Before Receipt';
            Editable = false;
        }
        field(38; "Purchase Consignment No."; Code[20])
        {
            Caption = 'Purchase Consignment No.';
            Editable = false;
        }
        field(46; "Sales Consignment No."; Code[20])
        {
            Caption = 'Sales Consignment No.';
            Editable = false;
        }
        field(39; "External Document No."; Code[20])
        {
            Caption = 'External Document No.';
        }
        field(40; Comment; Boolean)
        {
            CalcFormula = Exist("Quality Comment Line" WHERE(Type = CONST("Inspection Data Sheets"),
                                                              "No." = FIELD("No.")));
            Caption = 'Comment';
            FieldClass = FlowField;
        }
        field(41; "Unit of Measure Code"; Code[10])
        {
            Caption = 'Unit of Measure Code';
            TableRelation = "Unit of Measure";
        }
        field(42; "Spec Version"; Code[20])
        {
            Caption = 'Spec Version';
            TableRelation = "Specification Version"."Version Code" WHERE("Specification No." = FIELD("Spec ID"));
        }
        field(43; "Qty. per Unit of Measure"; Decimal)
        {
            Caption = 'Qty. per Unit of Measure';
        }
        field(50; "Prod. Order No."; Code[20])
        {
            Caption = 'Prod. Order No.';
            TableRelation = "Production Order"."No." WHERE(Status = FILTER(Released));
        }
        field(51; "Prod. Order Line"; Integer)
        {
            Caption = 'Prod. Order Line';
        }
        field(52; "Routing No."; Code[20])
        {
            Caption = 'Routing No.';
        }
        field(53; "Routing Reference No."; Integer)
        {
            Caption = 'Routing Reference No.';
        }
        field(54; "Operation No."; Code[20])
        {
            Caption = 'Operation No.';
        }
        field(55; "Prod. Description"; Text[30])
        {
            Caption = 'Prod. Description';
        }
        field(56; "Operation Description"; Text[30])
        {
            Caption = 'Operation Description';
        }
        field(57; "Production Batch No."; Code[20])
        {
            Caption = 'Production Batch No.';
        }
        field(58; "Sub Assembly Code"; Code[20])
        {
            Caption = 'Sub Assembly Code';
            TableRelation = "Sub Assembly";
        }
        field(59; "Sub Assembly Description"; Text[30])
        {
            Caption = 'Sub Assembly Description';
        }
        field(60; "In Process"; Boolean)
        {
            Caption = 'In Process';
        }
        field(61; "Base Unit of Measure"; Code[10])
        {
            Caption = 'Base Unit of Measure';
            TableRelation = "Unit of Measure";
        }
        field(62; "Quantity (Base)"; Decimal)
        {
            Caption = 'Quantity (Base)';
            // DecimalPlaces = 0 : 5;
            Editable = false;
        }
        field(63; "Serial No."; Code[20])
        {
            Caption = 'Serial No.';
        }
        field(64; "DC Inbound Ledger Entry"; Integer)
        {
            Caption = 'DC Inbound Ledger Entry';
        }
        field(81; "Customer No."; Code[20])
        {
            Description = 'SROQC1.0';
            Editable = false;
            TableRelation = Customer."No.";
        }
        field(82; "Customer Name"; Text[100])
        {
            Description = 'SROQC1.0';
            Editable = false;
        }
        field(83; "Customer Name 2"; Text[100])
        {
            Description = 'SROQC1.0';
            Editable = false;
        }
        field(84; "Customer Address"; Text[100])
        {
            Description = 'SROQC1.0';
            Editable = false;
        }
        field(85; "Customer Address2"; Text[100])
        {
            Description = 'SROQC1.0';
            Editable = false;
        }
        field(86; "Sales Return Order Line No"; Integer)
        {
            Description = 'SROQC1.0';
            Editable = false;
        }
        field(87; "Sales Return Order No."; Code[20])
        {
            Description = 'SROQC1.0';
            Editable = false;
        }
        field(88; "Posted Sales Return Order  No."; Code[20])
        {
            Description = 'SROQC1.0';
            Editable = false;
        }
        field(100; "Quality Status"; Option)
        {
            Caption = 'Quality Status';
            OptionMembers = Open,Cancel;
        }
        field(101; "Document Type"; Option)
        {
            Description = 'SROQC1.0';
            OptionMembers = Receipt,Production,Transfer,"Item Inspection","Return Order",Rework,"Sample Lot",Shipment;
        }
        field(170; "Hourly Sample"; Boolean)
        {
            Description = 'HOQC1.0';
        }
        field(172; "Created DateTime"; DateTime)
        {
            Description = 'HOQC1.0';
            ObsoleteState = Removed;
        }
        field(50000; "Drawing No."; Code[20])
        {
            TableRelation = Item;
        }
        field(50001; "Sub Operation No."; Code[20])
        {
        }
        field(50002; "Description 2"; Text[100])
        {
        }
        field(50004; "Quantity(Base)"; Decimal)
        {
        }
        field(50007; "Indent No."; Code[20])
        {
            Description = '';
        }
        field(50008; "Indent Line No."; Integer)
        {
            Description = '';
        }
        field(50009; "Production Order No"; Code[20])
        {
            Description = 'Editable=No';
            TableRelation = "Production Order"."No.";
        }
        field(50010; "Dimension Set ID"; Integer)
        {
            Description = 'NAV7';
            TableRelation = "Dimension Set Entry";

            trigger OnLookup();
            begin
                ShowDocDim();
            end;
        }
        field(50011; "Shortcut Dimension 1 Code"; Code[20])
        {
            CaptionClass = '1,2,1';
            CaptionML = ENU = 'Shortcut Dimension 1 Code',
                        ENN = 'Shortcut Dimension 1 Code';
            Description = 'NAV7';
            TableRelation = "Dimension Value".Code WHERE("Global Dimension No." = CONST(1));
        }
        field(50012; "Shortcut Dimension 2 Code"; Code[20])
        {
            CaptionClass = '1,2,2';
            CaptionML = ENU = 'Shortcut Dimension 2 Code',
                        ENN = 'Shortcut Dimension 2 Code';
            Description = 'NAV7';
            TableRelation = "Dimension Value".Code WHERE("Global Dimension No." = CONST(2));
        }

        field(50013; "Lab Type"; Option)
        {
            Caption = 'Lab Type';
            OptionMembers = " ","Lab Despatch Data Entry","Lab Despatch Other COA Data Entry";
        }
        field(50014; "WB Ticket No"; Code[20])
        {
            Caption = 'WB Ticket No';
        }
        field(50015; "Vehicle No"; Code[20])
        {
            Caption = 'Vehicle No';
        }
        field(50016; "Container No"; Code[20])
        {
            Caption = 'Container No';
        }
        field(50017; "Blanket Sales Order No"; Code[20])
        {
            Caption = 'Blanket Sales Order No';
            trigger OnValidate()
            var
                BlanketSalesLine: Record "Sales Line";
                BlanketSalesHdr: Record "Sales Header";
            begin
                BlanketSalesLine.Reset();
                BlanketSalesLine.SetRange("Document Type", BlanketSalesLine."Document Type"::"Blanket Order");
                BlanketSalesLine.SetRange("Document No.", Rec."Blanket Sales Order No");
                if BlanketSalesLine.FindFirst() then begin
                    rec.Validate("Blanket Order Line No", BlanketSalesLine."Line No.");
                end;
            end;
        }
        field(50018; "Isotank No."; code[100])
        {
            Caption = 'Isotank No.';
        }
        field(50019; "Manufacturing Date"; code[100])
        {
            Caption = 'Manufacturing Date';
        }
        field(50020; "Oil Loading Date"; Date)
        {
            Caption = 'Oil Loading Date';
        }
        field(50021; "Re-test Date"; code[100])
        {
            Caption = 'Re-test Date';
        }
        field(50022; "COA Issued"; Boolean)
        {
            Caption = 'COA Issued';
        }
        field(50023; Chemist; Code[400])
        {
            Caption = 'Chemist';
            TableRelation = User."User Security ID";
            trigger OnValidate()
            var
                Users: Record User;
            begin
                Users.Reset();
                Users.SetRange("User Security ID", Chemist);
                if Users.FindFirst() then begin
                    Chemist := Users."User Name";
                end;
            end;
        }
        field(50024; "COA without Spec"; Boolean)
        {
            Caption = 'COA without Spec';
        }
        field(50025; "COA with Test Method"; Boolean)
        {
            Caption = 'COA with Test Method';
        }
        field(50026; "COA without Container No"; Boolean)
        {
            Caption = 'COA without Container No';
        }
        field(50027; "Order No"; Code[20])
        {
            Caption = 'Order No';
        }
        field(50028; "Customer PO No."; Text[35])
        {
            Caption = 'Customer PO No.';
        }
        field(50029; "Approved by"; Code[50])
        {
            Editable = false;
            Caption = 'Approved by';
        }
        field(50030; "Date & Time"; DateTime)
        {
            Editable = false;
            Caption = 'Date & Time';
        }
        field(50031; "Authorised Remark"; Text[100])
        {
            Caption = 'Authorised Remark';
        }
        field(50032; "Approval Status"; Option)
        {

            Editable = false;
            Caption = 'Approval Status';
            OptionMembers = "Open","Approved","Rejected","Pending";
        }
        field(50033; "Order Line"; Text[50])
        {
            Caption = 'Order Line';
        }
        field(50034; "Agreement No"; Code[20])
        {
            Caption = 'Agreement No';
        }
        field(50035; "Vehicle Type"; Code[20])
        {
            Caption = 'Vehicle Type';
        }
        field(50036; "Net Weight"; Code[20])
        {
            Caption = 'Net Weight';
        }
        field(50037; "Vessel Name"; Text[100])
        {
            Caption = 'Vessel Name';
        }
        field(50038; ETD; Date)
        {
            Caption = 'ETD';
        }
        field(50039; "Delivery Date"; Date)
        {
            Caption = 'Delivery Date';
        }
        field(50040; "Delivery Term"; Code[20])
        {
            Caption = 'Delivery Term';
        }
        field(50041; "Delivery Order No"; Code[20])
        {
            Caption = 'Delivery Order No';
        }
        field(50042; Warehouse; Code[20])
        {
            Caption = 'Warehouse';
        }
        field(50043; Tank; Code[20])
        {
            Caption = 'Tank';
        }
        field(50044; "Pack Txt ID"; Code[20])
        {
            Caption = 'Pack Txt ID';
        }
        field(50045; "MarkTxt ID"; Code[20])
        {
            Caption = 'MarkTxt ID';
        }
        field(50046; "Purch Call-Off Id"; Code[20])
        {
            Caption = ' Purchase Call-Off Id';
        }
        field(50089; "Sales Call-Off ID "; Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(50047; "Purch Trip Planner Entry No"; Integer)
        {
            Caption = 'Trip Planner Entry No';
        }
        field(50048; "Purchase Order No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Purchase Order No.';
        }
        field(50049; "Quality Before Shipment"; Boolean)
        {
            Caption = 'Quality Before Shipment';
            Editable = false;
        }
        field(50050; "Batch No."; Text[50])
        {
            DataClassification = ToBeClassified;
            Caption = 'Batch No.';
        }
        field(50051; "QC Type"; Enum "QC Type")
        {
            DataClassification = ToBeClassified;
        }
        field(50052; Plant; Code[10])
        {
            Caption = 'Plant';
            DataClassification = ToBeClassified;
        }
        field(50053; Section; Code[10])
        {
            Caption = 'Section';
            DataClassification = ToBeClassified;
        }
        field(50054; "Inspection Time"; Time)
        {
            Caption = 'Inspection Time';
            DataClassification = ToBeClassified;
        }
        field(50055; "Document Creation Date & Time"; Date)
        {
            Caption = 'Document Creation Date & Time';
            DataClassification = ToBeClassified;
        }
        field(50056; "Transfer Order No."; code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(50057; "Sales Trip Line no"; Integer)
        {
            DataClassification = ToBeClassified;
        }
        field(50058; "Sample"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(50059; "TO Line No."; Integer)
        {
            DataClassification = ToBeClassified;
        }
        field(50060; "Vessel"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(50061; "Vehicle"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(50062; "Expiry Date"; code[100])
        {
            DataClassification = ToBeClassified;
        }
        field(50063; "Container"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(50064; Isotank; boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(50068; "Transfer To Bin No."; code[30])
        {
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(50069; "Transfer To Bin Line No."; Integer)
        {
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(50070; "Document No."; code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(50071; "Line No."; Integer)
        {
            DataClassification = ToBeClassified;
        }
        field(50072; "Batch Quantity"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(50073; "Batch UOM"; code[10])
        {
            DataClassification = ToBeClassified;
        }
        field(50074; "Posted Inspection No."; code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(50075; "Marking No."; code[20])
        {
            DataClassification = ToBeClassified;
            // trigger OnValidate()
            // var
            //     MarkingLine: Record "POC Marking Line";
            //     MarkingLineForDelete: Record "POC Marking Line";
            //     MarkingLinePOCSales: Record "Marking Line_POC-Sales";
            //     NextLineNo: Integer;
            // begin
            //     NextLineNo := 1000;
            //     MarkingLineForDelete.Reset();
            //     MarkingLineForDelete.SetRange("No.", Rec."Sales Order No.");


            //     // Perform deletion
            //     MarkingLineForDelete.DeleteAll(true);
            //     Commit();
            //     MarkingLine.Reset();
            //     MarkingLine.SetRange("Document Type", Rec."Document Type");
            //     MarkingLine.SetRange("No.", Rec."Sales Order No.");
            //     if MarkingLine.FindLast() then
            //         NextLineNo := MarkingLine."Line No." + 1000
            //     else
            //         NextLineNo := 1000;

            //     MarkingLinePOCSales.Reset();
            //     MarkingLinePOCSales.SetRange("Marking No.", Rec."Marking No.");
            //     if MarkingLinePOCSales.FindSet() then
            //         repeat
            //             MarkingLine.Init();
            //             // MarkingLine."Document Type" := Rec."Document Type";
            //             MarkingLine."Document Type" := MarkingLine."Document Type"::Order;
            //             MarkingLine."No." := Rec."Sales Order No.";
            //             MarkingLine."Line No." := NextLineNo;
            //             MarkingLine."Marking No." := Rec."Marking No.";
            //             MarkingLine.Detail := MarkingLinePOCSales."Detail";
            //             MarkingLine.Value := MarkingLinePOCSales."Detail Value";
            //             MarkingLine."User ID" := UserId;
            //             MarkingLine.Insert();
            //             NextLineNo := NextLineNo + 1000;
            //         until MarkingLinePOCSales.Next() = 0;

            // end;
        }
        // field(50078; "Description of Goods"; Blob)
        // {
        //     DataClassification = ToBeClassified;
        // }
        field(50076; "Quantity Loaded"; Decimal)
        {
            DataClassification = ToBeClassified;
            DecimalPlaces = 0 : 5;
        }
        field(50077; "Quantity from WB"; Decimal)
        {
            DataClassification = ToBeClassified;
            DecimalPlaces = 0 : 5;
        }

        //TMY / AYAN / 241224 / adding new header fields
        field(70327; "Feed Tank"; Code[20])
        {
            Caption = 'Feed Tank';
            DataClassification = ToBeClassified;
        }
        field(70328; "Discharge Tank"; Code[20])
        {
            Caption = 'Discharge Tank';
            DataClassification = ToBeClassified;
        }
        field(70329; "Product Code"; Code[20])
        {
            Caption = 'Product Code';
            DataClassification = ToBeClassified;
        }
        field(70330; "Feed"; Code[20])
        {
            Caption = 'Feed';
            DataClassification = ToBeClassified;
        }
        field(70331; "Fraction"; Code[20])
        {
            Caption = 'Fraction';
            DataClassification = ToBeClassified;
        }
        field(70332; "Prod. Date"; Date)
        {
            Caption = 'Prod. Date';

            DataClassification = ToBeClassified;
        }

        // TMY / AYAN / 200125 / adding blanket sales line no
        field(70333; "Blanket Order Line No"; Integer)
        {
            Caption = 'Blanket Line No.';
            DataClassification = ToBeClassified;
            TableRelation = "Sales line"."Line No." where("Document Type" = const("Blanket Order"), "Document No." = field("Blanket Sales Order No"));
            trigger OnValidate()
            var
                BlanketSalesLine: Record "Sales Line";
                BlanketSalesHdr: Record "Sales Header";
                customer: Record Customer;
                SalesOrderLine: Record "Sales Line";
            begin
                BlanketSalesLine.Reset();
                BlanketSalesLine.SetRange("Document Type", BlanketSalesLine."Document Type"::"Blanket Order");
                BlanketSalesLine.SetRange("Document No.", Rec."Blanket Sales Order No");
                BlanketSalesLine.SetRange("Line No.", Rec."Blanket Order Line No");
                if BlanketSalesLine.FindFirst() then begin
                    if BlanketSalesLine.Type = BlanketSalesLine.Type::Item then begin
                        rec.Validate("Item No.", BlanketSalesLine."No.");
                        rec.Validate("Item Description", BlanketSalesLine.Description);
                    end;
                    rec.Validate(Quantity, BlanketSalesLine.Quantity);
                    rec.Validate("Unit of Measure Code", BlanketSalesLine."Unit of Measure Code");
                    rec.Validate("Spec ID", BlanketSalesLine."Spec ID");
                    rec.Validate("Base Unit of Measure", BlanketSalesLine."Base unit of Measure");
                    rec.Validate("Quantity (Base)", BlanketSalesLine."Quantity (Base)");
                    rec.Validate(Location, BlanketSalesLine."Location Code");
                    rec.Validate("Blanket Bin Code", BlanketSalesLine."Bin Code");
                    BlanketSalesHdr.Reset();
                    BlanketSalesHdr.SetRange("Document Type", BlanketSaleshdr."Document Type"::"Blanket Order");
                    BlanketSalesHdr.SetRange("No.", Rec."Blanket Sales Order No");
                    if BlanketSalesHdr.FindFirst() then begin
                        rec.Validate("Marking No.", BlanketSalesHdr."Marking No.");
                        rec.Validate("Customer No.", BlanketSalesLine."Sell-to Customer No.");
                        customer.Reset();
                        customer.SetRange("No.", BlanketSalesLine."Sell-to Customer No.");
                        if customer.FindFirst() then begin
                            rec.Validate("Customer Name", customer.Name);
                            rec.Validate("Customer Name 2", customer."Name 2");
                            rec.Validate("Customer Address", customer.Address);
                            rec.Validate("Customer Address2", customer."Address 2");
                            rec.Validate("Customer PO No.", BlanketSalesHdr."Your Reference");
                        end;
                    end;
                end;
                SalesOrderLine.Reset();
                SalesOrderLine.SetRange("Document Type", SalesOrderLine."Document Type"::Order);
                SalesOrderLine.SetRange("Blanket Order No.", Rec."Blanket Sales Order No");
                if SalesOrderLine.FindFirst() then begin
                    rec.Validate("Sales Order No.", SalesOrderLine."Document No.");
                    rec.Validate("Sales Line No", SalesOrderLine."Line No.");
                end;
                rec.Modify();
            end;
        }
        field(70334; "Blanket Bin Code"; Code[20])
        {
            Caption = 'Blanket Bin Code';
            DataClassification = ToBeClassified;
        }

        ///TMY / AYAN / 220125 / adding a referance for wbTicket No.
        field(70335; "WB Ticket Referance"; Blob)
        {
            Caption = 'WB Ticket Ref.';
            DataClassification = ToBeClassified;
        }
        field(120; "Remark"; Text[600])
        {
            DataClassification = ToBeClassified;
        }
        field(121; "Tanker No."; code[100])
        {
            DataClassification = ToBeClassified;
        }
        field(122; "Mill"; Text[35])
        {
            DataClassification = ToBeClassified;
            Caption = 'Mill';
        }
        field(123; "Sales Trip No."; code[10])
        {
            DataClassification = ToBeClassified;
        }
    }

    keys
    {
        key(Key1; "No.")
        {
            Clustered = true;
        }
        key(Key2; "Rework Level")
        {
        }
        key(Key3; "Purchase Consignment No.")
        {
        }
    }

    fieldgroups
    {
    }

    trigger OnDelete();
    begin
        InspectDataLine.LOCKTABLE;
        InspectDataLine.SETRANGE("Document No.", "No.");
        if InspectDataLine.FIND('-') then
            repeat
                InspectDataLine.DELETE;
            until InspectDataLine.NEXT = 0;

        AddBatch.LockTable();
        // AddBatch.Reset();
        AddBatch.SetRange("Document No.", "No.");
        if AddBatch.find('-') then
            repeat
                AddBatch.Delete()
            until AddBatch.Next() = 0;

    end;

    trigger OnInsert();
    var
        Inspectdataheader: Record "Inspection Datasheet Header";
        QualitySetup: Record "Quality Control Setup";

    begin

        // /*QualitySetup.GET;
        // QualitySetup.TESTFIELD("Inspection Datasheet Nos.");
        // IF "No." = '' THEN BEGIN
        //   NoSeriesMgt.InitSeries(QualitySetup."Inspection Datasheet Nos.",xRec."No. Series",0D,"No.","No. Series");
        // END;
        //  */
        if "No." = '' then
            Chemist := UserId;
        QualitySetup.Get();
        // QualitySetup.TestField("Inspection Datasheet Nos.");
        rec."No." := NoSeriesMgt.GetNextNo(QualitySetup."Inspection Datasheet Nos.", WORKDATE, true);
        rec."Posting Date" := WorkDate();
        rec."Document Date" := WorkDate();
        rec."Created Date" := WorkDate();
        rec."Created By" := UserId;

    end;

    trigger OnModify();
    begin
        // "Data Entered By" := USERID;
    end;

    var
        IsEditable: Boolean;
        AddBatch: Record "Add Batch No Table";
        NoSeriesMgt: Codeunit NoSeriesManagement;
        QualitySetup: Record "Quality Control Setup";
        NoSeries: Record "No. Series";
        InspectDataLine: Record "Inspection Datasheet Line";
        DimMgt: Codeunit DimensionManagement;

    procedure ShowDocDim();
    var
        OldDimSetID: Integer;
        Dim: Code[20];
        Dim2: Code[20];
    begin
        OldDimSetID := "Dimension Set ID";
        "Dimension Set ID" :=
        //   DimMgt.EditDimensionSet2(
        //     "Dimension Set ID", STRSUBSTNO('%1 %2', "Document Type", "No."),
        //     "Shortcut Dimension 1 Code", "Shortcut Dimension 2 Code");
        DimMgt.EditDimensionSet(
            "Dimension Set ID", STRSUBSTNO('%1 %2', "Document Type", "No."),
            "Shortcut Dimension 1 Code", "Shortcut Dimension 2 Code"); //TMY/Samia//160822
        if OldDimSetID <> "Dimension Set ID" then begin
            MODIFY;
        end;
    end;

    procedure ChangeApproval()

    var
        InspDatasheetLine: record "Inspection Datasheet Line";
    begin
        Status := Status::Open;
    end;
}


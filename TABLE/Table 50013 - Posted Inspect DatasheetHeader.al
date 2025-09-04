table 50413 "Posted Inspect DatasheetHeader"
{

    Caption = 'Posted Inspect DatasheetHeader';
    LookupPageID = "Posted Inspect Data Sheet List";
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
            ObsoleteState = Removed;
            ObsoleteReason = 'Not required anymore';
        }
        field(24; "Created Time"; Time)
        {
            Caption = 'Created Time';
            ObsoleteState = Removed;
            ObsoleteReason = 'Not required anymore';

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
            DecimalPlaces = 0 : 5;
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
            trigger OnValidate()
            var
                Cust: Record Customer;
            begin
                if Cust.Get("Customer No.") then begin
                    Cust.TestField("Spec ID");
                    "Spec ID" := Cust."Spec ID";
                    "Customer Name" := Cust.Name;
                end;
            end;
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
        field(50023; Chemist; Code[20])
        {
            Caption = 'Chemist';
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
            OptionMembers = "","Approved","Rejected";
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
            Caption = 'Call-Off Id';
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
        field(50070; "Inspection Data Sheet No."; Code[20])
        {
            Caption = 'Inspection Data Sheet No.';
        }
        field(50075; "Marking No."; code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(50089; "Sales Call-Off ID "; Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(50090; "Quantity Loaded"; Decimal)
        {
            DataClassification = ToBeClassified;
            DecimalPlaces = 0 : 5;
        }
        field(50091; "Quantity from WB"; Decimal)
        {
            DataClassification = ToBeClassified;
            DecimalPlaces = 0 : 5;
        }
        field(50092; "Tanker No."; code[100])
        {
            DataClassification = ToBeClassified;
        }
        field(50093; "Remark"; Text[600])
        {
            DataClassification = ToBeClassified;
        }
        field(50094; MIL; Text[35])
        {
            DataClassification = ToBeClassified;
            Caption = 'Mill';

        }
        field(50095; "Sales Trip No."; code[20])
        {
            DataClassification = ToBeClassified;
        }
        // transfer fileds flowing // tmy adarsh /24-06-25
        field(70335; "WB Ticket Referance"; Blob)
        {
            Caption = 'WB Ticket Ref.';
            DataClassification = ToBeClassified;
        }
        // transfer fileds flowing // tmy adarsh /24-06-25



    }

    keys
    {
        key(Key1; "No.")
        {
        }
        key(Key2; "Rework Level")
        {
        }
        key(Key3; "Source Type", "Item No.")
        {
        }
        key(Key4; "Source Type", "Production Order No", "Item No.")
        {
        }
    }

    fieldgroups
    {
        fieldgroup(DropDown; "No.", "Inspection Data Sheet No.", Description) { }
    }

    trigger OnDelete();
    begin
        PostedInspectDataLine.SETRANGE("Document No.", "No.");
        PostedInspectDataLine.DELETEALL;
    end;

    trigger OnInsert();
    begin
        /*QualitySetup.GET;
        QualitySetup.TESTFIELD("Inspection Datasheet Nos.");
        IF "No." = '' THEN BEGIN
          NoSeriesMgt.InitSeries(QualitySetup."Inspection Datasheet Nos.",xRec."No. Series",0D,"No.","No. Series");
        END;
         */

    end;

    var
        NoSeriesMgt: Codeunit NoSeriesManagement;
        QualitySetup: Record "Quality Control Setup";
        PostedInspectDataLine: Record "Posted Inspect Datasheet Line";
        DimMgt: Codeunit DimensionManagement;

    procedure ShowDocDim();
    var
        OldDimSetID: Integer;
    begin
        OldDimSetID := "Dimension Set ID";
        "Dimension Set ID" :=
        //   DimMgt.EditDimensionSet2(
        //     "Dimension Set ID", STRSUBSTNO('%1 %2', "Document Type", "No."),
        //     "Shortcut Dimension 1 Code", "Shortcut Dimension 2 Code");
        DimMgt.EditDimensionSet(
            "Dimension Set ID", STRSUBSTNO('%1 %2', "Document Type", "No."),
            "Shortcut Dimension 1 Code", "Shortcut Dimension 2 Code"); //TMY/Samia//160822s
        if OldDimSetID <> "Dimension Set ID" then begin
            MODIFY;
        end;
    end;
}


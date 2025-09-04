table 50419 "Inspection Receipt Header"
{

    Caption = 'Inspection Receipt Header';
    DrillDownPageID = "Inspection Receipt List";
    LookupPageID = "Inspection Receipt List";
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Receipt No."; Code[20])
        {
            Caption = 'Receipt No.';
            Editable = false;
            TableRelation = "Purch. Rcpt. Header"."No.";
        }
        field(2; "No."; Code[20])
        {
            Caption = 'No.';
        }
        field(3; "Order No."; Code[20])
        {
            Caption = 'Order No.';
        }
        field(4; "Posting Date"; Date)
        {
            Caption = 'Posting Date';
        }
        field(5; "Document Date"; Date)
        {
            Caption = 'Document Date';
        }
        field(6; "Vendor No."; Code[20])
        {
            Caption = 'Vendor No.';
            Editable = false;
            TableRelation = Vendor."No.";
        }
        field(7; "Vendor Name"; Text[50])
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
            Editable = false;
            TableRelation = Item;
        }
        field(14; "Item Description"; Text[100])
        {
            Caption = 'Item Description';
        }
        field(15; Quantity; Decimal)
        {
            Caption = 'Quantity';
        }
        field(16; "Spec ID"; Code[20])
        {
            Caption = 'Spec ID';
            Editable = false;
            TableRelation = "Specification Header"."Spec ID";
        }
        field(20; "Purch Line No"; Integer)
        {
            Caption = 'Purch Line No';
        }
        field(21; "Return Order Created"; Boolean)
        {
            Caption = 'Return Order Created';
        }
        field(22; Status; Option)
        {
            OptionMembers = "False","True";
            Caption = 'Status';
        }

        field(23; "Lot No."; Code[20])
        {
            Caption = 'Lot No.';
        }
        field(24; "Qty. Accepted"; Decimal)
        {
            Caption = 'Qty. Accepted';
            Editable = false;

            trigger OnValidate();
            begin
                TESTFIELD(Status, Status::"False");
                if Quantity < "Qty. Accepted" + "Qty. Rejected" + "Qty. Rework" + "Qty. Accepted Under Deviation" then
                    ERROR(Text000);
                if ("Item Tracking Exists") and ("Source Type" = "Source Type"::"In Bound") then
                    ERROR(Text001);
            end;
        }
        field(25; "Qty. Rejected"; Decimal)
        {
            Caption = 'Qty. Rejected';
            Editable = false;

            trigger OnValidate();
            begin
                VALIDATE("Qty. Accepted");
            end;
        }
        field(26; "Data Entered By"; Code[20])
        {
            Caption = 'Data Entered By';
        }
        field(27; "Posted By"; Code[40])
        {
            Caption = 'Posted By';
            Description = 'For NAV 7 Size Changes  20 to 40';
        }
        field(28; "Posted Date"; Date)
        {
            Caption = 'Posted Date';
        }
        field(29; "Posted Time"; Time)
        {
            Caption = 'Posted Time';
        }
        field(30; "Location Code"; Code[20])
        {
            Caption = 'Location Code';
            Editable = false;
            TableRelation = Location.Code;
        }
        field(31; "New Location Code"; Code[20])
        {
            Caption = 'New Location Code';
            TableRelation = Location;

            trigger OnValidate();
            begin
                TESTFIELD("Quality Before Receipt", false);
            end;
        }
        field(32; "Qty. Rework"; Decimal)
        {
            Caption = 'Qty. Rework';
            Editable = false;

            trigger OnValidate();
            begin
                VALIDATE("Qty. Accepted");
            end;
        }
        field(33; "Qty. Accepted Under Deviation"; Decimal)
        {
            Caption = 'Qty. Accepted Under Deviation';
            Editable = false;

            trigger OnValidate();
            begin
                VALIDATE("Qty. Accepted");
            end;
        }
        field(34; "Qty. Accepted UD Reason"; Code[20])
        {
            Caption = 'Qty. Accepted UD Reason';
            TableRelation = "Reason Code";

            trigger OnValidate();
            begin
                if ReasonCode.GET("Qty. Accepted UD Reason") then
                    "Reason Description" := ReasonCode.Description;
            end;
        }
        field(35; "Reason Description"; Text[250])
        {
            Caption = 'Reason Description';
        }
        field(36; "Rework Level"; Integer)
        {
            Caption = 'Rework Level';
        }
        field(37; "Rework Reference No."; Code[20])
        {
            Caption = 'Rework Reference No.';
            TableRelation = "Inspection Receipt Header"."No.";
        }
        field(38; "Rework Inspect DS Created"; Boolean)
        {
            Caption = 'Rework Inspect DS Created';
        }
        field(39; "Last Rework Level"; Integer)
        {
            Caption = 'Last Rework Level';
        }
        field(40; "Item Ledger Entry No."; Integer)
        {
            Caption = 'Item Ledger Entry No.';
            TableRelation = "Item Ledger Entry";
        }
        field(41; "Item Tracking Exists"; Boolean)
        {
            Caption = 'Item Tracking Exists';
        }
        field(42; "Source Type"; Option)
        {
            Caption = 'Source Type';
            OptionMembers = "In Bound",WIP,Calibration,"Out Bound";
        }
        field(43; "Quality Before Receipt"; Boolean)
        {
            Caption = 'Quality Before Receipt';
            Editable = false;
        }
        field(44; "Purchase Consignment"; Code[20])
        {
            Caption = 'Purchase Consignment';
            Editable = false;
        }
        field(19; "Sales Consignment"; Code[20])
        {
            Caption = 'Sales Consignment';
            Editable = false;
        }
        field(45; "External Document No."; Code[20])
        {
            Caption = 'External Document No.';
        }
        field(46; Comment; Boolean)
        {
            CalcFormula = Exist("Quality Comment Line" WHERE(Type = CONST("Inspection Receipt"),
                                                              "No." = FIELD("No.")));
            Caption = 'Comment';
            FieldClass = FlowField;
        }
        field(47; "Unit of Measure Code"; Code[10])
        {
            Caption = 'Unit of Measure Code';
            Editable = false;
            TableRelation = "Unit of Measure";
        }
        field(48; "Spec Version"; Code[20])
        {
            Caption = 'Spec Version';
            Editable = false;
            TableRelation = "Specification Version"."Version Code" WHERE("Specification No." = FIELD("Spec ID"));
        }
        field(49; "Qty. per Unit of Measure"; Decimal)
        {
            Caption = 'Qty. per Unit of Measure';
        }
        field(50; "Prod. Order No."; Code[20])
        {
            Caption = 'Prod. Order No.';
            Editable = false;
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
            Editable = false;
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
        field(61; "Rework Completed"; Boolean)
        {
            Caption = 'Rework Completed';
        }
        field(70; "Nature Of Rejection"; Text[30])
        {
            Caption = 'Nature Of Rejection';
        }
        field(71; "Qty. to Vendor(Rejected)"; Decimal)
        {
            Caption = 'Qty. to Vendor(Rejected)';

            trigger OnValidate();
            begin
                if ("Source Type" = "Source Type"::"In Bound") and (not "Quality Before Receipt") then
                    TESTFIELD("Quality Before Receipt", true);

                if ("Qty. sent to Vendor(Rejected)" + "Qty. to Vendor(Rejected)") > "Qty. Rejected" then
                    ERROR(Text002);
            end;
        }
        field(72; "Qty. sent to Vendor(Rejected)"; Decimal)
        {
            Caption = 'Qty. sent to Vendor(Rejected)';
            Editable = false;
        }
        field(73; "Qty. to Vendor(Rework)"; Decimal)
        {
            Caption = 'Qty. to Vendor(Rework)';
            Editable = true;
            MinValue = 0;

            trigger OnValidate();
            begin
                if ("Qty. sent to Vendor(Rework)" + "Qty. to Vendor(Rework)") > "Qty. Rework" then
                    ERROR(Text003);
            end;
        }
        field(74; "Qty. sent to Vendor(Rework)"; Decimal)
        {
            Caption = 'Qty. sent to Vendor(Rework)';
            Editable = true;
            MinValue = 0;
        }
        field(75; "Qty. to Receive(Rework)"; Decimal)
        {
            Caption = 'Qty. to Receive(Rework)';

            trigger OnValidate();
            begin
                if ("Qty. to Receive(Rework)" + "Qty. Received(Rework)") > "Qty. sent to Vendor(Rework)" then
                    ERROR(Text004);
            end;
        }
        field(76; "Qty. Received(Rework)"; Decimal)
        {
            Caption = 'Qty. Received(Rework)';
            Editable = false;
        }
        field(77; "Base Unit of Measure"; Code[10])
        {
            Caption = 'Base Unit of Measure';
            TableRelation = "Unit of Measure";
        }
        field(78; "Quantity(Base)"; Decimal)
        {
            Caption = 'Quantity(Base)';
            DecimalPlaces = 0 : 9;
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
        field(90; "Created Date"; Date)
        {
            Caption = 'Created Date';
        }
        field(91; "Rework Reference Document No."; Integer)
        {
            Caption = 'Rework Reference Document No.';
            TableRelation = "Delivery/Receipt Entry"."Entry No." WHERE("Document No." = FIELD("No."),
                                                                        Open = CONST(true));
        }
        field(92; "Serial No."; Code[20])
        {
            Caption = 'Serial No.';
        }
        field(93; "DC Inbound Ledger Entry."; Integer)
        {
            Caption = 'DC Inbound Ledger Entry.';
        }
        field(100; "Quality Status"; Option)
        {
            Description = 'QC1.2';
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
            Editable = false;
        }
        field(172; "Created DateTime"; DateTime)
        {
            Description = 'HOQC1.0';
        }
        field(173; "Output Posted"; Boolean)
        {
            Description = 'HOQC1.0';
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
        field(8; "Shipment No."; Code[20])
        {
            Caption = 'Shipment No.';
            Editable = false;
            TableRelation = "Sales Shipment Header"."No.";
        }
        field(17; "Sales Line No"; Integer)
        {
            Caption = 'Sales Line No';
        }
        field(18; "DC Outbound Ledger Entry."; Integer)
        {
            Caption = 'DC Outbound Ledger Entry.';
        }
        field(50062; "Quality Before Shipment"; Boolean)
        {
            Caption = 'Quality Before Shipment';
            DataClassification = ToBeClassified;
        }
    }

    keys
    {
        key(Key1; "No.")
        {
        }
        key(Key2; "Item No.")
        {
        }
        key(Key3; "Vendor No.")
        {
        }
        key(Key4; "Receipt No.", "Item No.")
        {
        }
        key(Key24; "Shipment No.", "Item No.")
        {
        }
        key(Key5; "Vendor No.", "Item No.")
        {
        }
        key(Key6; "Item No.", "Vendor No.")
        {
        }
        key(Key7; "Order No.", "Purch Line No", "Qty. Accepted", "Qty. Rejected")
        {
            SumIndexFields = "Qty. Accepted", "Qty. Rejected", "Qty. Accepted Under Deviation", "Qty. Rework";
        }
        key(Key27; "Order No.", "Sales Line No", "Qty. Accepted", "Qty. Rejected")
        {
            SumIndexFields = "Qty. Accepted", "Qty. Rejected", "Qty. Accepted Under Deviation", "Qty. Rework";
        }
        key(Key8; "Rework Level")
        {
        }
        key(Key9; "Vendor No.", "Item No.", "Rework Level", Status, "Posting Date")
        {
            SumIndexFields = Quantity, "Qty. Accepted", "Qty. Rejected", "Qty. Accepted Under Deviation", "Qty. Rework";
        }
        key(Key10; "Document Date", "Source Type", "Vendor No.", "Prod. Order No.")
        {
        }
        key(Key11; "Item No.", "Quality Before Receipt", "Source Type", Status)
        {
            SumIndexFields = Quantity;
        }
        key(Key12; "Item No.", "Source Type", "Quality Before Receipt", Status)
        {
            SumIndexFields = Quantity;
        }
        key(Key13; "Order No.", "Purch Line No")
        {
        }
        key(Key23; "Order No.", "Sales Line No")
        {
        }
        key(Key14; "Source Type", "Item No.", Status)
        {
        }
        key(Key15; "Prod. Order No.", "Prod. Order Line")
        {
        }
        key(Key16; Status)
        {
        }
    }

    fieldgroups
    {
    }

    var
        Text000: Label 'Total Quantity should not be more than Quantity Received.';
        ReasonCode: Record "Reason Code";
        Text001: Label 'Item Tracking lines exists.';
        Text002: Label 'Rejected Quantity returns should not be more than Quantity Rejected.';
        Text003: Label 'Quantity sending to rework should not be more than Quantity Rework.';
        Text004: Label 'Quantity To receive should not be more than Quantity Sent To Rework.';
        InspectJnlLine: Codeunit "Inspection Jnl.-Post Line";
        IRAcceptanceLevels: Page "Inspect. Rcpt. Accept Levels";
        DimMgt: Codeunit DimensionManagement;

    procedure ShowItemTrackingLines();
    var
        PurchLine: Record "Purchase Line";
        ProdOrderLine: Record "Prod. Order Line";
        InspectJnlLine: Codeunit "Inspection Jnl.-Post Line";
    begin
        //Hot Fix 1.0
        //InspectJnlLine.CallPostedItemTrackingForm(DATABASE::"Purch. Rcpt. Line",0,"Receipt No.",'',0,"Purch Line No",Rec);
        if "Source Type" = "Source Type"::"In Bound" then begin
            if not "Quality Before Receipt" then
                //SOQC1.0
                if not ("Posted Sales Return Order  No." <> '') and ("Item Tracking Exists") then  //SROQC1.0
                    InspectJnlLine.CallPostedItemTrackingForm(DATABASE::"Purch. Rcpt. Line", 0, "Receipt No.", '', 0, "Purch Line No", Rec)
                else
                    InspectJnlLine.CallPostedItemTrackingFormRO(DATABASE::"Return Receipt Line", 0,
                    "Posted Sales Return Order  No.", '', 0, "Sales Return Order Line No", Rec)
            else begin
                PurchLine.GET(PurchLine."Document Type"::Order, "Order No.", "Purch Line No");
                PurchLine.OpenItemTrackingLines;
            end;
        end else begin
            TESTFIELD("In Process", false);
            ProdOrderLine.SETRANGE("Prod. Order No.", "Prod. Order No.");
            ProdOrderLine.SETRANGE("Line No.", "Prod. Order Line");
            ProdOrderLine.SETRANGE("Item No.", "Item No.");
            if ProdOrderLine.FIND('-') then
                ProdOrderLine.OpenItemTrackingLines;
        end;
        //Hot Fix 1.0
    end;

    procedure QualityAcceptanceLevels(QualityType: Option Accepted,"Accepted Under Deviation",Rework,Rejected);
    var
        InspectRcptAcptLevels: Record "IR Acceptance Levels";
    begin
        CLEAR(IRAcceptanceLevels);
        IRAcceptanceLevels.GetIRNumber("No.", Quantity, QualityType);
        IRAcceptanceLevels.RUNMODAL;
        InspectRcptAcptLevels.SETRANGE("Inspection Receipt No.", "No.");
        InspectRcptAcptLevels.SETRANGE("Quality Type", QualityType);
        if not "Item Tracking Exists" then begin
            case QualityType of
                QualityType::Accepted:
                    begin
                        "Qty. Accepted" := 0;
                        if InspectRcptAcptLevels.FIND('-') then
                            repeat
                                "Qty. Accepted" := "Qty. Accepted" + InspectRcptAcptLevels.Quantity;
                            until InspectRcptAcptLevels.NEXT = 0;
                    end;
                QualityType::"Accepted Under Deviation":
                    begin
                        "Qty. Accepted Under Deviation" := 0;
                        if InspectRcptAcptLevels.FIND('-') then
                            repeat
                                "Qty. Accepted Under Deviation" := "Qty. Accepted Under Deviation" + InspectRcptAcptLevels.Quantity;
                            until InspectRcptAcptLevels.NEXT = 0;
                    end;
                QualityType::Rework:
                    begin
                        "Qty. Rework" := 0;
                        if InspectRcptAcptLevels.FIND('-') then
                            repeat
                                "Qty. Rework" := "Qty. Rework" + InspectRcptAcptLevels.Quantity;
                            until InspectRcptAcptLevels.NEXT = 0;
                    end;
                QualityType::Rejected:
                    begin
                        "Qty. Rejected" := 0;
                        if InspectRcptAcptLevels.FIND('-') then
                            repeat
                                "Qty. Rejected" := "Qty. Rejected" + InspectRcptAcptLevels.Quantity;
                            until InspectRcptAcptLevels.NEXT = 0;
                    end;
            end;
        end;
    end;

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
            "Shortcut Dimension 1 Code", "Shortcut Dimension 2 Code"); //TMY/Samia//160822
        if OldDimSetID <> "Dimension Set ID" then begin
            MODIFY;
        end;
    end;
}


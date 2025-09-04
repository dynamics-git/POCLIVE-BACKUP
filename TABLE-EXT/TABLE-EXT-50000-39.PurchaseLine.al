tableextension 50400 PurchaseLine extends "Purchase Line"
{
    fields
    {
        field(60000; "PR No."; Code[20])
        {
            Caption = 'PR No.';
            DataClassification = CustomerContent;
        }
        field(60001; "PR Line No."; Integer)
        {
            Caption = 'PR Line No.';
            DataClassification = CustomerContent;
        }
        field(60002; "Select Quote"; Boolean)
        {
            Caption = 'Select This Quote';
            DataClassification = CustomerContent;
        }
        field(60003; "Buy-from Vendor Name"; Text[100])
        {
            Caption = 'Vendor Name';
            DataClassification = CustomerContent;
        }
        field(60004; "Quote No."; Code[20])
        {
            DataClassification = CustomerContent;
        }
        field(60005; "Submitted for order"; Boolean)
        {
            Caption = 'Submitted For Order';
            DataClassification = CustomerContent;
        }
        //TMY/Samia//241123//POC Bug Tracking-v1.0
        field(60006; "Spec Info"; Text[2048])
        {
            Caption = 'Spec Info';

        }

        //TMY/Samia//110124 //Need to keep the ID same in archive and posted table
        field(60007; Comment; Text[300])
        {
            Caption = 'Comment';
            DataClassification = ToBeClassified;
        }
        field(60008; "Reference 1"; Text[300])
        {
            Caption = 'CUS/SUPP';
            DataClassification = ToBeClassified;
        }
        field(60009; "Reference 2"; Text[300])
        {
            Caption = 'SKU/ITEM';
            DataClassification = ToBeClassified;
        }
        field(60010; "Reference 3"; Text[300])
        {
            Caption = 'EVC';
            DataClassification = ToBeClassified;
        }
        field(60011; "Requisition Date"; date)
        {
            DataClassification = ToBeClassified;
        }

        modify("No.")
        {
            trigger OnAfterValidate()
            var
                ItemRec: record Item;
            begin
                UpdateQualityPurchLines();

                //TMY / AYAN / 250225 / adding new fields oil type
                if (Rec.Type = rec.Type::Item) or (Rec.Type = Rec.Type::"Charge (Item)") then begin
                    ItemRec.Reset();
                    ItemRec.SetRange(ItemRec."No.", Rec."No.");
                    if ItemRec.FindFirst then begin

                        Rec."Oil Type" := ItemRec."Oil Type";
                        // Rec.Modify();
                    end;

                end;
            end;
        }
        modify(Quantity)
        {
            trigger OnAfterValidate()
            begin
                UpdateQualityPurchLines();
            end;
        }
        field(27003100; "Spec ID"; Code[20]) { DataClassification = CustomerContent; Description = 'QC1.00'; TableRelation = "Specification Header"; }
        field(27003101; "Quantity Accepted"; Decimal)
        {
            Description = 'QC1.00';
            Editable = false;
            FieldClass = FlowField;
            CalcFormula = Sum("Quality Ledger Entry".Quantity WHERE("Order No." = FIELD("Document No."), "Order Line No." = FIELD("Line No."), "Entry Type" = FILTER(Accepted)));
        }
        field(27003102; "Quantity Rework"; Decimal)
        {
            Description = 'QC1.00';
            Editable = false;
            FieldClass = FlowField;
            CalcFormula = Sum("Quality Ledger Entry"."Remaining Quantity" WHERE("Order No." = FIELD("Document No."), "Order Line No." = FIELD("Line No."), "Entry Type" = FILTER(Rework), Open = CONST(true)));
        }
        field(27003103; "QC Enabled"; Boolean)
        {
            Description = 'QC1.00';
            DataClassification = CustomerContent;
            trigger OnValidate()
            begin
                TestStatusOpen;
                TESTFIELD(Type, Type::Item);
                IF "QC Enabled" THEN
                    TESTFIELD("Spec ID");
                IF NOT "QC Enabled" THEN
                    IF "Quality Before Receipt" THEN
                        VALIDATE("Quality Before Receipt", FALSE);
            end;
        }
        field(27003104; "Quantity Rejected"; Decimal)
        {
            Description = 'QC1.00';
            Editable = false;
            FieldClass = FlowField;
            CalcFormula = Sum("Quality Ledger Entry".Quantity WHERE("Order No." = FIELD("Document No."), "Order Line No." = FIELD("Line No."), "Entry Type" = FILTER(Reject)));
        }
        field(27003105; "Quality Before Receipt"; Boolean)
        {
            Description = 'QC1.00';
            DataClassification = CustomerContent;
            trigger OnValidate()
            begin
                TestStatusOpen;
                TESTFIELD(Type, Type::Item);
                IF "Quantity Received" <> 0 THEN
                    FIELDERROR("Quantity Received", Text33000250);
                IF "Qty. Sent to Quality" <> 0 THEN
                    FIELDERROR("Qty. Sent to Quality", Text33000250);
                "Qty. Sending to Quality" := 0;
                IF "Quality Before Receipt" THEN BEGIN
                    GetQCSetup;
                    QualityCtrlSetup.TESTFIELD("Quality Before Receipt", TRUE);
                    TESTFIELD("QC Enabled", TRUE);
                END;
            end;
        }
        field(27003106; "Qty. Sending to Quality"; Decimal)
        {
            Description = 'QC1.00';
            DataClassification = CustomerContent;
            MinValue = 0;
        }
        field(27003107; "Qty. Sent to Quality"; Decimal)
        {
            Description = 'QC1.00';
            DataClassification = CustomerContent;
            Editable = false;
        }
        field(27003108; "Qty. Sending to Quality(R)"; Decimal)
        {
            Description = 'QC1.00';
            DataClassification = CustomerContent;
            MinValue = 0;
        }
        field(27003109; "Spec Version"; Code[20])
        {
            Description = 'QC1.00';
            DataClassification = CustomerContent;
            TableRelation = "Specification Version"."Version Code" WHERE("Specification No." = FIELD("Spec ID"));
        }
        field(50700; "Specification ID"; Code[20])
        {
            Caption = 'Specification ID';
            DataClassification = CustomerContent;
        }
        field(50701; "Call-off Created"; Boolean)
        {
            Caption = 'Call-off Created';
            DataClassification = CustomerContent;
            Editable = false;
        }
        field(50702; "Call-off No"; Code[20])
        {
            Caption = 'Call-off No';
            DataClassification = CustomerContent;
            Editable = false;
        }
        // TMY /Adarsh/3-5-24
        field(50713; "Delivery No."; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(50714; "WB Ticket No."; code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(50715; "Vehicle/Equipment No."; Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(50716; "Qty from WB"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        // TMY /Adarsh/3-5-24


        //TMY ADARSH/12-6-24

        field(50717; "Delivery Date To"; Date)
        {
            DataClassification = ToBeClassified;
        }

        //TMY ADARSH/12-6-24

        // TMY adarsh 22-06-24

        field(50718; "Expected Date"; Date)
        {
            DataClassification = ToBeClassified;
        }
        // TMY adarsh 22-06-24

        field(50719; "Spec Visible?"; Boolean)
        {
            DataClassification = ToBeClassified;
        }

        field(50720; "PACKED ITEM"; code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(50721; "Base unit of Measure"; code[10])
        {
            DataClassification = ToBeClassified;
        }
        field(50722; "Product Net Weight"; Decimal)
        {
            DataClassification = ToBeClassified;
            DecimalPlaces = 0 : 5;
        }
        field(50723; "Product Gross Weight"; Decimal)
        {
            DataClassification = ToBeClassified;
            DecimalPlaces = 0 : 5;
        }
        field(50724; "Flexibag Tare Weight"; Decimal)
        {
            DataClassification = ToBeClassified;
            DecimalPlaces = 0 : 5;
        }
        field(50725; "POC UOM"; code[10])
        {
            DataClassification = ToBeClassified;
        }
        //  field(95; "Trans Type"; Option)
        // {
        //     DataClassification = ToBeClassified;
        //     OptionMembers = "25"
        // }
        // tmy adarsh // 23-1-24

        field(50726; "Closed"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        // tmy adarsh // 23-1-24


        //TMY / AYAN / 250225 / adding new fields oil type
        field(60120; "Oil Type"; Option)
        {
            DataClassification = ToBeClassified;
            Caption = 'Oil Type';
            OptionMembers = CPO,CPKO,"CPO BASE","CPKO BASE","MIX CPO/CPKO";
        }
        field(60124; "Detailed Description"; Text[2048])
        {
            DataClassification = ToBeClassified;

        }
        field(50711; "Order Type"; Option)
        {
            Caption = 'Order Type';
            DataClassification = CustomerContent;
            OptionMembers = "General","Oil","TOLL";
            // NotBlank = true;
        }


    }

    procedure UpdateQualityPurchLines()
    var
        SpecHeader: Record "Specification Header";
        ActiveVersionCode: Code[20];
        recItem: Record Item;
        QCSetup: Record "Inventory Setup";
    begin
        QCSetup.Get();
        if not QCSetup."Activate QC" then
            exit;
        if Rec.Type <> Rec.Type::Item then
            exit;
        recItem.get("No.");
        "Spec ID" := VendorQualityApprovalSpecId;
        IF "Spec ID" = '' THEN BEGIN
            "Spec ID" := recItem."Spec ID";
            IF "Spec ID" <> '' THEN
                "Spec Version" := SpecHeader.GetSpecVersion("Spec ID", WORKDATE, TRUE);
        END;
        "QC Enabled" := recItem."QC Enabled";
        GetQCSetup;
        IF (QualityCtrlSetup."Quality Before Receipt") AND (recItem."QC Enabled") THEN
            "Quality Before Receipt" := TRUE;
    end;

    procedure CreateInspectionDataSheets(DocNo: Code[20])
    var
        InspectDataSheets: Codeunit "Inspection Data Sheets";
        PurchHeader: Record "Purchase Header";
        WhseRcptLine: Record "Warehouse Receipt Line";
    begin
        //PurchHeader.GET(PurchHeader."Document Type"::Order, "Document No.");
        //PurchHeader.GET(PurchHeader."Document Type"::Order, DocNo);
        PurchHeader.GET(PurchHeader."Document Type"::Order, Rec."Document No.");
        PurchHeader.TESTFIELD(Status, PurchHeader.Status::Released);
        TESTFIELD("Quality Before Receipt", TRUE);
        TESTFIELD("Qty. Sending to Quality");

        WhseRcptLine.SETRANGE("Source Type", 39);
        WhseRcptLine.SETRANGE("Source Subtype", 1);
        WhseRcptLine.SETRANGE("Source Document", WhseRcptLine."Source Document"::"Purchase Order");
        WhseRcptLine.SETRANGE("Source No.", "Document No.");
        WhseRcptLine.SETRANGE("Source Line No.", "Line No.");
        IF WhseRcptLine.FIND('-') THEN
            ERROR(Text33000251);

        InspectDataSheets.CreatePurLineInspectDataSheet(PurchHeader, Rec);
    end;

    procedure ShowDataSheets()
    var
        InspectDataSheet: Record "Inspection Datasheet Header";
    begin
        InspectDataSheet.SETRANGE("Sales Order No.", "Document No.");
        InspectDataSheet.SETRANGE("Purch. Line No", "Line No.");
        InspectDataSheet.SETRANGE("Source Type", InspectDataSheet."Source Type"::"In Bound");
        PAGE.RUN(PAGE::"Inspection Data Sheet List", InspectDataSheet);
    end;

    procedure ShowPostDataSheets()
    var
        PostInspectDataSheet: Record "Posted Inspect DatasheetHeader";
    begin
        PostInspectDataSheet.SETRANGE("Order No", "Document No.");
        PostInspectDataSheet.SETRANGE("Purch. Line No", "Line No.");
        PostInspectDataSheet.SETRANGE("Source Type", PostInspectDataSheet."Source Type"::"In Bound");
        PAGE.RUN(PAGE::"Posted Inspect Data Sheet List", PostInspectDataSheet);
    end;

    procedure ShowInspectReceipt()
    var
        InspectionReceipt: Record "Inspection Receipt Header";
    begin
        InspectionReceipt.SETRANGE("Order No.", "Document No.");
        InspectionReceipt.SETRANGE("Purch Line No", "Line No.");
        InspectionReceipt.SETRANGE("Source Type", InspectionReceipt."Source Type"::"In Bound");
        InspectionReceipt.SETRANGE(Status, InspectionReceipt.Status::"False");
        PAGE.RUN(PAGE::"Inspection Receipt List", InspectionReceipt);

    end;

    procedure ShowPostInspectReceipt()
    var
        InspectionReceipt: Record "Inspection Receipt Header";
    begin
        InspectionReceipt.SETRANGE("Order No.", "Document No.");
        InspectionReceipt.SETRANGE("Purch Line No", "Line No.");
        InspectionReceipt.SETRANGE("Source Type", InspectionReceipt."Source Type"::"In Bound");
        InspectionReceipt.SETRANGE(Status, InspectionReceipt.Status::"True");
        PAGE.RUN(PAGE::"Posted Inspect. Receipt List", InspectionReceipt);
    end;

    procedure GetQCSetup()
    begin
        IF NOT QCSetupRead THEN
            QualityCtrlSetup.GET;
        QCSetupRead := TRUE;
    end;

    procedure VendorQualityApprovalSpecId(): Code[20]
    var
        VendorItemQA: Record "Vendor Item Quality Approval";
        PurchHeader: Record "Purchase Header";
        PostingDate: Date;
    begin
        VendorItemQA.SETRANGE("Vendor No.", "Buy-from Vendor No.");
        VendorItemQA.SETRANGE("Item No.", "No.");
        IF VendorItemQA.FIND('-') THEN BEGIN
            PurchHeader.GET(PurchHeader."Document Type"::Order, "Document No.");
            PostingDate := PurchHeader."Posting Date";
            REPEAT
                IF (PostingDate > VendorItemQA."Starting Date") AND (PostingDate < VendorItemQA."Ending Date") THEN
                    EXIT(VendorItemQA."Spec ID");
            UNTIL VendorItemQA.NEXT = 0;
        end;
    END;

    // procedure SetFieldsVisible(SpecVisible: Boolean)
    // purchHeader: Record "Purchase Header";
    // begin
    //     purchHeader.Reset();
    //     purchHeader.SetRange("Document Type", "Document Type");
    //     purchHeader.SetRange("No.", "Document No.");
    //     if purchHeader.FindFirst() then
    //         if purchHeader."Order Type" = purchHeader."Order Type"::Oil then
    //             SpecVisible := false
    //         else
    //             SpecVisible := True;

    //     SpecInoVisible := SpecVisible;
    //     rec."Spec Visible?" := SpecVisible;
    //     rec.Modify();

    // end;

    var
        SpecInoVisible: Boolean;
        QualityCtrlSetup: Record "Quality Control Setup";
        QCSetupRead: Boolean;
        Text33000250: Label 'Should be 0.';
        Text33000251: Label 'You can not create Inspection Data Sheets when Warehouse Receipt line exists.';
        CommentLbl: Label 'Comment';
        LineDiscountPctErr: Label 'The value in the Line Discount % field must be between 0 and 100.';
}
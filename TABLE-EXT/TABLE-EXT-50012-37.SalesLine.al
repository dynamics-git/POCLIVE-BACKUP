tableextension 50412 SalesLine extends "Sales Line"
{
    fields
    {
        field(50001; "Lot No"; Code[20])
        {
            Caption = 'Lot No';
            DataClassification = CustomerContent;
        }
        field(50002; "Destination"; Text[20])
        {
            Caption = 'Destination';
            DataClassification = CustomerContent;
        }
        field(50023; "Freight"; Decimal) //ask : for text length, is flowfield from sales header?
        {
            Caption = 'Freight';
            DataClassification = CustomerContent;
        }
        field(50004; "Equipment"; code[20]) //ask : for text length
        {
            Caption = 'Equipment';
            DataClassification = CustomerContent;
            // TableRelation = "Equipment Type_POC-Log_Shp";
            // OptionMembers = " ","Isotank","Flexitank","Container","Chartered Lorry","Lorry","Tanker","Flexibags";

        }
        field(50005; "Call-Off Created"; Boolean)
        {
            Caption = 'Call-Off Created';
            DataClassification = CustomerContent;
            Editable = false;
        }
        field(50006; "Call-Off No"; Code[20])
        {
            Caption = 'Call-Off No';
            DataClassification = CustomerContent;
            Editable = false;
        }
        field(50007; "Other Comment"; Text[100])
        {
            Caption = 'Other Comment';
            DataClassification = CustomerContent;
        }
        //TMY/Samia//051023
        field(50008; "Tariff No./HS Code"; Code[20])
        {
            Caption = 'Tariff No./HS Code';
            DataClassification = ToBeClassified;
        }

        //TMY/Samia//110124 //Need to keep the ID same in archive and posted table
        field(50009; Comment; Text[300])
        {
            Caption = 'Comment';
            DataClassification = ToBeClassified;
        }
        //
        field(27003100; "Spec ID"; Code[20])
        {
            DataClassification = CustomerContent;
            Description = 'QC1.00';
            TableRelation = "Specification Header";
        }
        field(27003101; "Quantity Accepted"; Decimal)
        {
            Description = 'QC1.00';
            FieldClass = FlowField;
            CalcFormula = Sum("Quality Ledger Entry".Quantity WHERE("Order No." = FIELD("Document No."), "Sales Line No" = FIELD("Line No."), "Entry Type" = FILTER(Accepted)));
            BlankZero = true;
            Editable = false;
        }
        field(27003102; "Quantity Rework"; Decimal)
        {
            Description = 'QC1.00';
            FieldClass = FlowField;
            CalcFormula = Sum("Quality Ledger Entry"."Remaining Quantity" WHERE("Order No." = FIELD("Document No."), "Sales Line No" = FIELD("Line No."), "Entry Type" = FILTER(Rework)));
            BlankZero = true;
            Editable = false;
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
            FieldClass = FlowField;
            CalcFormula = Sum("Quality Ledger Entry".Quantity WHERE("Order No." = FIELD("Document No."), "Sales Line No" = FIELD("Line No."), "Entry Type" = FILTER(Reject)));
            BlankZero = true;
            Editable = false;
        }
        field(27003105; "Quality Before Receipt"; Boolean)
        {
            Description = 'QC1.00';
            DataClassification = CustomerContent;
            trigger OnValidate()
            begin
                TestStatusOpen;
                TESTFIELD(Type, Type::Item);
                IF "Qty. to Ship" <> 0 THEN
                    FIELDERROR("Qty. to Ship", 'should be 0');
                IF "Qty. Sent To Quality" <> 0 THEN
                    FIELDERROR("Qty. Sent To Quality", 'should be 0');
                "Qty. Sending To Quality" := 0;
                IF "Quality Before Receipt" THEN BEGIN
                    GetQCSetup;
                    QualityCtrlSetup.TESTFIELD("Quality Before Receipt", TRUE);
                    TESTFIELD("QC Enabled", TRUE);
                END;
            end;
        }
        field(27003106; "Qty. Sending To Quality"; Decimal)
        {
            Description = 'QC1.00';
            DataClassification = CustomerContent;
            BlankZero = true;
            MinValue = 0;
        }
        field(27003107; "Qty. Sent To Quality"; Decimal)
        {
            Description = 'QC1.00';
            DataClassification = CustomerContent;
            BlankZero = true;
            MinValue = 0;
            Editable = false;
        }
        field(27003108; "Qty. Sending To Quality(R)"; Decimal)
        {
            Description = 'QC1.00';
            DataClassification = CustomerContent;
            BlankZero = true;
            MinValue = 0;
        }
        field(27003109; "Spec Version"; Code[20])
        {
            Description = 'QC1.00';
            TableRelation = "Specification Version"."Version Code" WHERE("Specification No." = FIELD("Spec ID"));
            DataClassification = CustomerContent;
        }
        // TMY / ADARSH / 12-4-24
        field(27003110; "PACKED ITEM"; Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(27003111; "Shipment Method Code"; code[10])
        {
            DataClassification = ToBeClassified;

        }

        // field(27003112; "Sell-to Customer No."; code[20])
        // {
        //     DataClassification = ToBeClassified;
        // }
        field(27003113; "Bill-to Address"; Text[100])
        {
            DataClassification = ToBeClassified;
        }
        field(27003114; "Bill-to Address 2"; Text[50])
        {
            DataClassification = ToBeClassified;
        }
        field(27003115; "Bill-to Post Code"; code[20])
        {
            DataClassification = ToBeClassified;

        }
        field(27003116; "Sell-to Country/Region Code"; code[10])
        {
            DataClassification = ToBeClassified;
        }  // TMY / ADARSH / 12-4-24

        field(27003117; "Base unit of Measure"; code[10])
        {
            DataClassification = ToBeClassified;
        }
        field(27003118; "Insurance"; Decimal) //TMY/Samia//260923
        {
            // Caption = 'Insurance';
            Caption = 'Insurance'; //TMY/Samia//210923
            DataClassification = ToBeClassified;
        }

        //TMY/ AYAN / 281124 / adding fields for overshipment.
        field(27003119; "Original Qty"; Decimal)
        {
            // FieldClass = FlowField;
            // CalcFormula = Sum("Warehouse Shipment Line"."Original Qty" WHERE("Source No." = field("Document No."), "Source Line No." = field("Line No.")));
            DecimalPlaces = 0 : 5;
            Editable = false;

        }
        field(27003120; "Overship Qty"; Decimal)
        {
            // FieldClass = FlowField;
            // CalcFormula = Sum("Warehouse Shipment Line"."Overship Qty" WHERE("Source No." = field("Document No."), "Source Line No." = field("Line No.")));
            DecimalPlaces = 0 : 5;
            Editable = false;
        }
        field(27003121; "Overshiped"; Boolean)
        {
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(27003122; "Original Qty (Base)"; Decimal)
        {
            // FieldClass = FlowField;
            // CalcFormula = Sum("Warehouse Shipment Line"."Original Qty (Base)" WHERE("Source No." = field("Document No."), "Source Line No." = field("Line No.")));
            DecimalPlaces = 0 : 5;
            Editable = false;
        }
        field(27003123; "POC WB Qty"; Decimal)
        {
            DecimalPlaces = 0 : 5;
            Editable = false;
            // FieldClass = FlowField;
            // CalcFormula = Sum("Warehouse Shipment Line"."POC WB Qty" WHERE("Source No." = field("Document No."), "Source Line No." = field("Line No.")));
        }
        field(27003124; "Cust WB Qty"; Decimal)
        {
            // FieldClass = FlowField;
            // CalcFormula = Sum("Warehouse Shipment Line"."Cust WB Qty" WHERE("Source No." = field("Document No."), "Source Line No." = field("Line No.")));
            DecimalPlaces = 0 : 5;
            Editable = false;
        }
        // tmy / Adarsh / 22-1-24
        field(50078; "Closed"; Boolean)
        {
            DataClassification = ToBeClassified;
        }


        //TMY / AYAN / 250225 / adding new fields oil type
        field(60120; "Oil Type"; Option)
        {
            DataClassification = ToBeClassified;
            Caption = 'Oil Type';
            OptionMembers = CPO,CPKO,"CPO BASE","CPKO BASE","MIX CPO/CPKO";
        }
        modify("No.")
        {
            trigger OnAfterValidate()
            var
                ItemRec: Record Item;
            begin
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
                Rec.Overshiped := false;
            end;
        }

    }

    trigger OnAfterInsert()
    var
        Salesheader: Record "Sales Header";

    begin

        Salesheader.Reset();
        Salesheader.SetRange("No.", rec."Document No.");
        Salesheader.SetRange("Document Type", rec."Document Type");
        if Salesheader.FindFirst() then begin
            Salesheader."Sum Line" += REC."Line Amount";
            Salesheader.Modify();
            if rec."Line Amount" <> 0 then
                Salesheader.Modify();
        end;
    end;

    trigger OnDelete()
    begin
        if rec."Call-Off No" <> '' then
            Error('Cannot Delete Sales Line when call off %1 already exists', rec."Call-Off No");
    end;

    procedure GetQCSetup()
    begin
        IF NOT QCSetupRead THEN
            QualityCtrlSetup.GET;
        QCSetupRead := TRUE;
    end;

    procedure ShowDataSheets()
    var
        InspectDataSheet: Record "Inspection Datasheet Header";
    begin
        InspectDataSheet.RESET;
        InspectDataSheet.SETRANGE("Sales Return Order No.", "Document No.");
        InspectDataSheet.SETRANGE("Sales Return Order Line No", "Line No.");
        InspectDataSheet.SETRANGE("Source Type", InspectDataSheet."Source Type"::"In Bound");
        PAGE.RUN(PAGE::"Inspection Data Sheet List", InspectDataSheet);
    end;

    procedure ShowPostDataSheets()
    var
        PostInspectDataSheet: Record "Posted Inspect DatasheetHeader";
    begin
        PostInspectDataSheet.SETRANGE("Sales Return Order No.", "Document No.");
        PostInspectDataSheet.SETRANGE("Sales Return Order Line No", "Line No.");
        PostInspectDataSheet.SETRANGE("Source Type", PostInspectDataSheet."Source Type"::"In Bound");
        PAGE.RUN(PAGE::"Posted Inspect Data Sheet List", PostInspectDataSheet);
    end;

    procedure ShowInspectReceipt()
    var
        InspectionReceipt: Record "Inspection Receipt Header";
    begin
        InspectionReceipt.SETRANGE("Sales Return Order No.", "Document No.");
        InspectionReceipt.SETRANGE("Sales Return Order Line No", "Line No.");
        InspectionReceipt.SETRANGE("Source Type", InspectionReceipt."Source Type"::"In Bound");
        InspectionReceipt.SETRANGE(Status, InspectionReceipt.Status::"False");
        PAGE.RUN(PAGE::"Inspection Receipt List", InspectionReceipt);
    end;

    procedure ShowPostInspectReceipt()
    var
        InspectionReceipt: Record "Inspection Receipt Header";
    begin
        InspectionReceipt.SETRANGE("Sales Return Order No.", "Document No.");
        InspectionReceipt.SETRANGE("Sales Return Order Line No", "Line No.");
        InspectionReceipt.SETRANGE("Source Type", InspectionReceipt."Source Type"::"In Bound");
        InspectionReceipt.SETRANGE(Status, InspectionReceipt.Status::"True");
        PAGE.RUN(PAGE::"Inspection Receipt List", InspectionReceipt);
    end;

    var
        QCSetupRead: Boolean;
        QualityCtrlSetup: Record "Quality Control Setup";

}
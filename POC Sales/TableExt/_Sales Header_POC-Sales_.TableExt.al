tableextension 50001 "Sales Header_POC-Sales" extends "Sales Header"
{
    fields
    {
        field(50000; "Kosher Quality"; Option)
        {
            Caption = 'Kosher Quality';
            DataClassification = CustomerContent;
            OptionMembers = " ","Y","N";
        }
        field(50001; "Contribution Margin (CM)"; Text[20])
        {
            Caption = 'Contribution Margin (CM)';
            DataClassification = CustomerContent;
        }
        // field(50002; "Freight"; Text[20])
        field(50002; "Freight"; Decimal) //TMY/Samia//260923
        {
            // Caption = 'Freight';
            Caption = 'Freight'; //TMY/Samia//210923
            DataClassification = CustomerContent;

        }
        // field(50003; "Insurance"; Text[20])
        field(50003; "Insurance"; Decimal) //TMY/Samia//260923
        {
            // Caption = 'Insurance';
            Caption = 'Insurance'; //TMY/Samia//210923
            DataClassification = CustomerContent;
        }
        field(50004; "Marking No."; Code[20])
        {
            Caption = 'Marking No.';
            DataClassification = CustomerContent;
            TableRelation = "Marking Header_POC-Sales"."Marking No.";
            //TMY-ashik-1/7/2025
            trigger OnValidate()
            var
                MarkingLine: Record "POC Marking Line";
                MarkingLineForDelete: Record "POC Marking Line";
                MarkingLinePOCSales: Record "Marking Line_POC-Sales";
                NextLineNo: Integer;
            begin
                NextLineNo := 1000;
                MarkingLineForDelete.Reset();
                MarkingLineForDelete.SetRange("No.", Rec."No.");


                // Perform deletion
                MarkingLineForDelete.DeleteAll(true);
                Commit();
                MarkingLine.Reset();
                MarkingLine.SetRange("Document Type", Rec."Document Type");
                MarkingLine.SetRange("No.", Rec."No.");
                if MarkingLine.FindLast() then
                    NextLineNo := MarkingLine."Line No." + 1000
                else
                    NextLineNo := 1000;

                MarkingLinePOCSales.Reset();
                MarkingLinePOCSales.SetRange("Marking No.", Rec."Marking No.");
                if MarkingLinePOCSales.FindSet() then
                    repeat
                        MarkingLine.Init();
                        MarkingLine."Document Type" := Rec."Document Type";
                        MarkingLine."No." := Rec."No.";
                        MarkingLine."Line No." := NextLineNo;
                        MarkingLine."Marking No." := Rec."Marking No.";
                        MarkingLine.Detail := MarkingLinePOCSales."Detail";
                        MarkingLine.Value := MarkingLinePOCSales."Detail Value";
                        MarkingLine."User ID" := UserId;
                        MarkingLine.Insert();
                        NextLineNo := NextLineNo + 1000;
                    until MarkingLinePOCSales.Next() = 0;

            end;
        }
        field(50005; "Commision"; Text[100])
        {
            Caption = 'Commision';
            DataClassification = CustomerContent;
        }
        field(50006; "Product Grouping"; Option)
        {
            Caption = 'Product Grouping';
            DataClassification = CustomerContent;
            // OptionMembers = "CPKO","CPO","RPS","OTHERS";
            OptionMembers = " ","CPKO","CPO","RPS","OTHERS"; //TMY/Samia//210923
        }
        field(50007; "Packing"; Text[50])
        {
            Caption = 'Packing Types';
            DataClassification = CustomerContent;
            TableRelation = Packings.Code;
        }
        field(50069; "Packing Description"; Text[50])
        {
            Caption = 'Packing Description';
        }
        field(50008; "Other Comments No"; Code[20])
        {
            Caption = 'Others Comments No';
            DataClassification = CustomerContent;
            TableRelation = "Other Comment Header_POC-Sales"."Other Comment No";
            // TMY ADARSH / 11-3-25 New Other comment report with SO no
            trigger OnValidate()
            var
                OtherCommentForDelete: Record "POC Other Comments Table";
                OtherCommentPOCSales: Record "Other Comment Line_POC-Sales ";
                NextLineNo: Integer;

                OtherComment: Record "POC Other Comments Table";
                OtherComment2: Record "POC Other Comments Table";
            begin
                NextLineNo := 1000;
                OtherCommentForDelete.Reset();
                OtherCommentForDelete.SetRange("No.", Rec."No.");
                OtherCommentForDelete.DeleteAll(true);
                Commit();
                OtherComment.Reset();
                OtherComment.SetRange("Document Type", Rec."Document Type");
                OtherComment.SetRange("No.", Rec."No.");
                if OtherComment.FindLast() then
                    NextLineNo := OtherComment."Line No" + 1000
                else
                    NextLineNo := 1000;

                OtherCommentPOCSales.Reset();
                OtherCommentPOCSales.SetRange("Other Comment No", Rec."Other Comments No");
                if OtherCommentPOCSales.FindSet() then
                    repeat
                        OtherComment.Init();
                        OtherComment."Document Type" := Rec."Document Type";
                        OtherComment."No." := Rec."No.";
                        OtherComment."Line No" := NextLineNo;
                        OtherComment."Other Comment No" := Rec."Other Comments No";
                        OtherComment.Detail := OtherCommentPOCSales.Detail;
                        OtherComment."Detail Value" := OtherCommentPOCSales."Detail Value";
                        OtherComment."User ID" := UserId;
                        OtherComment.Insert();
                        NextLineNo := NextLineNo + 1000;
                    until OtherCommentPOCSales.Next() = 0;

            end;
            // TMY ADARSH / 11-3-25 New Other comment report with SO no

        }
        field(50009; "Product Grouping Other"; Text[20])
        {
            Caption = 'Product Grouping Others';
            DataClassification = CustomerContent;
        }
        //Samia
        field(50010; "Type"; Option)
        {
            // Caption = 'Type';
            //TMY/Samia//260923
            Caption = 'Type (Export/Local)';
            // TMY /ADARSH / 30-5-25, need a new option Sundry
            OptionMembers = " ","Export","Local","Sundry";
            Editable = true;
        }
        field(50011; "Customer PO Date"; Date)
        {
            Caption = 'Customer PO Date';
            DataClassification = CustomerContent;
        }
        field(50708; "Specification ID"; Code[20])
        {
            Caption = 'Specification ID';
            DataClassification = CustomerContent;
        }


        //TMY/Samia//140823//Sales Process & TDD V1.0
        field(50012; "Blanket Order"; Boolean)
        {
            Caption = 'Blanket Order';
            DataClassification = ToBeClassified;
        }
        field(50013; "Contract Order"; Boolean)
        {
            Caption = 'Contract Order';
            DataClassification = ToBeClassified;
        }
        //

        //TMY/Samia//210923
        field(50014; "Others"; Text[30])
        {
            Caption = 'Others';
            DataClassification = ToBeClassified;
        }
        field(50016; "TBA Listing"; Boolean)
        {
            DataClassification = ToBeClassified;
            Caption = 'TBA Listing';
        }
        field(50017; Liquid; Boolean)
        {
            DataClassification = ToBeClassified;
            Caption = 'Liquid';
        }
        field(50018; Loose; Boolean)
        {
            DataClassification = ToBeClassified;
            Caption = 'Loose';
        }
        field(50019; Palatalized; Boolean)
        {
            DataClassification = ToBeClassified;
            Caption = 'Palletized';
        }
        field(50020; "Custom Info"; Text[100])
        {
            DataClassification = ToBeClassified;
            Caption = 'Custom Info';
        }
        field(50021; RSPO; Boolean)
        {
            DataClassification = ToBeClassified;
            Caption = 'RSPO';
            Editable = true;
        }
        field(50022; "RSPO Certification No."; Code[50])
        {
            DataClassification = ToBeClassified;
            Caption = 'RSPO Certification No.';
        }
        field(50023; "RSPO Expiry Date"; Date)
        {
            DataClassification = ToBeClassified;
            Caption = 'RSPO Expiry Date';
        }
        field(50024; "Shipping Date"; Date)
        {
            DataClassification = ToBeClassified;
            Caption = 'Shipping Date';
        }
        field(50025; "Shipment Period"; Text[50])
        {
            DataClassification = ToBeClassified;
            Caption = 'Shipment Period';
        }
        field(50026; "Bill of Loading (BL)"; Boolean)
        {
            DataClassification = ToBeClassified;
            Caption = 'Bill of Loading (BL)';
        }
        field(50027; "Invoice POC"; Boolean)
        {
            DataClassification = ToBeClassified;
            Caption = 'Invoice';
        }
        field(50028; "Packing List"; Boolean)
        {
            DataClassification = ToBeClassified;
            Caption = 'Packing List';
        }
        field(50029; "Certificate of Analysis (COA)"; Boolean)
        {
            DataClassification = ToBeClassified;
            Caption = 'Certificate of Analysis (COA)';
        }
        field(50030; "MaterialSafetyDataSheet (MSDS)"; Boolean)
        {
            DataClassification = ToBeClassified;
            Caption = 'Material Safety Data Sheet (MSDS)';
        }
        field(50031; "Surveyor Report"; Boolean)
        {
            DataClassification = ToBeClassified;
            Caption = 'Surveyor Report';
        }
        field(50032; "Fumigation/Heat Treatment Cert"; Boolean)
        {
            DataClassification = ToBeClassified;
            Caption = 'Fumigation/Heat Treatment Certificate';
        }
        field(50033; "Certificate of Origin"; Boolean)
        {
            DataClassification = ToBeClassified;
            Caption = 'Certificate of Origin';
        }
        field(50034; "Chamber of Commerce"; Boolean)
        {
            DataClassification = ToBeClassified;
            Caption = 'Chamber of Commerce';
        }
        field(50035; "AANZFTA"; Boolean)
        {
            DataClassification = ToBeClassified;
            Caption = 'AANZFTA';
        }
        field(50036; "ACFTA (Form E)"; Boolean)
        {
            DataClassification = ToBeClassified;
            Caption = 'ACFTA (Form E)';
        }
        field(50037; "AHKFTA"; Boolean)
        {
            DataClassification = ToBeClassified;
            Caption = 'AHKFTA';
        }
        field(50038; "AIFTA + Carotar"; Boolean)
        {
            DataClassification = ToBeClassified;
            Caption = 'AIFTA + Carotar';
        }
        field(50039; "AJCEP"; Boolean)
        {
            DataClassification = ToBeClassified;
            Caption = 'AJCEP';
        }
        field(50040; "AKFTA"; Boolean)
        {
            DataClassification = ToBeClassified;
            Caption = 'AKFTA';
        }
        field(50041; "ATIGA (Form D)"; Boolean)
        {
            DataClassification = ToBeClassified;
            Caption = 'ATIGA (Form D)';
        }
        field(50042; "CPTPP"; Boolean)
        {
            DataClassification = ToBeClassified;
            Caption = 'CPTPP';
        }
        field(50043; "MICECA + Carotar"; Boolean)
        {
            DataClassification = ToBeClassified;
            Caption = 'MICECA + Carotar';
        }
        field(50044; "MJEPA"; Boolean)
        {
            DataClassification = ToBeClassified;
            Caption = 'MJEPA';
        }
        field(50045; "MPCEPA"; Boolean)
        {
            DataClassification = ToBeClassified;
            Caption = 'MPCEPA';
        }
        field(50046; "MTFTA"; Boolean)
        {
            DataClassification = ToBeClassified;
            Caption = 'MTFTA';
        }
        field(50047; "RCEP"; Boolean)
        {
            DataClassification = ToBeClassified;
            Caption = 'RCEP';
        }
        field(50048; "MCFTA"; Boolean)
        {
            DataClassification = ToBeClassified;
            Caption = 'MCFTA';
        }
        field(50049; "Veterinary Certificate"; Boolean)
        {
            DataClassification = ToBeClassified;
            Caption = 'Veterinary Certificate';
        }
        field(50050; "Health Certificate"; Boolean)
        {
            DataClassification = ToBeClassified;
            Caption = 'Health Certificate';
        }
        field(50051; "Radioactive Certificate"; Boolean)
        {
            DataClassification = ToBeClassified;
            Caption = 'Radioactive Certificate';
        }
        field(50052; "Phytosanitary Certificate"; Boolean)
        {
            DataClassification = ToBeClassified;
            Caption = 'Phytosanitary Certificate';
        }
        field(50053; "Certificate of Insurance"; Boolean)
        {
            DataClassification = ToBeClassified;
            Caption = 'Certificate of Insurance';
        }
        field(50054; "Cargo X-Nafeza Invoice Excel"; Boolean)
        {
            DataClassification = ToBeClassified;
            Caption = 'Cargo X-Nafeza Invoice Excel';
        }
        field(50055; "PackingDeclaration of Non-Wood"; Boolean)
        {
            DataClassification = ToBeClassified;
            Caption = 'Packing Declaration of Non-Wood';
        }
        field(50056; "Plastic Declaration"; Boolean)
        {
            DataClassification = ToBeClassified;
            Caption = 'Plastic Declaration';
        }
        field(50057; "Product Specification"; Boolean)
        {
            DataClassification = ToBeClassified;
            Caption = 'Product Specification';
        }
        field(50058; "Halal Certificate"; Boolean)
        {
            DataClassification = ToBeClassified;
            Caption = 'Halal Certificate';
        }
        field(50059; "Shipping Certificate"; Boolean)
        {
            DataClassification = ToBeClassified;
            Caption = 'Shipping Certificate';
        }
        field(50060; "Beneficiary Certificate"; Boolean)
        {
            DataClassification = ToBeClassified;
            Caption = 'Beneficiary Certificate';
        }
        field(50061; "Kosher Certificate - Product"; Boolean)
        {
            DataClassification = ToBeClassified;
            Caption = 'Kosher Certificate - Product';
        }
        field(50062; "Kosher Certificate - Tank"; Boolean)
        {
            DataClassification = ToBeClassified;
            Caption = 'Kosher Certificate - Tank';
        }
        field(50063; "Port of Loading"; Code[20])
        {
            Caption = 'Port of Loading';
            //TMY-ashik-8-oct-2024- bug 368
            TableRelation = "Port_POC-Log_Shp".Code;
        }
        field(50064; "Port of Discharge"; Code[20])
        {
            Caption = 'Port of Discharge';
            //TMY-ashik-8-oct-2024- bug 368
            TableRelation = "Port_POC-Log_Shp".Code;
        }
        field(50065; "Port of Discharge 2"; Code[20])
        {
            Caption = 'Port of Discharge 2';
            //TMY-ashik-8-oct-2024- bug 368
            TableRelation = "Port_POC-Log_Shp".Code;
        }
        field(50066; "Order Type"; Option)
        {
            Caption = 'Order Type';
            OptionMembers = " ","25- PO Receiving","31- Sales Contract Delivery","50- Warehouse Receive","51- Warehouse Issuing","92- Location Transfer";
        }
        field(50068; "Name"; Text[20])
        {
            Caption = 'Name';
        }
        field(50070; "Credit Limit Exceeded"; Boolean)
        {
            Caption = 'Credit Limit Exceeded';
        }
        field(50071; "LC Received"; Boolean)
        {
            Caption = 'LC Received';
        }
        field(50072; "LC No."; Text[20])
        {
            Caption = 'LC No.';
        }

        //TMY ADARSH 22-1-25

        field(50094; "LC Details"; text[2048])
        {
            DataClassification = ToBeClassified;
        }
        field(50095; "LC Details 2"; text[2048])
        {
            DataClassification = ToBeClassified;
        }
        //TMY ADARSH 22-1-25
        // field(50073; "Over Insurance"; Boolean)
        // {
        //     Caption = 'Over Insurance';
        // }
        field(50073; "Overdue Shipment"; Boolean)
        {
            Caption = 'Overdue Shipment';
        }

        field(50074; "Equipment"; Text[20])
        {
            DataClassification = ToBeClassified;
        }
        field(50075; "No of Equipments"; Integer)
        {
            DataClassification = ToBeClassified;
        }
        field(50076; "Equipment Type"; option)
        {
            DataClassification = ToBeClassified;
            // OptionMembers = " ","Isotank","Flexitank","Container","Chartered Lorry","Lorry","Tanker","Flexibags";
            OptionMembers = " ","20ft GP","20ft Flexibag","20ft Isotank","20ft Isotank by road","40ft GP","40ft HC","LCL Lorry","LCL Shipment","Air Freight","Unknown","Road Tanker","Chartered Lorry","Bulk Shipment";
            Editable = true;

        }
        field(50081; "Combine Refer No."; Text[50])
        {
            DataClassification = ToBeClassified;
        }
        // TMY / ADARSH / 12-4-24
        field(50082; "PACKED ITEM"; Code[20])
        {
            DataClassification = ToBeClassified;
        }
        // TMY / ADARSH / 12-4-24

        field(50083; "K2 no."; code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(50084; "Incoterm Destination"; code[20])
        {
            DataClassification = ToBeClassified;
            trigger OnValidate()
            var
                Port: Record "Port_POC-Log_Shp";
            begin
                Port.Reset();
                Port.SetRange(Code, "Incoterm Destination");
                if not port.FindFirst() then
                    Error('Port %1 Does not exsits', "Incoterm Destination");
            end;
        }
        field(50085; "Incoterm Year"; Text[50])
        {
            DataClassification = ToBeClassified;
        }

        field(50086; "Tel"; text[30])
        {
            DataClassification = ToBeClassified;
        }
        field(50087; "Agent Name"; Text[100])
        {
            DataClassification = ToBeClassified;
            Caption = 'Name';
            TableRelation = Customer;
        }
        field(50088; "Fax"; text[30])
        {
            DataClassification = ToBeClassified;
        }
        field(50089; Email; Text[80])
        {
            DataClassification = ToBeClassified;
        }
        field(50090; "Start Date"; Date)
        {
            DataClassification = ToBeClassified;
        }
        field(50091; "Valid To"; date)
        {
            DataClassification = ToBeClassified;
        }
        field(50092; "Remark"; text[1000])
        {
            DataClassification = ToBeClassified;
        }
        field(50093; "Interest"; Decimal)
        {
            DataClassification = ToBeClassified;
        }

        field(50097; "RSPO MB"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(50098; "RSPO SG"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(50099; "Forex"; Decimal)
        {
            DataClassification = ToBeClassified;
            DecimalPlaces = 0 : 4;
        }
        field(50100; "CPKO"; text[30])
        {
            DataClassification = ToBeClassified;
        }
        field(50101; "RPS"; text[30])
        {
            DataClassification = ToBeClassified;
        }
        field(50102; "CPO"; text[30])
        {
            DataClassification = ToBeClassified;
        }
        field(50103; "Other"; text[30])
        {
            DataClassification = ToBeClassified;
        }
        field(50104; "Sum Line"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(50105; "Country Name"; Text[50])
        {
            DataClassification = ToBeClassified;
            Editable = false;
        }

        field(50106; "Control Page Update"; Boolean)
        {
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(50107; "Terms & Conditions"; Text[1000])
        {
            DataClassification = ToBeClassified;
        }
        field(50109; "Proforma Remark"; Text[300])
        {
            DataClassification = ToBeClassified;
        }
        field(50110; "LC Report"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        //TMY / AYAN /BUG347 - Addition of Columns and rename
        field(50111; "Blanket Order No."; Code[20])
        {
            DataClassification = ToBeClassified;
        }

        field(50113; "Exchange Rate"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(50114; Closed; Boolean)
        {
            DataClassification = ToBeClassified;
        }

        field(50115; "Intermediary Bank Acc. Code "; code[20])
        {
            DataClassification = ToBeClassified;
            TableRelation = "Bank Account"."No.";
        }
        field(50116; "Project Element"; Code[10])
        {
            TableRelation = "Project Element";
            Description = '//TMY VK 20-02-2025';
        }
        //TMY / AYAN / 230924 / checking sales oder credit limit, lc receive and overdue shipment checking
        field(50117; "Requested Delivery Date Custom"; date)
        {
            DataClassification = ToBeClassified;
            Caption = 'Requested Delivery Date';
            trigger OnValidate()
            var
            begin
                SalesLine.Reset();
                SalesLine.SetRange("Document No.", rec."No.");
                if SalesLine.FindSet() then
                    SalesLine."Requested Delivery Date" := rec."Requested Delivery Date Custom";
                SalesLine.Modify();
            end;
        }

        modify("Sell-to Customer No.")
        {
            trigger OnAfterValidate()
            begin
                CheckCreditLimit();
                CheckOverdueShipment();
            end;
        }
        modify("Payment Terms Code")
        {
            trigger OnAfterValidate()
            begin
                checkLCReciving();
            end;
        }

        //TMY / AYAN / 200225 / adding boolean fields for report
        field(60118; "GMP+"; Boolean)
        {
            Caption = 'GMP +';
            DataClassification = ToBeClassified;
        }
        field(50118; "Sample Boolean"; Boolean)
        {
            DataClassification = ToBeClassified;
        }

    }
    trigger OnAfterModify()
    begin
        // rec.Modify();
    end;

    procedure ModifySalesHeader()
    begin
        rec.Modify();
    end;

    procedure InsertnewMarkingInreport()
    var
        MarkingLine: Record "POC Marking Line";
        MarkingLine2: Record "POC Marking Line";

        MarkingLineForDelete: Record "POC Marking Line";
        MarkingLinePOCSales: Record "Marking Line_POC-Sales";
        NextLineNo: Integer;
    begin
        MarkingLine2.Reset();
        MarkingLine2.SetRange("Document Type", Rec."Document Type");
        MarkingLine2.SetRange("No.", Rec."No.");
        if MarkingLine2.FindFirst() then begin
            Rec."No." := MarkingLine2."No."
        end
        else begin
            NextLineNo := 1000;
            MarkingLine.Reset();
            MarkingLine.SetRange("Document Type", Rec."Document Type");
            MarkingLine.SetRange("No.", Rec."No.");
            if MarkingLine.FindLast() then
                NextLineNo := MarkingLine."Line No." + 1000
            else
                NextLineNo := 1000;

            MarkingLinePOCSales.Reset();
            MarkingLinePOCSales.SetRange("Marking No.", Rec."Marking No.");
            if MarkingLinePOCSales.FindSet() then
                repeat
                    MarkingLine.Init();
                    MarkingLine."Document Type" := Rec."Document Type";
                    MarkingLine."No." := Rec."No.";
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
            MarkingLine2.SetRange("Document Type", Rec."Document Type");
            MarkingLine2.SetRange("No.", Rec."No.");
            if MarkingLine2.FindFirst() then begin
                Rec."No." := MarkingLine2."No."
            end;
        end;
    end;


    procedure insertOtherComments()
    var
        OtherComment: Record "POC Other Comments Table";
        OtherComment2: Record "POC Other Comments Table";
        OtherCommentForDelete: Record "POC Other Comments Table";
        OtherCommentPOCSales: Record "Other Comment Line_POC-Sales ";
        NextLineNo: Integer;
    begin
        OtherComment2.Reset();
        OtherComment2.SetRange("Document Type", Rec."Document Type");
        OtherComment2.SetRange("No.", Rec."No.");
        if OtherComment2.FindFirst() then begin
            Rec."No." := OtherComment2."No."
        end
        else begin
            NextLineNo := 1000;
            OtherComment.Reset();
            OtherComment.SetRange("Document Type", Rec."Document Type");
            OtherComment.SetRange("No.", Rec."No.");
            if OtherComment.FindLast() then
                NextLineNo := OtherComment."Line No" + 1000
            else
                NextLineNo := 1000;
            OtherCommentPOCSales.Reset();
            OtherCommentPOCSales.SetRange("Other Comment No", Rec."Other Comments No");
            if OtherCommentPOCSales.FindSet() then
                repeat
                    OtherComment.Init();
                    OtherComment."Document Type" := Rec."Document Type";
                    OtherComment."No." := Rec."No.";
                    OtherComment."Line No" := NextLineNo;
                    OtherComment."Other Comment No" := Rec."Other Comments No";
                    OtherComment.Detail := OtherCommentPOCSales.Detail;
                    OtherComment."Detail Value" := OtherCommentPOCSales."Detail Value";
                    OtherComment."User ID" := UserId;
                    OtherComment.Insert();
                    NextLineNo := NextLineNo + 1000;
                until OtherCommentPOCSales.Next() = 0;
            Commit();
            OtherComment2.Reset();
            OtherComment2.SetRange("Document Type", Rec."Document Type");
            OtherComment2.SetRange("No.", Rec."No.");
            if OtherComment2.FindFirst() then begin
                Rec."No." := OtherComment2."No."
            end;
        end;
    end;

    trigger OnAfterInsert()
    begin
        CheckCreditLimit();
        CheckOverdueShipment();
        checkLCReciving();
    end;

    local procedure CheckCreditLimit()
    var
        CustCheckCrLimit: Codeunit "Cust-Check Cr. Limit";
        SalesLine: Record "Sales Line";
    begin
        SalesLine.Reset();
        SalesLine.SetRange("Document No.", Rec."No.");
        SalesLine.SetRange("Document Type", SalesLine."Document Type"::Order);
        IF SalesLine.FindSet() then begin
            IF CustCheckCrLimit.SalesHeaderCheck(Rec) then
                Rec.Validate("Credit Limit Exceeded", true)
            else
                Rec.Validate("Credit Limit Exceeded", false);

        end
        else
            Rec.Validate("Credit Limit Exceeded", false);


    end;

    local procedure checkLCReciving()
    var
        PaymentTerms: Record "Payment Terms";
    begin
        IF Rec."Payment Terms Code" <> '' then begin
            PaymentTerms.Reset();
            PaymentTerms.SetRange(Code, Rec."Payment Terms Code");
            If PaymentTerms.FindFirst() then begin
                IF PaymentTerms."LC Received" = true then begin
                    Rec.Validate("LC Received", true);
                end
                else begin
                    Rec.Validate("LC Received", false);
                end;
            end;
        end
        Else
            Rec.Validate("LC Received", false);

    end;

    local procedure CheckOverdueShipment()
    var
        CustLedgerEnty: Record "Cust. Ledger Entry";
        Customer: Record Customer;
        IsOverdueInvoice: Boolean;
    begin
        IsOverdueInvoice := false;
        CustLedgerEnty.Reset();
        CustLedgerEnty.SetRange("Document Type", CustLedgerEnty."Document Type"::Invoice);
        CustLedgerEnty.SetRange("Customer No.", Rec."Sell-to Customer No.");
        CustLedgerEnty.SetFilter("Due Date", '<%1', WorkDate());
        IF CustLedgerEnty.FindFirst() then begin
            Rec.Validate("Overdue Shipment", true);
            IsOverdueInvoice := true;
            // Error('This customer has a overdue invoice.');
        end
        else begin
            Rec.Validate("Overdue Shipment", false);
            IsOverdueInvoice := false;
        end;

    end;
}

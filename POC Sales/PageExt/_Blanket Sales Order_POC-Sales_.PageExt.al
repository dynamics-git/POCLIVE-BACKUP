pageextension 50001 "Blanket Sales Order_POC-Sales" extends "Blanket Sales Order"
{

    layout
    {
        // modify("Salesperson Code")
        // {
        //     trigger OnAfterValidate()
        //     var
        //         salesPerson: record "Salesperson/Purchaser";
        //     begin
        //         if rec."Salesperson Code" <> '' then
        //             salesPerson.Reset();
        //         salesPerson.SetRange(Code, rec."Salesperson Code");
        //         if salesPerson.FindFirst() then
        //             rec."Salesperson Code" := salesPerson.Name;
        //     end;
        // }
        addafter("Sell-to Customer Name")
        {
            field("Customer PO Date"; "Customer PO Date")
            {
                ApplicationArea = all;
            }
        }

        addafter(Status)
        {
            field("Currency Code POC"; Rec."Currency Code")
            {
                ApplicationArea = all;
            }
            field("Payment Terms Code POC"; Rec."Payment Terms Code")
            {
                ApplicationArea = all;
            }
            field(Remark; rec.Remark)
            {
                ApplicationArea = all;
                MultiLine = true;
            }
            field("Terms & Conditions"; rec."Terms & Conditions")
            {
                ApplicationArea = all;
                MultiLine = true;
            }

            field("Sum Line"; rec."Sum Line")
            {
                ApplicationArea = all;
                Visible = false;
            }


        }
        // addfirst{
        //     field("No."; "No.")
        //     {
        //         ApplicationArea = all;
        //     }
        // }
        modify("Your Reference")
        {
            Caption = 'Customer PO';
        }

        modify("Currency Code")
        {
            Visible = false;
        }
        modify("No.")
        {
            Visible = true;
        }
        modify("Sell-to Country/Region Code")
        {
            trigger OnAfterValidate()
            var
                "Country/Region": record "Country/Region";
                SOLine: Page "Sales Order Subform";

            begin
                "Country/Region".Reset();
                "Country/Region".SetRange(Code, rec."Sell-to Country/Region Code");
                if "Country/Region".FindFirst() then
                    rec."Country Name" := "Country/Region".Name;
                rec.Modify();
            end;
        }
        modify("Sell-to Customer No.")
        {
            trigger OnAfterValidate()
            var
                Contact: Record Contact;
                "Country/Region": record "Country/Region";
                SOLine: Page "Sales Order Subform";
            begin
                Contact.Reset();
                Contact.SetRange("No.", rec."Sell-to Contact No.");
                if Contact.FindFirst() then begin
                    rec."Sell-to Contact" := Contact.Name;
                    // rec.Modify()
                end;
                "Country/Region".Reset();
                "Country/Region".SetRange(Code, rec."Sell-to Country/Region Code");
                if "Country/Region".FindFirst() then
                    rec."Country Name" := "Country/Region".Name;
                rec.Modify();

            end;
        }
        modify("Payment Terms Code")
        {
            Visible = false;
        }
        modify("Shipment Method")
        {
            Caption = 'Shipment Method/Incoterm';
        }
        modify("Shipment Method Code")
        {
            Caption = 'Incoterm Term';
        }
        addafter("Shipment Method Code")
        {
            field("Incoterm Destination"; "Incoterm Destination")
            {
                ApplicationArea = All;
                ShowMandatory = true;
                trigger OnLookup(var Text: Text): Boolean
                var
                    Port: Record "Port_POC-Log_Shp";
                begin
                    Port.Reset();
                    if Page.RunModal(Page::"Port List_POC-Log_Shp", Port) = Action::LookupOK then Rec."Incoterm Destination" := Port.Code
                end;
            }
            field("Incoterm Year"; "Incoterm Year")
            {
                ApplicationArea = all;
            }
        }
        addafter(General)
        {
            group("POC-Sales")
            {
                field("Specification ID"; Rec."Specification ID")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Specification ID field.';
                    Visible = false;
                }
                field("Kosher Quality"; Rec."Kosher Quality")
                {
                    ApplicationArea = All;
                }
                field("Contribution Margin (CM)"; Rec."Contribution Margin (CM)")
                {
                    ApplicationArea = All;
                }
                field(Freight; Rec.Freight)
                {
                    ApplicationArea = All;
                }

                field(Insurance; Rec.Insurance)
                {
                    ApplicationArea = All;
                }

                field("Marking No."; Rec."Marking No.")
                {
                    ApplicationArea = All;

                    trigger OnLookup(var Text: Text): Boolean
                    var
                        Marking: Record "Marking Header_POC-Sales";
                    begin
                        //Samia
                        Marking.Reset();
                        // if Marking.FindFirst() then begin
                        if Page.RunModal(Page::"Marking List_POC-Sales", Marking) = Action::LookupOK then Rec."Marking No." := Marking."Marking No."
                        // end;
                        //
                    end;

                    trigger OnValidate()
                    var
                        Marking: Record "Marking Header_POC-Sales";

                    begin
                        Marking.Reset();
                        Marking.SetRange("Marking No.", rec."Marking No.");
                        if not marking.FindFirst() then
                            Error('This Marking %1 does not belongs to any Marking no. in the Marking Table', rec."Marking No.");
                    end;
                }
                field(Commision; Rec.Commision)
                {
                    ApplicationArea = All;
                }
                field("Product Grouping"; Rec."Product Grouping")
                {
                    ApplicationArea = All;

                    //TMY/Samia//260923
                    trigger OnValidate()
                    begin
                        if Rec."Product Grouping" = Rec."Product Grouping"::OTHERS then
                            OthersEditable2 := true
                        else
                            OthersEditable2 := false;
                        if rec."Product Grouping" = rec."Product Grouping"::CPKO then
                            CpkoEditable := True
                        else
                            CpkoEditable := false;
                        if rec."Product Grouping" = rec."Product Grouping"::CPO then
                            CpoEditable := True
                        else
                            CpoEditable := false;
                        if rec."Product Grouping" = rec."Product Grouping"::RPS then
                            RpsEditable := True
                        else
                            RpsEditable := false;

                    end;
                }

                field(Others; Rec.Others)
                {
                    ApplicationArea = All;
                    Editable = OthersEditable2;
                }
                field(CPKO; rec.CPKO)
                {
                    ApplicationArea = all;
                    Editable = CpkoEditable;
                }
                field(CPO; rec.CPO)
                {
                    ApplicationArea = all;
                    Editable = CpoEditable;
                }
                field(RPS; rec.RPS)
                {
                    ApplicationArea = all;
                    Editable = RpsEditable;
                }
                field(Forex; Forex)
                {
                    ApplicationArea = all;
                }
                field("Product Grouping Other"; Rec."Product Grouping Other")
                {
                    ApplicationArea = All;
                    Editable = OthersEditable; //TMY/Samia//260923
                }
                field(Packing; Rec.Packing)
                {
                    ApplicationArea = All;
                    trigger OnLookup(var Text: Text): Boolean
                    var
                        Packings: Record Packings;
                    begin
                        if Page.RunModal(Page::"Packing List", Packings) = Action::LookupOK then begin
                            Rec.Packing := Packings.Code;
                            // Rec."Packing Description" := Packings.Description; //TMY/200324 //As per Prem user will manually insert Packing Description//TMY/200324 //As per Prem user will manually insert Packing Description
                        end;
                    end;

                    trigger OnValidate()
                    var
                        Packings: Record Packings;
                    begin
                        Packings.Reset();
                        Packings.SetRange(Code, rec.Packing);
                        if not Packings.FindFirst() then
                            Error('The Packign type %1 does not belongs to any Packing in Packing Table ', rec.Packing);
                    end;
                }
                field("Packing Description"; Rec."Packing Description")
                {
                    ApplicationArea = All;
                }
                field("Start Date"; rec."Start Date")
                {
                    ApplicationArea = all;
                }
                field("Valid To"; rec."Valid To")
                {
                    ApplicationArea = all;
                }

                field("Other Comments No"; Rec."Other Comments No")
                {
                    ApplicationArea = All;

                    trigger OnLookup(var Text: Text): Boolean
                    var
                        OtherComments: Record "Other Comment Header_POC-Sales";
                    begin
                        //Samia
                        OtherComments.Reset();
                        // if OtherComments.FindFirst() then begin
                        if Page.RunModal(Page::"Other Comment List_POC-Sales ", OtherComments) = Action::LookupOK then Rec."Other Comments No" := OtherComments."Other Comment No"
                        // end;
                        //
                    end;



                    trigger OnValidate()
                    var
                        salesLine: Record "Sales Line";
                        otherComments: record "Other Comment Line_POC-Sales ";
                    begin
                        salesLine.Reset();
                        salesLine.SetRange("Document No.", rec."No.");
                        if salesLine.FindFirst() then begin
                            salesLine."Other Comment" := rec."Other Comments No";
                        end;

                        otherComments.Reset();
                        otherComments.SetRange("Other Comment No", rec."Other Comments No");
                        if not otherComments.FindFirst() then
                            Error('This Comment No. %1 is not a valid comment', rec."Other Comments No");
                    end;
                }
                //Samia
                field(Type; Rec.Type)
                {
                    ApplicationArea = All;
                    ShowMandatory = true; //TMY/Samia//050923
                }
                field(Liquid; Rec.Liquid)
                {
                    ApplicationArea = All;
                }
                field(Loose; Rec.Loose)
                {
                    ApplicationArea = All;
                }
                field(Palatalized; Rec.Palatalized)
                {
                    ApplicationArea = All;
                }

                field("GMP+"; rec."GMP+")
                {
                    ApplicationArea = all;
                }
                //
                field(RSPO; Rec.RSPO)
                {
                    ApplicationArea = All;
                    trigger OnValidate()
                    var
                        CompInfo: Record "Company Information";
                    begin
                        if rec.RSPO = true then begin
                            CompInfo.get();
                            rec."RSPO Certification No." := CompInfo."RSPO Certificate Number";
                            rec."RSPO Expiry Date" := CompInfo."RSPO Certificate Expiry Date";
                        end;
                        if rec.RSPO = false then begin
                            rec."RSPO Certification No." := '';
                            rec."RSPO Expiry Date" := 0D;
                        end;
                    end;
                }
                field("RSPO MB"; "RSPO MB")
                {
                    ApplicationArea = all;
                }
                field("RSPO SG"; "RSPO SG")
                {
                    ApplicationArea = all;
                }
                field("RSPO Certification No."; Rec."RSPO Certification No.")
                {
                    ApplicationArea = All;

                    trigger OnValidate()
                    var
                        CompInfo: Record "Company Information";
                    begin
                        if not CompInfo.get(rec."RSPO Certification No.") then
                            Error('This RSPO Certification No. %1 does not exists in Company Information', rec."RSPO Certification No.");
                    end;
                }
                field("RSPO Expiry Date"; Rec."RSPO Expiry Date")
                {
                    ApplicationArea = All;
                    trigger OnValidate()
                    var
                        CompInfo: Record "Company Information";
                    begin
                        if not CompInfo.get(rec."RSPO Expiry Date") then
                            Error('This RSPO Expiry Date %1 does not exists in Company Information', rec."RSPO Expiry Date");
                    end;
                }
                field("Shipping Date"; Rec."Shipping Date")
                {
                    ApplicationArea = All;
                }
                field("Shipment Period"; Rec."Shipment Period")
                {
                    ApplicationArea = All;
                }
                field("Port of Loading"; Rec."Port of Loading")
                {
                    ApplicationArea = All;
                    trigger OnLookup(var Text: Text): Boolean
                    var
                        Ports: Record "Port_POC-Log_Shp";
                    begin
                        if Page.RunModal(Page::"Port List_POC-Log_Shp", Ports) = Action::LookupOK then begin
                            Rec."Port of Loading" := Ports.Code;
                        end;
                    end;

                    trigger OnValidate()
                    var
                        Ports: Record "Port_POC-Log_Shp";

                    begin
                        Ports.Reset();
                        Ports.SetRange(Code, rec."Port of Loading");
                        if not Ports.FindFirst() then
                            Error('The Port of Loading %1 id not Valid', rec."Port of Loading");
                    end;
                }
                field("Port of Discharge"; Rec."Port of Discharge")
                {
                    ApplicationArea = All;
                    trigger OnLookup(var Text: Text): Boolean
                    var
                        Ports: Record "Port_POC-Log_Shp";
                    begin
                        if Page.RunModal(Page::"Port List_POC-Log_Shp", Ports) = Action::LookupOK then begin
                            Rec."Port of Discharge" := Ports.Code;
                        end;
                    end;

                    trigger OnValidate()
                    var
                        Ports: Record "Port_POC-Log_Shp";

                    begin
                        Ports.Reset();
                        Ports.SetRange(Code, rec."Port of Discharge");
                        if not Ports.FindFirst() then
                            Error('The Port of Discharge %1 id not Valid', rec."Port of Discharge");
                    end;
                }
                field("Port of Discharge 2"; Rec."Port of Discharge 2")
                {
                    ApplicationArea = All;
                    trigger OnLookup(var Text: Text): Boolean
                    var
                        Ports: Record "Port_POC-Log_Shp";
                    begin
                        if Page.RunModal(Page::"Port List_POC-Log_Shp", Ports) = Action::LookupOK then begin
                            Rec."Port of Discharge 2" := Ports.Code;
                        end;
                    end;

                    trigger OnValidate()
                    var
                        Ports: Record "Port_POC-Log_Shp";

                    begin
                        Ports.Reset();
                        Ports.SetRange(Code, rec."Port of Discharge 2");
                        if not Ports.FindFirst() then
                            Error('The Port of Discharge 2 %1 id not Valid', rec."Port of Discharge 2");
                    end;
                }

                field("K2 no."; rec."K2 no.")
                {
                    ApplicationArea = all;
                }
                field("Proforma Remark"; rec."Proforma Remark")
                {
                    ApplicationArea = all;
                }
            }
        }

        addafter(Freight)
        {
            field(Interest; rec.Interest)
            {
                ApplicationArea = all;
            }
        }

        addafter("POC-Sales")
        {
            group("Agent Details")
            {
                field("Agent Name"; "Agent Name")
                {
                    ApplicationArea = all;
                }
                field(Tel; Tel)
                {
                    ApplicationArea = all;
                }
                field(Fax; Fax)
                {
                    ApplicationArea = all;
                }
                field(Email; Email)
                {
                    ApplicationArea = all;
                }
                //TMY VK 20-02-2025
                field("Project Element"; "Project Element")
                {
                    ApplicationArea = all;
                    Visible = true;
                }
                //TMY VK 20-02-2025
            }
        }
        addafter(Insurance)
        {
            field("No of Equipments"; rec."No of Equipments")
            {
                ApplicationArea = All;

            }
            field("Equipment Type"; rec."Equipment Type")
            {
                ApplicationArea = all;
            }
        }

        addafter("Shipping and Billing")
        {

            group("Certification Checklist")
            {
                field("Bill of Loading (BL)"; Rec."Bill of Loading (BL)")
                {
                    ApplicationArea = All;
                }
                field("Invoice POC"; Rec."Invoice POC")
                {
                    ApplicationArea = All;
                }
                field("Packing List"; Rec."Packing List")
                {
                    ApplicationArea = All;
                }
                field("Certificate of Analysis (COA)"; Rec."Certificate of Analysis (COA)")
                {
                    ApplicationArea = All;
                }
                field("MaterialSafetyDataSheet (MSDS)"; Rec."MaterialSafetyDataSheet (MSDS)")
                {
                    ApplicationArea = All;
                }
                field("Surveyor Report"; Rec."Surveyor Report")
                {
                    ApplicationArea = All;
                }
                field("Fumigation/Heat Treatment Cert"; Rec."Fumigation/Heat Treatment Cert")
                {
                    ApplicationArea = All;
                }
                field("Certificate of Origin"; Rec."Certificate of Origin")
                {
                    ApplicationArea = All;
                }
                field("Chamber of Commerce"; Rec."Chamber of Commerce")
                {
                    ApplicationArea = All;
                }
                field(AANZFTA; Rec.AANZFTA)
                {
                    ApplicationArea = All;
                }
                field("ACFTA (Form E)"; Rec."ACFTA (Form E)")
                {
                    ApplicationArea = All;
                }
                field(AHKFTA; Rec.AHKFTA)
                {
                    ApplicationArea = All;
                }
                field("AIFTA + Carotar"; Rec."AIFTA + Carotar")
                {
                    ApplicationArea = All;
                }
                field(AJCEP; Rec.AJCEP)
                {
                    ApplicationArea = All;
                }
                field(AKFTA; Rec.AKFTA)
                {
                    ApplicationArea = All;
                }
                field("ATIGA (Form D)"; Rec."ATIGA (Form D)")
                {
                    ApplicationArea = All;
                }
                field(CPTPP; Rec.CPTPP)
                {
                    ApplicationArea = All;
                }
                field("MICECA + Carotar"; Rec."MICECA + Carotar")
                {
                    ApplicationArea = All;
                }
                field(MJEPA; Rec.MJEPA)
                {
                    ApplicationArea = All;
                }
                field(MPCEPA; Rec.MPCEPA)
                {
                    ApplicationArea = All;
                }
                field(MTFTA; Rec.MTFTA)
                {
                    ApplicationArea = All;
                }
                field(RCEP; Rec.RCEP)
                {
                    ApplicationArea = All;
                }
                field(MCFTA; Rec.MCFTA)
                {
                    ApplicationArea = All;
                }
                field("Veterinary Certificate"; Rec."Veterinary Certificate")
                {
                    ApplicationArea = All;
                }
                field("Health Certificate"; Rec."Health Certificate")
                {
                    ApplicationArea = All;
                }
                field("Radioactive Certificate"; Rec."Radioactive Certificate")
                {
                    ApplicationArea = All;
                }
                field("Phytosanitary Certificate"; Rec."Phytosanitary Certificate")
                {
                    ApplicationArea = All;
                }
                field("Certificate of Insurance"; Rec."Certificate of Insurance")
                {
                    ApplicationArea = All;
                }
                field("Cargo X-Nafeza Invoice Excel"; Rec."Cargo X-Nafeza Invoice Excel")
                {
                    ApplicationArea = All;
                }
                field("PackingDeclaration of Non-Wood"; Rec."PackingDeclaration of Non-Wood")
                {
                    ApplicationArea = All;
                }
                field("Plastic Declaration"; Rec."Plastic Declaration")
                {
                    ApplicationArea = All;
                }
                field("Product Specification"; Rec."Product Specification")
                {
                    ApplicationArea = All;
                }
                field("Halal Certificate"; Rec."Halal Certificate")
                {
                    ApplicationArea = All;
                }
                field("Shipping Certificate"; Rec."Shipping Certificate")
                {
                    ApplicationArea = All;
                }
                field("Beneficiary Certificate"; Rec."Beneficiary Certificate")
                {
                    ApplicationArea = All;
                }
                field("Kosher Certificate - Product"; Rec."Kosher Certificate - Product")
                {
                    ApplicationArea = All;
                }
                field("Kosher Certificate - Tank"; Rec."Kosher Certificate - Tank")
                {
                    ApplicationArea = All;
                }
                // tmy // ADARSH // 08-1-25

                field(Closed; rec.Closed)
                {
                    ApplicationArea = all;
                    Visible = true;
                }

                // tmy // ADARSH // 08-1-25
            }

        }


        //TMY/Samia//140823//Sales Process & TDD V1.0
        addbefore("No.")
        {
            field("Blanket Order"; Rec."Blanket Order")
            {
                ApplicationArea = all;
                trigger OnValidate()
                begin
                    if Rec."Blanket Order" = true then
                        Rec."Contract Order" := false
                    else
                        Rec."Contract Order" := true;

                end;
            }
            field("Contract Order"; Rec."Contract Order")
            {
                ApplicationArea = all;
                trigger OnValidate()
                begin
                    if Rec."Contract Order" = true then
                        Rec."Blanket Order" := false
                    else
                        Rec."Blanket Order" := true;
                end;
            }
        }

    }

    actions
    {


        addafter(MakeOrder)
        {
            action(Marking)
            {
                Caption = 'Marking';
                ApplicationArea = all;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;

                trigger OnAction()
                var
                    MarkingDocument: Page "Markings_POC-Sales";
                    MarkingRecord: Record "Marking Header_POC-Sales";
                    salesLine: record "Sales Line";
                begin

                    if MarkingRecord.Get(Rec."Marking No.") then begin
                        MarkingDocument.SetRecord(MarkingRecord);
                        MarkingDocument.Run;
                    end;
                end;
            }
            action("Sales Confirmation")
            {
                Caption = 'Sales Contract';
                ApplicationArea = all;
                Promoted = true;
                PromotedCategory = Report;
                PromotedIsBig = true;
                Image = Report2;

                trigger OnAction()
                var
                    SalesContractrep: Report "Sales Contract";
                    salesConfirmationRep: report "Sales Confirmation Sheet";
                    // SalesOrderNewRep: report "Sales Order";
                    salesHeader: Record "Sales Header";
                begin
                    salesHeader.Reset();
                    salesHeader.SetRange("No.", rec."No.");
                    salesHeader.SetRange("Document Type", rec."Document Type");
                    if salesHeader.Find('-') then begin
                        report.Run(50808, true, true, salesHeader);
                    end
                end;
            }
            action("Sales Contract")
            {
                Caption = 'Order Confirmation';
                ApplicationArea = all;
                Promoted = true;
                PromotedCategory = Report;
                PromotedIsBig = true;
                Image = Report2;

                trigger OnAction()
                var
                    SalesContractrep: Report "Sales Contract";
                    salesConfirmationRep: report "Sales Confirmation Sheet";
                    // SalesOrderNewRep: report "Sales Order";
                    salesHeader: Record "Sales Header";
                begin
                    salesHeader.Reset();
                    salesHeader.SetRange("No.", rec."No.");
                    salesHeader.SetRange("Document Type", rec."Document Type");
                    if salesHeader.Find('-') then begin
                        // rec.Modify();
                        report.Run(50802, true, true, salesHeader);
                    end
                end;
            }
            action("Sales Confirmation Sheet")
            {
                Caption = 'Sales Confirmation Sheet';
                ApplicationArea = all;
                Promoted = true;
                PromotedCategory = Report;
                PromotedIsBig = true;
                Image = Report2;

                trigger OnAction()
                var
                    SalesContractrep: Report "Sales Contract";
                    salesConfirmationRep: report "Sales Confirmation Sheet";
                    // SalesOrderNewRep: report "Sales Order";
                    salesHeader: Record "Sales Header";
                begin
                    salesHeader.Reset();
                    salesHeader.SetRange("No.", rec."No.");
                    salesHeader.SetRange("Document Type", rec."Document Type");

                    if salesHeader.Find('-') then begin
                        report.Run(50801, true, true, salesHeader);
                    end
                end;
            }
            action("Proforma Invoice")
            {
                Caption = 'Proforma Invoice';
                ApplicationArea = all;
                Promoted = true;
                PromotedCategory = Report;
                PromotedIsBig = true;
                Image = Invoice;

                trigger OnAction()
                var
                    SalesContractrep: Report "Sales Contract";
                    salesConfirmationRep: report "Sales Confirmation Sheet";
                    // SalesOrderNewRep: report "Sales Order";
                    salesHeader: Record "Sales Header";
                begin
                    salesHeader.Reset();
                    salesHeader.SetRange("No.", rec."No.");
                    salesHeader.SetRange("Document Type", rec."Document Type");
                    if salesHeader.Find('-') then begin
                        report.Run(50012, true, true, salesHeader);
                    end
                end;
            }
            action(OtherComments)
            {
                Caption = 'Other Comments';
                ApplicationArea = all;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;

                trigger OnAction()
                var
                    OtherCommentDocument: Page "Other Comments_POC-Sales";
                    OtherCommentRecord: Record "Other Comment Header_POC-Sales";
                begin
                    if OtherCommentRecord.Get(Rec."Other Comments No") then begin
                        OtherCommentDocument.SetRecord(OtherCommentRecord);
                        OtherCommentDocument.Run;
                    end
                    else
                        Message('No other comment for this blanket sales order.');
                end;
            }
        }
        modify(MakeOrder)
        {
            trigger OnBeforeAction()
            var
                myInt: Integer;
                "Sales&Rec": Record "Sales & Receivables Setup";
                "No. Series": Record "No. Series";
                SalesHEader: Record "Sales Header";
                NoSeriesMgt: codeunit "NoSeriesManagement";
                MarkingLine: Record "POC Marking Line";
                MarkingLine2: Record "POC Marking Line";

                MarkingLineForDelete: Record "POC Marking Line";
                MarkingLinePOCSales: Record "Marking Line_POC-Sales";
                NextLineNo: Integer;
            begin
                SalesHEader.Reset();
                SalesHEader.SetRange("No.", rec."No.");
                SalesHEader.SetRange("Document Type", rec."Document Type");
                if SalesHEader.FindFirst() then begin
                    SalesHEader.GetNoSeriesCode();
                    NoSeriesMgt.TestManual(SalesHEader.GetNoSeriesCode());
                end;
                // "No. Series".Reset();
                // "No. Series".SetFilter(Description, '%1', 'Sales Order');
                // if "No. Series".FindFirst() then
                //     if page.RunModal(Page::"No. Series", "No. Series") = Action::LookupOK then "Sales&Rec".get();
                // // "Sales&Rec"."Order Nos." := "No. Series".Code;
                // "Sales&Rec".Validate("Order Nos.","No. Series".Code);
                // IF "Sales&Rec"."Order Nos." = "No. Series".Code THEN
                // "Sales&Rec".Modify();
            end;
        }

    }
    trigger OnAfterGetcurrRecord()
    var
        // myInt: Integer;
        SalesLine: Record "Sales Line";

    begin
        if rec."Sum Line" <> 0 then
            Rec."Sum Line" := 0;
        SalesLine.Reset();
        SalesLine.SetRange("Document No.", rec."No.");
        SalesLine.SetRange("Document Type", rec."Document Type");
        if SalesLine.FindFirst() then
            repeat
                rec."Sum Line" += SalesLine."Line Amount";
                rec.Modify();

            until SalesLine.Next() = 0;
    end;

    var
        CpoEditable: Boolean;
        RpsEditable: Boolean;
        CpkoEditable: Boolean;

        OthersEditable: Boolean;
        OthersEditable2: Boolean;
}

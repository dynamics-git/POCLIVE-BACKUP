pageextension 50002 "Sales Order_POC-Sales" extends "Sales Order"
{
    layout
    {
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
        addafter("Sell-to Country/Region Code")
        {
            
            field("Country Name"; "Country Name")
            {
                ApplicationArea = all;
            }
        }
        modify("No.")
        {
            ApplicationArea = all;
            Visible = true;
        }
        // addafter("Bill-to Country/Region Code")
        // {
        //     field("Country Name"; rec."Country Name")
        //     {
        //         ApplicationArea = all;
        //         // Editable = false;
        //     }
        // }
        addafter(Status)
        {
            field("Custom Info"; Rec."Custom Info")
            {
                ApplicationArea = all;
            }
            /*  field("Currency Code POC"; Rec."Currency Code")
             {
                 ApplicationArea = all;
             } */
            field("Payment Terms Code POC"; Rec."Payment Terms Code")
            {
                ApplicationArea = all;
                // trigger OnValidate()
                // begin
                //     Rec.validate("Control Page Update", false);
                //     checkLCReciving();

                // end;
            }
        }
        addafter("Shipment Method Code")
        {
            field("Incoterm Destination"; Rec."Incoterm Destination")
            {
                ToolTip = 'Specifies the value of the Incoterm Destination field.';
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
            field("Incoterm Year"; rec."Incoterm Year")
            {
                ApplicationArea = all;
            }
        }
        /*  modify("Currency Code")
         {
             Visible = false;
         } */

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
            ShowMandatory = true; //TMY-ashik-8-oct-2024 bug 368
        }

        addafter(General)
        {
            group("POC-Sales")
            {
                field("TBA Listing"; Rec."TBA Listing")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the TBA Listing field.';
                }
                field("Combine Refer No."; "Combine Refer No.")
                {
                    ApplicationArea = all;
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
                field("Equipment"; rec."Equipment")
                {
                    // ApplicationArea = all;

                }
                field("Marking No."; Rec."Marking No.")
                {
                    ApplicationArea = All;
                    ShowMandatory = true;//TMY-ashik-8-oct-2024 bug 368
                    // trigger OnLookup(var Text: Text): Boolean
                    // var
                    //     Marking: Record "Marking Header_POC-Sales";
                    // begin
                    //     //Samia

                    //     Marking.Reset();
                    //     // if Marking.FindFirst() then begin
                    //     if Page.RunModal(Page::"Marking List_POC-Sales", Marking) = Action::LookupOK then Rec."Marking No." := Marking."Marking No."
                    //     //TMY/Samia//210923
                    //     // end;
                    //     //
                    // end;
                }
                field("Specification ID"; Rec."Specification ID")
                {
                    ApplicationArea = All;
                    Visible = false; //TMY/Samia//210923
                    ToolTip = 'Specifies the value of the Specification ID field.';
                    trigger OnLookup(var Text: Text): Boolean
                    var
                        Specification: Record "Specification Header";
                        SalesLine: Record "Sales Line";
                    begin
                        Specification.Reset();
                        if Specification.FindFirst() then begin
                            if Page.RunModal(Page::"Specification List", Specification) = Action::LookupOK then begin
                                Rec."Specification ID" := Specification."Spec ID";
                                if rec."Specification ID" <> xRec."Specification ID" then begin
                                    SalesLine.Reset();
                                    SalesLine.SetRange("Document No.", Rec."No.");
                                    if SalesLine.FindFirst() then begin
                                        repeat
                                            SalesLine."Spec ID" := Rec."Specification ID";
                                            SalesLine.Modify();
                                        until SalesLine.Next() = 0;
                                        CurrPage.SalesLines.Page.UpdatePage();
                                    end;
                                end;
                            end;
                        end;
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
                            OthersEditable := true
                        else
                            OthersEditable := false;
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
                //TMY/Samia//210923
                field(Others; Rec.Others)
                {
                    ApplicationArea = All;
                    Editable = OthersEditable; //TMY/Samia//260923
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
                field(Packing; Rec.Packing)
                {
                    ApplicationArea = All;
                    // Caption = 'Packing Types';
                    // trigger OnLookup(var Text: Text): Boolean
                    // var
                    //     Packings: Record Packings;
                    //     SCO: Record "SalesCall-offHdr_POC-Log_Shp";
                    // begin
                    //     if Page.RunModal(Page::"Packing List", Packings) = Action::LookupOK then begin
                    //         Rec.Packing := Packings.Code;
                    //         // Rec."Packing Description" := Packings.Description; //TMY/200324 //As per Prem user will manually insert Packing Description
                    //         // SCO.Reset();
                    //         // SCO.SetRange("Sales Order No.", Rec."No.");
                    //         // if SCO.FindSet() then
                    //         //     repeat
                    //         //         SCO."Packing Description" := Packings.Description;
                    //         //         SCO.Modify();
                    //         //     until SCO.Next() = 0;
                    //     end;

                    // end;
                }
                field("Packing Description"; Rec."Packing Description")
                {
                    ApplicationArea = All;
                    trigger OnValidate()
                    var
                        SCO: Record "SalesCall-offHdr_POC-Log_Shp";
                    begin
                        SCO.Reset();
                        SCO.SetRange("Sales Order No.", Rec."No.");
                        if SCO.FindSet() then
                            repeat
                                SCO."Packing Description" := Rec."Packing Description";
                                SCO.Modify();
                            until SCO.Next() = 0;
                    end;
                }
                field("Other Comments No"; Rec."Other Comments No")
                {
                    ApplicationArea = All;
                    Editable = true;
                    ShowMandatory = true;//TMY-ashik-8-oct-2024 bug 368
                    // trigger OnLookup(var Text: Text): Boolean
                    // var
                    //     OtherComments: Record "Other Comment Header_POC-Sales";
                    // begin
                    //     //Samia
                    //     OtherComments.Reset();
                    //     // if OtherComments.FindFirst() then begin
                    //     if Page.RunModal(Page::"Other Comment List_POC-Sales ", OtherComments) = Action::LookupOK then Rec."Other Comments No" := OtherComments."Other Comment No"
                    //     //TMY/Samia//210923
                    //     // end;
                    //     //
                    // end;
                }
                field("Proforma Remark"; rec."Proforma Remark")
                {
                    ApplicationArea = all;
                }
                //Samia
                field(Type; Rec.Type)
                {
                    ApplicationArea = All;
                    ShowMandatory = true; //TMY/Samia//260923
                }
                //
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

                field(RSPO; Rec.RSPO)
                {
                    ApplicationArea = All;
                    Editable = true;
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
                field("RSPO Certification No."; Rec."RSPO Certification No.")
                {
                    ApplicationArea = All;
                    Editable = true;
                }
                field("RSPO Expiry Date"; Rec."RSPO Expiry Date")
                {
                    ApplicationArea = All;
                    Editable = true;
                }

                field("RSPO MB"; rec."RSPO MB")
                {
                    ApplicationArea = all;
                    Editable = true;
                    trigger OnValidate()
                    begin
                        if rec."RSPO MB" = true then
                            rec."RSPO SG" := false;
                    end;
                }
                field("RSPO SG"; rec."RSPO SG")
                {
                    ApplicationArea = all;
                    Editable = true;
                    trigger OnValidate()
                    begin
                        if rec."RSPO SG" = true then rec."RSPO MB" := false;
                    end;
                }
                field("Sample Boolean"; "Sample Boolean")
                {
                    ApplicationArea = all;
                    Editable = true;
                }

                field("Shipping Date"; Rec."Shipping Date")
                {
                    ApplicationArea = All;
                    Editable = true;
                }
                field("Shipment Period"; Rec."Shipment Period")
                {
                    ApplicationArea = All;
                    Editable = true;
                }
                field("Port of Loading"; Rec."Port of Loading")
                {
                    ApplicationArea = All;
                    Editable = true;
                    // trigger OnLookup(var Text: Text): Boolean
                    // var
                    //     Ports: Record "Port_POC-Log_Shp";
                    // begin
                    //     if Page.RunModal(Page::"Port List_POC-Log_Shp", Ports) = Action::LookupOK then begin
                    //         Rec."Port of Loading" := Ports.Code;
                    //     end;
                    // end;
                }
                field("Port of Discharge"; Rec."Port of Discharge")
                {
                    ApplicationArea = All;
                    Editable = true;
                    // trigger OnLookup(var Text: Text): Boolean
                    // var
                    //     Ports: Record "Port_POC-Log_Shp";
                    // begin
                    //     if Page.RunModal(Page::"Port List_POC-Log_Shp", Ports) = Action::LookupOK then begin
                    //         Rec."Port of Discharge" := Ports.Code;
                    //     end;
                    // end;
                }
                field("Port of Discharge 2"; Rec."Port of Discharge 2")
                {
                    ApplicationArea = All;
                    Editable = true;
                    // trigger OnLookup(var Text: Text): Boolean
                    // var
                    //     Ports: Record "Port_POC-Log_Shp";
                    // begin
                    //     if Page.RunModal(Page::"Port List_POC-Log_Shp", Ports) = Action::LookupOK then begin
                    //         Rec."Port of Discharge 2" := Ports.Code;
                    //     end;
                    // end;
                }

                field("K2 no."; rec."K2 no.")
                {
                    ApplicationArea = all;
                }
                field("Order Type"; Rec."Order Type")
                {
                    ApplicationArea = All;
                }
                field(Name; Rec.Name)
                {
                    ApplicationArea = All;
                    Visible = false;
                }
                field("LC Details"; rec."LC Details")
                {
                    ApplicationArea = all;
                    Editable = true;
                    MultiLine = true;

                    // Width = 10000;


                }
                //TMY ADARSH 22-1-25

                field("LC Details 2"; "LC Details 2")
                {
                    ApplicationArea = all;
                    Editable = true;
                    MultiLine = true;
                }
                //TMY ADARSH 22-1-25

                //TMY VK 20-02-2025
                field("Project Element"; "Project Element")
                {
                    ApplicationArea = all;
                }
                //TMY VK 20-02-2025
            }




        }
        modify("Your Reference")
        {
            //PMS 74
            //TMY/Samia//030123
            Caption = 'Customer PO';
            //
        }
        addafter(Insurance)
        {
            field("No of Equipments"; rec."No of Equipments")
            {
                ApplicationArea = all;
                ShowMandatory = true;//TMY-ashik-8-oct-2024 bug 368
            }
            field("Equipment Type"; "Equipment Type")
            {
                ApplicationArea = all;
                ShowMandatory = true;//TMY-ashik-8-oct-2024 bug 368
            }
        }
        addafter("Your Reference")
        {
            field("Customer PO Date"; Rec."Customer PO Date")
            {
                ApplicationArea = All;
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
            }
        }

        // tmy // adarsh / 9-1-25

        addafter("Company Bank Account Code")
        {
            field("Intermediary Bank Acc. Code "; "Intermediary Bank Acc. Code ")
            {
                ApplicationArea = all;
            }
        }
        // tmy // adarsh / 9-1-25



        addafter("Sell-to Customer No.")
        {
            field("Credit Limit Exceeded"; Rec."Credit Limit Exceeded")
            {
                ApplicationArea = all;
                Editable = false;
            }
            field("LC Received"; Rec."LC Received")
            {
                ApplicationArea = all;
                Editable = false;
            }
            field("LC No."; Rec."LC No.")
            {
                ApplicationArea = all;
                Editable = rec."LC Received";
            }
            field("Over Insurance"; Rec."Overdue Shipment")
            {
                ApplicationArea = all;
                Editable = false;
            }
            // tmy // ADARSH // 08-1-25

            field(Closed; rec.Closed)
            {
                ApplicationArea = all;
            }


        }
        addafter("Promised Delivery Date")
        {
            // tmy // ADARSH // 08-1-25
            field("Requested Delivery Date Custom"; rec."Requested Delivery Date Custom")
            {
                ApplicationArea = all;
            }
        }
        modify("Requested Delivery Date")
        {
            Visible = false;
        }
    }

    actions
    {
        modify(SendApprovalRequest)
        {
            trigger OnBeforeAction()
            var
                Cust: Record Customer;
                CLE: Record "Cust. Ledger Entry";
                DueAmt: Decimal;
            begin
                exit;
                Cust.get(Rec."Bill-to Customer No.");
                Cust.CalcFields("Balance (LCY)");
                DueAmt := 0;
                CLE.Reset();
                CLE.SetCurrentKey("Customer No.", "Posting Date");
                CLE.SetRange("Customer No.", Cust."No.");
                CLE.setfilter("Posting Date", '%..1', Rec."Document Date");
                if CLE.FindSet() then
                    repeat
                        DueAmt += CLE."Amount (LCY)";
                    until CLE.Next() = 0;

                if not (Cust."Balance (LCY)" < Cust."Credit Limit (LCY)") and (DueAmt = 0) then
                    Error('Check Balance');
                if (Cust."Balance (LCY)" > Cust."Credit Limit (LCY)") then
                    Rec.Status := Rec.Status::"Pending Approval";
                if (Cust."Balance (LCY)" > Cust."Credit Limit (LCY)") and (DueAmt <> 0) then
                    Rec.Status := Rec.Status::"Pending Approval";
                //Credit Limit change is not trackable
            end;
        }


        addafter("Create Inventor&y Put-away/Pick")
        {
            action(OtherComments)
            {
                Caption = 'Other Comments';
                ApplicationArea = all;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                Image = ViewComments;
                // TMY ADARSH / 11-3-25 New Other comment report with SO no
                trigger OnAction()
                var
                    OtherComment: Record "POC Other Comments Table";
                    OtherComment2: Record "POC Other Comments Table";

                    OtherCommentForDelete: Record "POC Other Comments Table";
                    // OtherCommentPOCSales: Record "Marking Line_POC-Sales";
                    OtherCommentPOCSales: Record "Other Comment Line_POC-Sales ";

                    NextLineNo: Integer;
                begin
                    OtherComment2.Reset();
                    OtherComment2.SetRange("Document Type", Rec."Document Type");
                    OtherComment2.SetRange("No.", Rec."No.");
                    if OtherComment2.FindFirst() then begin
                        if Page.RunModal(Page::"POC Other Comments Sheet", OtherComment2) = Action::LookupOK then Rec."No." := OtherComment2."No."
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
                            if Page.RunModal(Page::"POC Other Comments Sheet", OtherComment2) = Action::LookupOK then Rec."No." := OtherComment2."No."
                        end
                        else
                            Message('No Data Found.');
                    end;
                end;
                //                
            }
            // TMY ADARSH / 11-3-25 New Other comment report with SO no


            action(Marking)
            {
                Caption = 'Marking';
                ApplicationArea = all;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                Image = Document; //Samia

                //Samia
                // trigger OnAction()
                // var
                //     MarkingHeader: Record "Marking Header_POC-Sales";
                // begin
                //     MarkingHeader.Reset();
                //     MarkingHeader.SetRange("Marking No.", Rec."Marking No.");
                //     if MarkingHeader.FindFirst() then begin
                //         if Page.RunModal(Page::"Markings_POC-Sales", MarkingHeader) = Action::LookupOK then Rec."Marking No." := MarkingHeader."Marking No."
                //     end
                //     else
                //         Message('Marking No. does not exist.');
                // end;
                //Samia

                //TMY-ashik-1/11/2025
                trigger OnAction()
                var
                    MarkingLine: Record "POC Marking Line";
                    MarkingLine2: Record "POC Marking Line";

                    MarkingLineForDelete: Record "POC Marking Line";
                    MarkingLinePOCSales: Record "Marking Line_POC-Sales";
                    NextLineNo: Integer;
                begin
                    InsertnewMarking();
                end;
            }
            action(Checklist)
            {
                Caption = 'Checklist';
                ApplicationArea = all;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;

                trigger OnAction()
                begin
                    Message('button for Checklist function');
                end;
            }
        }
        addafter("O&rder")
        {
            action(Report)
            {
                Caption = 'Sales Order New';
                ApplicationArea = all;
                Promoted = true;
                PromotedCategory = Report;
                PromotedIsBig = true;
                Image = Report;

                trigger OnAction()
                var
                    SalesContractrep: Report "Sales Contract";
                    salesConfirmationRep: report "Sales Confirmation Sheet";
                    // SalesOrderNewRep: report "Sales Order";
                    salesHeader: Record "Sales Header";
                begin
                    salesHeader.Reset();
                    salesHeader.SetRange("No.", rec."No.");
                    if salesHeader.Find('-') then begin
                        report.Run(50823, true, true, salesHeader); //50801
                    end
                end;
            }
            action("Sales Confirmation")
            {
                Caption = 'Sales Confirmation New';
                ApplicationArea = all;
                Promoted = true;
                PromotedCategory = Report;
                PromotedIsBig = true;
                Image = Report2;
                Visible = false;

                trigger OnAction()
                var
                    SalesContractrep: Report "Sales Contract";
                    salesConfirmationRep: report "Sales Confirmation Sheet";
                    // SalesOrderNewRep: report "Sales Order";
                    salesHeader: Record "Sales Header";
                begin
                    salesHeader.Reset();
                    salesHeader.SetRange("No.", rec."No.");
                    if salesHeader.Find('-') then begin
                        report.Run(50808, true, true, salesHeader);
                    end
                end;
            }
            action("Sales Contract")
            {
                Caption = 'Sales Contract';
                ApplicationArea = all;
                Promoted = true;
                PromotedCategory = Report;
                PromotedIsBig = true;
                Image = Report2;
                Visible = false;

                trigger OnAction()
                var
                    SalesContractrep: Report "Sales Contract";
                    salesConfirmationRep: report "Sales Confirmation Sheet";
                    // SalesOrderNewRep: report "Sales Order";
                    salesHeader: Record "Sales Header";
                begin
                    salesHeader.Reset();
                    salesHeader.SetRange("No.", rec."No.");
                    if salesHeader.Find('-') then begin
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
                Visible = false;

                trigger OnAction()
                var
                    SalesContractrep: Report "Sales Contract";
                    salesConfirmationRep: report "Sales Confirmation Sheet";
                    // SalesOrderNewRep: report "Sales Order";
                    salesHeader: Record "Sales Header";
                begin
                    salesHeader.Reset();
                    salesHeader.SetRange("No.", rec."No.");
                    if salesHeader.Find('-') then begin
                        report.Run(50801, true, true, salesHeader);
                    end
                end;
            }
        }

        // TMY Adarsh // 24-08-24
        // modify(ProformaInvoice)
        // {
        //     trigger OnBeforeAction()
        //     var
        //         // SingleInst: Codeunit "Single Instance";
        //         // SOrderNo: code[20];
        //         salesorder: Record "Sales Header";
        //     begin
        //         // SOrderNo := SingleInst.Getvalue();
        //         // salesorder.Reset();
        //         rec.SetRange("No.", rec."No.");
        //         // salesorder.SetRange("LC Report", rec."LC Report");
        //         rec.SetRange("Document Type", rec."Document Type");
        //         rec.SetRange("Bill-to Customer No.", rec."Bill-to Customer No.");
        //         if rec.FindFirst() then begin
        //             Report.Runmodal(50002, true, false, rec);
        //         end
        //     end;

        // }
        // TMY Adarsh // 24-08-24

        modify("Create &Warehouse Shipment")
        {
            trigger OnBeforeAction()
            var
                PaymentTerms: Record "Payment Terms";
            begin

                IF Rec."Credit Limit Exceeded" then
                    Error('This customer credit limit is exceeded.');
                IF Rec."Overdue Shipment" then
                    Error('Overdue Shipment is enabled. You can not proceed for shipment.');
                // IF Rec."Payment Terms Code" <> '' then begin
                //     IF NOT Rec."LC Received" then
                //         Error('LC not received.');
                //     IF (Rec."LC Received") AND (Rec."LC No." = '') then
                //         Error('LC No. cannot be blank.');
                // end Else
                //     Error('Payment Term Code does not exist.');


                IF Rec."Payment Terms Code" <> '' then begin
                    PaymentTerms.Reset();
                    PaymentTerms.SetRange(Code, Rec."Payment Terms Code");
                    IF PaymentTerms.FindFirst() then begin
                        IF PaymentTerms."LC Received" then begin
                            IF NOT Rec."LC Received" then
                                Error('LC not received.');
                            IF (Rec."LC Received") AND (Rec."LC No." = '') then
                                Error('LC No. cannot be blank.');

                        end;
                    end;
                end;








            end;
        }

    }

    trigger OnAfterGetCurrRecord()
    var
        salesLine: Record "Sales Line";
        Equip: text[20];
        recEquip: record "Equipment Type_POC-Log_Shp";
        SingleIns: Codeunit "Single Instance";
    begin
        rec."LC Report" := false;
        SingleIns.SetValue(rec."No.");

        if rec."Payment Terms Code" = 'LCS' then
            rec."LC Report" := true;

        salesLine.Reset();
        salesLine.SetRange("Document No.", rec."No.");
        if salesLine.FindFirst() then begin

            rec."Equipment" := (salesLine.Equipment);
            recEquip.Reset();
            recEquip.SetRange(Code, rec.Equipment);
            if recEquip.FindFirst() then
                rec."Equipment Type" := recEquip.Type;



            // IF Not Rec."Control Page Update" then begin
            //     // checkCreditLimite();
            //     CheckCreditLimit();
            //     checkLCReciving();
            //     CheckOverdueShipment();
            //     Rec.validate("Control Page Update", false);
            // end;

        end;
    end;

    trigger OnModifyRecord(): Boolean
    begin
        // IF Not Rec."Control Page Update" then begin
        // checkCreditLimite();
        // CheckCreditLimit();
        // checkLCReciving();
        // CheckOverdueShipment();
        // Rec.validate("Control Page Update", false);
        // rec."Control Page Update" := false;
        // end;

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
        MarkingLine2.SetRange("Document Type", Rec."Document Type");
        MarkingLine2.SetRange("No.", Rec."No.");
        if MarkingLine2.FindFirst() then begin
            if Page.RunModal(Page::"POC Marking Line Sheet", MarkingLine2) = Action::LookupOK then Rec."No." := MarkingLine2."No."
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
                if Page.RunModal(Page::"POC Marking Line Sheet", MarkingLine2) = Action::LookupOK then Rec."No." := MarkingLine2."No."
            end
            else
                Message('No Data Found.');
        end;
    end;



    // TMY ADARSH 3-7-24

    // procedure GetWorkDescription(): Text
    // var
    //     TypeHelper: Codeunit "Type Helper";
    //     InStream: InStream;
    // begin
    //     rec."LC Details".CreateInStream(InStream, TEXTENCODING::UTF8);
    //     exit(TypeHelper.ReadAsTextWithSeparator(InStream, TypeHelper.LFSeparator));
    // end;

    // TMY ADARSH 3-7-24



    // local procedure checkCreditLimite()
    // var
    //     customer: Record customer;
    //     SalesLines: Record "Sales Line";
    //     SalesOrderAmount: Decimal;
    // begin
    //     SalesOrderAmount := 0;

    //     IF Rec."Sell-to Customer No." <> '' then begin
    //         SalesLines.Reset();
    //         SalesLines.SetRange("Document No.", Rec."No.");
    //         SalesLines.SetRange("Document Type", SalesLines."Document Type"::Order);
    //         If SalesLines.FindSet() then
    //             repeat
    //                 SalesOrderAmount += SalesLines."Amount Including VAT";

    //             Until SalesLines.Next() = 0;



    //         customer.Reset();
    //         customer.SetRange("No.", rec."Sell-to Customer No.");
    //         if customer.FindFirst() then begin
    //             IF (Customer."Credit Limit (LCY)" <= SalesOrderAmount) Then //200 <= 100
    //                 Rec.Validate("Credit Limit Exceeded", true)
    //             Else IF (Customer."Credit Limit (LCY)" > 0) AND (SalesOrderAmount = 0) Then
    //                 Rec.Validate("Credit Limit Exceeded", True)
    //             Else
    //                 Rec.Validate("Credit Limit Exceeded", false);
    //         end;


    //     end;


    // end;

    // local procedure CheckCreditLimit()
    // var
    //     CustCheckCrLimit: Codeunit "Cust-Check Cr. Limit";
    //     SalesLine: Record "Sales Line";
    // begin
    //     SalesLine.Reset();
    //     SalesLine.SetRange("Document No.", Rec."No.");
    //     SalesLine.SetRange("Document Type", SalesLine."Document Type"::Order);
    //     IF SalesLine.FindSet() then begin
    //         IF CustCheckCrLimit.SalesHeaderCheck(Rec) then
    //             Rec.Validate("Credit Limit Exceeded", true)
    //         else
    //             Rec.Validate("Credit Limit Exceeded", false);

    //     end
    //     else
    //         Rec.Validate("Credit Limit Exceeded", false);


    // end;

    // local procedure checkLCReciving()
    // var
    //     PaymentTerms: Record "Payment Terms";
    // begin
    //     IF Rec."Payment Terms Code" <> '' then begin
    //         PaymentTerms.Reset();
    //         PaymentTerms.SetRange(Code, Rec."Payment Terms Code");
    //         If PaymentTerms.FindFirst() then begin
    //             IF PaymentTerms."LC Received" = true then begin
    //                 Rec.Validate("LC Received", true);
    //             end
    //             else begin
    //                 Rec.Validate("LC Received", false);
    //             end;
    //         end;
    //     end
    //     Else
    //         Rec.Validate("LC Received", false);

    // end;

    // local procedure CheckOverdueShipment()
    // var
    //     CustLedgerEnty: Record "Cust. Ledger Entry";
    //     Customer: Record Customer;
    //     IsOverdueInvoice: Boolean;
    // begin
    //     IsOverdueInvoice := false;
    //     CustLedgerEnty.Reset();
    //     CustLedgerEnty.SetRange("Document Type", CustLedgerEnty."Document Type"::Invoice);
    //     CustLedgerEnty.SetRange("Customer No.", Rec."Sell-to Customer No.");
    //     CustLedgerEnty.SetFilter("Due Date", '<%1', WorkDate());
    //     IF CustLedgerEnty.FindFirst() then begin
    //         Rec.Validate("Overdue Shipment", true);
    //         IsOverdueInvoice := true;
    //         // Error('This customer has a overdue invoice.');
    //     end
    //     else begin
    //         Rec.Validate("Overdue Shipment", false);
    //         IsOverdueInvoice := false;
    //     end;

    // end;

    var
        CpoEditable: Boolean;
        RpsEditable: Boolean;
        CpkoEditable: Boolean;

        OthersEditable: Boolean;

}


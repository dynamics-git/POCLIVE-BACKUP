page 60000 "Purchase Requisition Document"
{
    Caption = 'Purchase Requisition';
    PageType = Document;
    SourceTable = "Purchase Requisition Header";

    layout
    {
        area(FactBoxes)
        {
            part(Attachments; "Document Attachment Factbox")
            {
                ApplicationArea = all;
                Caption = 'Attachments';
                SubPageLink = "Table ID" = const(60000),
                    "No." = field("No."), "Document Type" = field("Document Type");
            }
            systempart(Links; Links)
            {
                ApplicationArea = RecordLinks;
            }
            systempart(Notes; Notes)
            {
                ApplicationArea = Notes;
            }
        }

        area(content)
        {
            group(General)
            {

                field("No."; Rec."No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the No. field.';

                    trigger OnAssistEdit()
                    begin
                        rec.AssistEdit(xRec);
                        CurrPage.Update();
                    end;
                }
                field("Document Type"; Rec."Document Type")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Document Type field.';
                    Editable = DocEditable;
                }
                field("Requisition Date"; Rec."Requisition Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Requisition Date field.';
                }
                field(Status; Rec.Status)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Status field.';
                    Editable = StatusEditable;
                }

                field("Conversion Type"; Rec."Conversion Type")
                {
                    ApplicationArea = All;
                    Editable = ConverEditable;

                }
                field("Creation No Series"; Rec."Creation No Series")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Creation No Series field.';
                    TableRelation = "No. Series".Code;
                }
                field("PR Doc Status"; Rec."PR Doc Status")
                {
                    ApplicationArea = All;
                    Editable = PREditable;
                }

                field("Purchase Type"; Rec."Purchase Type")
                {
                    ApplicationArea = All;
                }
                field("Department Code"; Rec."Department Code")
                {
                    ApplicationArea = All;
                    trigger OnLookup(var Text: Text): Boolean
                    var
                        GLS: Record "General Ledger Setup";
                        DV: Record "Dimension Value";
                    begin
                        GLS.Get();
                        DV.Reset();
                        DV.SetRange("Dimension Code", GLS."Shortcut Dimension 8 Code");
                        if DV.FindSet() then begin
                            if Page.RunModal(Page::"Dimension Values", DV) = Action::LookupOK then Rec."Department Code" := DV.Code;
                        end;
                    end;
                }
            }

            part(PRsubform; "Purchase Requisition Subform")
            {
                ApplicationArea = All;
                Editable = PageEditable;
                SubPageLink = "Document No." = field("No.");
            }


            field("Total Amount"; Rec."Total Amount")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the total value of the Amount field.';
                Editable = false;
            }
        }
    }
    actions
    {
        area(Reporting)
        {
            action("Purchase Requisition")
            {
                ApplicationArea = all;
                Promoted = true;
                PromotedIsBig = true;
                PromotedCategory = Report;
                Image = Report2;

                trigger OnAction()
                var
                    PurchReqDocRep: report "Purchase Requisition";
                    PurchReq: record "Purchase Requisition Header";
                begin
                    PurchReq.Reset();
                    PurchReq.SetRange("No.", rec."No.");
                    if PurchReq.find('-') then begin
                        Report.Run(50803, true, true, PurchReq);
                    end;
                end;
            }
        }
        //TMY/Samia//211123//POC Bug Tracking-v1.0
        area(Navigation)
        {
            group("Purchase Documents")
            {
                action("Purchase Quote Documents")
                {
                    ApplicationArea = All;
                    Image = Quote;

                    trigger OnAction()
                    var
                        PurchQuoteHeader: Record "Purchase Header";
                        PurchQuote: Page "Purchase Quotes";
                    begin
                        PurchQuoteHeader.SetRange("PR No.", Rec."No.");
                        PurchQuoteHeader.SetRange("Document Type", PurchQuoteHeader."Document Type"::Quote);
                        PurchQuote.SetTableView(PurchQuoteHeader);
                        PurchQuote.Editable := true;
                        PurchQuote.Run();
                    end;
                }
                action("Purchase Order Documents")
                {
                    ApplicationArea = All;
                    Image = Order;

                    trigger OnAction()
                    var
                        PurchOrderHeader: Record "Purchase Header";
                        PurchOrder: Page "Purchase Order List";
                    begin
                        PurchOrderHeader.SetRange("PR No.", Rec."No.");
                        PurchOrderHeader.SetRange("Document Type", PurchOrderHeader."Document Type"::Order);
                        PurchOrder.SetTableView(PurchOrderHeader);
                        PurchOrder.Editable := true;
                        PurchOrder.Run();
                    end;
                }
            }
        }
        //
        area(Processing)
        {
            group(Action13)
            {
                Caption = 'Release';
                Image = ReleaseDoc;
                Visible = Rec.Status <> Rec.Status::"Pending Approval";

                action("Release")
                {
                    ApplicationArea = All;
                    Caption = 'Release';
                    Image = ReleaseDoc;

                    trigger OnAction();
                    var
                        PRLine: Record "Purchase Requisition Line";
                        PRHdr: Record "Purchase Requisition Header";
                    begin
                        if Rec.Status <> Rec.Status::Released then Rec.Status := Rec.Status::Released;
                        PRLine.Reset();
                        PRLine.SetRange("Document No.", PRHdr."No.");
                        if PRLine.FindSet() then
                            repeat
                                PRLine.Status := PRLine.Status::Released;
                                PRLine.Modify();
                            until PRLine.Next = 0;
                    end;
                }
                action("Reopen")
                {
                    ApplicationArea = All;
                    Caption = 'Reopen';
                    Image = ReOpen;


                    trigger OnAction();
                    var
                        PRLine: Record "Purchase Requisition Line";
                        PRHdr: Record "Purchase Requisition Header";
                    begin
                        if Rec.Status <> Rec.Status::Open then Rec.Status := Rec.Status::Open;
                        PRLine.Reset();
                        PRLine.SetRange("Document No.", PRHdr."No.");
                        if PRLine.FindSet() then
                            repeat
                                PRLine.Status := PRLine.Status::Open;
                                PRLine.Modify();
                            until PRLine.Next = 0;

                    end;
                }
                action("Close") //TMY / AYAN / 281024 / BUG378 - Purch Req Close - OnHold
                {
                    // ApplicationArea = All;
                    Caption = 'Close';
                    Image = Close;
                    Visible = false;
                    trigger OnAction();
                    begin
                        if Rec.CloseDoc() then
                            CurrPage.Close();
                    end;
                }
            }

            action("Make Order")
            {
                ApplicationArea = Suite;
                Caption = 'Make Order';
                Image = Document;

                trigger OnAction()
                var
                    PRtoPO: Codeunit "Requisition to Order";
                    ReqLine: Record "Purchase Requisition Line";
                    PRApprovalSetup: Record "Purchase Req Approval Setup";

                begin
                    IF Rec."Creation No Series" = '' then Error('Please select a No Series for make Order.');
                    IF Rec."Conversion Type" <> Rec."Conversion Type"::PO Then Error('Conversion type is not PO');

                    IF (rec.Status = rec.Status::Approved) OR (rec.Status = rec.Status::Released) then begin
                        ReqLine.Reset();
                        ReqLine.SetRange("Document No.", Rec."No.");
                        If ReqLine.FindSet() then
                            PRtoPO.CreateOrder(Rec, ReqLine);
                    end
                    else IF Rec.Status = Rec.Status::Open then begin
                        PRApprovalSetup.Reset();
                        PRApprovalSetup.SetRange("Document Type", PRApprovalSetup."Document Type"::Requisition);
                        PRApprovalSetup.SetRange("User Id", Rec."Created By");
                        IF not PRApprovalSetup.FindFirst() then begin
                            ReqLine.Reset();
                            ReqLine.SetRange("Document No.", Rec."No.");
                            If ReqLine.FindSet() then
                                PRtoPO.CreateOrder(Rec, ReqLine);
                        end
                        else
                            Error('Approval setup is missing.');

                    end else
                        Error('Docuement status is not approved.');

                end;
            }
            action("Make Quote")
            {
                ApplicationArea = Suite;
                Caption = 'Make Quote';
                Image = Document;

                trigger OnAction()
                var
                    PRtoPQ: Codeunit "Requisition to Quote";
                    ReqLine: Record "Purchase Requisition Line";
                    PRApprovalSetup: Record "Purchase Req Approval Setup";
                begin
                    IF Rec."Creation No Series" = '' then Error('Please select a No Series for make Quote.');
                    IF Rec."Conversion Type" <> Rec."Conversion Type"::PQ Then Error('Conversion type is not PQ');

                    IF (rec.Status = rec.Status::Approved) OR (rec.Status = rec.Status::Released) then begin
                        ReqLine.Reset();
                        ReqLine.SetRange("Document No.", Rec."No.");
                        If ReqLine.FindSet() then
                            PRtoPQ.CreateQuote(Rec, ReqLine);
                    end
                    else IF Rec.Status = Rec.Status::Open then begin
                        PRApprovalSetup.Reset();
                        PRApprovalSetup.SetRange("Document Type", PRApprovalSetup."Document Type"::Requisition);
                        PRApprovalSetup.SetRange("User Id", Rec."Created By");
                        IF not PRApprovalSetup.FindFirst() then begin
                            ReqLine.Reset();
                            ReqLine.SetRange("Document No.", Rec."No.");
                            If ReqLine.FindSet() then
                                PRtoPQ.CreateQuote(Rec, ReqLine);
                        end
                        else
                            Error('Approval setup is missing.');


                    end
                    else
                        Error('Docuement status is not approved.');
                end;
            }
            action("Quote Comparison")
            {
                ApplicationArea = All;
                Image = Quote;

                trigger OnAction()
                var
                    PurchQuoteLine: Record "Purchase Line";
                    PRQuoteComp: Page "PurchaseReqQuoteComparison";
                begin
                    PurchQuoteLine.SetRange("PR No.", Rec."No.");
                    PurchQuoteLine.SetRange("Document Type", PurchQuoteLine."Document Type"::Quote);
                    PRQuoteComp.SetTableView(PurchQuoteLine);
                    PRQuoteComp.Editable := true;
                    PRQuoteComp.Run();
                end;
            }
            group(Approval)
            {
                Caption = 'Request Approval';

                action("Send A&pproval Request")
                {
                    ApplicationArea = Basic, Suite;
                    Image = SendApprovalRequest;

                    trigger OnAction()
                    var
                        PurchReqLine: Record "Purchase Requisition Line";
                    begin
                        PurchReqLine.Reset();
                        PurchReqLine.SetRange("Document No.", rec."No.");
                        if PurchReqLine.FindFirst() then
                            ApprovalMgmtPR1.SendApprovalForPurchaseRequisition(Rec);
                    end;

                }
                action("Cancel Approval Re&quest")
                {
                    ApplicationArea = Basic, Suite;
                    Image = CancelApprovalRequest;
                    Visible = Rec.Status = rec.Status::"Pending Approval";

                    trigger OnAction()
                    begin
                        ApprovalMgmtPR1.CancelApprovalRequest(Rec);
                    end;

                }


            }

        }
    }


    trigger OnAfterGetRecord()
    Var
        PurchSetup: Record "Purchases & Payables Setup";

    begin
        OpenApprovalEntriesExistForCurrUser := ApprovalsMgmt.HasOpenApprovalEntriesForCurrentUser(Rec.RecordId);
        OpenApprovalEntriesExist := ApprovalsMgmt.HasOpenApprovalEntries(Rec.RecordId);
        if Rec.Status = Rec.Status::"Pending Approval" then
            CanCancelApprovalForRecord := true;
        WorkfloWebhookMgt.GetCanRequestAndCanCancel(Rec.RecordId, CanRequestApprovalForFlow, CanCancelApprovalForFlow);

        PurchSetup.get();
        IF Rec."Conversion Type" = Rec."Conversion Type"::PO then begin
            PurchSetup.TestField("Order Nos.");
            IF Rec."Creation No Series" = '' then
                Rec.Validate("Creation No Series", PurchSetup."Order Nos.");
        end
        ELSE IF Rec."Conversion Type" = Rec."Conversion Type"::PQ then begin
            PurchSetup.TestField("Order Nos.");
            IF Rec."Creation No Series" = '' then
                Rec.Validate("Creation No Series", PurchSetup."Quote Nos.");
        end
        ELSE IF Rec."Conversion Type" = Rec."Conversion Type"::Claim then begin
            PurchSetup.TestField("Order Nos.");
            IF Rec."Creation No Series" = '' then
                Rec.Validate("Creation No Series", PurchSetup."Order Nos.");
        end;

        // IF Rec.Status = Rec.Status::CLOSED then begin
        //     CurrPage.Editable := false;
        // end;

    end;

    trigger OnAfterGetCurrRecord()
    var
        PRLine: Record "Purchase Requisition Line";
        PRHdr: Record "Purchase Requisition Header";

    begin

        //TMY/Samia//241123//POC Bug Tracking-v1.0

        // if (Rec.Status <> Rec.Status::Open) then
        //     PageEditable := false
        // else if Rec.Status = Rec.Status::Open then
        //     PageEditable := true;
        PageEditable := true; // TMY / AYAN / added for making line editable
        DocEditable := false;
        StatusEditable := false;
        ConverEditable := true;
        PREditable := false;

        if rec.Status = rec.Status::Released then
            ConverEditable := false;

        if Rec.Status = Rec.Status::Approved then
            ConverEditable := true;
        CurrPage.Update(false);




        if Rec.Status = Rec.Status::Open then
            SendApprovalVisible := true
        else
            SendApprovalVisible := false;

        if Rec.Status = Rec.Status::"Pending Approval" then
            CancelApprovalVisible := true
        else
            CancelApprovalVisible := false;
    end;

    trigger OnOpenPage()
    begin
        ConverEditable := false;
        PREditable := false;
    end;



    var
        PRVendSel2: Record "Purch. Req Vendor Selection";
        DocEditable: Boolean;
        StatusEditable: Boolean;
        PREditable: Boolean;
        ConverEditable: Boolean;
        IsEditable: Boolean;
        ApprovalMgmtPR: Codeunit "Approval Mgt_PR";
        ApprovalMgmtPR1: Codeunit "PR Approval Management";
        ApprovalsMgmt: Codeunit "Approvals Mgmt.";
        ApprovalsMgmtCut: Codeunit "Approval Mgmt. Ext";
        WorkfloWebhookMgt: Codeunit "Workflow Webhook Management";
        OpenApprovalEntriesExistForCurrUser: Boolean;
        OpenApprovalEntriesExist: Boolean;
        CanCancelApprovalForRecord: Boolean;
        CanCancelApprovalForFlow: Boolean;
        CanRequestApprovalForFlow: Boolean;
        PageEditable: Boolean;
        SendApprovalVisible: Boolean;
        CancelApprovalVisible: Boolean;
        NoSeries: Record "No. Series";
}

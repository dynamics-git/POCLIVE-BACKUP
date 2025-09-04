page 60001 "Purchase Requisition Subform"
{
    Caption = 'Purchase Requisition Lines';
    PageType = ListPart;
    SourceTable = "Purchase Requisition Line";
    AutoSplitKey = true;

    layout
    {
        area(content)
        {
            repeater(General)
            {
                field("Document No."; Rec."Document No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Document No. field.';
                    Editable = false;
                    Visible = false;
                }
                field("Requisition Date"; Rec."Requisition Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Requisition Date field.', Comment = '%';
                    Editable = false;
                    Visible = false;
                }
                field("Document Type"; Rec."Document Type")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Document Type field.';
                    Visible = false;
                }
                field("Line No."; Rec."Line No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Line No. field.';
                    Visible = false;
                }
                field("Type"; Rec."Type")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Type field.';
                    Editable = Rec.Status = rec.Status::Open;

                    trigger OnValidate()
                    begin
                        IF Rec.Type = rec.Type::" " then begin
                            Rec."No." := '';
                            Rec."Unit of Measure" := '';
                            Rec.Quantity := 0;
                            Rec.Amount := 0;
                            Rec."Unit Cost" := 0;
                        end;

                    end;
                }
                field("No."; Rec."No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the No. field.';
                    ShowMandatory = rec.Type <> rec.Type::" ";
                    Editable = Rec.Status = rec.Status::Open;


                    trigger OnValidate()
                    begin
                        // GetItemDetail();
                    end;
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                    Editable = Rec.Status = rec.Status::Open;
                    trigger OnValidate()
                    begin
                        if rec.Type = rec.Type::" " then rec.CommntDesc := rec.Description;
                    end;
                }


                //TMY/Samia//211123//POC Bug Tracking-v1.0

                field("Spec Info"; Rec."Spec Info")
                {
                    ApplicationArea = All;
                    Editable = Rec.Status = rec.Status::Open;
                    // MultiLine = true;

                    trigger OnValidate()
                    begin
                        if rec."Long Desc" = '' then
                            rec."Long Desc" := rec."Spec Info";
                        CurrPage.Update();
                        rec.Modify();
                    end;
                }
                //TMY/Samia//211123//POC Bug Tracking-v1.0
                field("Unit of Measure"; Rec."Unit of Measure")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Unit of Measure field.';
                    Editable = (Rec.Status = rec.Status::Open) AND (Rec.Type <> Rec.Type::" ");

                }
                field(Quantity; Rec.Quantity)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Quantity field.';
                    Editable = (Rec.Status = rec.Status::Open) AND (Rec.Type <> Rec.Type::" ");


                    ShowMandatory = rec.Type <> rec.Type::" ";


                }
                field("Vendor No."; Rec."Vendor No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Vendor No. field.', Comment = '%';
                    Editable = (rec.Quantity <> 0) OR (rec.Type = rec.Type::" ");
                    ShowMandatory = true;
                }
                field("Unit Cost"; Rec."Unit Cost")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Unit Cost field.';
                    Editable = (Rec.Status = rec.Status::Open) AND (Rec.Type <> Rec.Type::" ");


                }
                field(Amount; Rec.Amount)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Amount field.';
                    Editable = (Rec.Status = rec.Status::Open) AND (Rec.Type <> Rec.Type::" ");


                }
                field("PO No."; Rec."PO No.")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("PQ No."; Rec."PQ No.")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("On Hand Balance"; Rec."On Hand Balance")
                {
                    ApplicationArea = All;
                    // Editable = Rec.Status = rec.Status::Open;

                }
                field("Date of Require"; Rec."Date of Require")
                {
                    ApplicationArea = All;
                    Editable = Rec.Status = rec.Status::Open;
                }
                // field(Description; Rec.Description)
                // {
                //     ApplicationArea = All;
                // }
                field(Remarks; Rec.Remarks)
                {
                    ApplicationArea = All;
                    Editable = Rec.Status = rec.Status::Open;
                }

            }
        }
    }
    actions
    {
        area(Processing)
        {

        }
    }

    // var
    //     gPRHdr: Record "Purchase Requisition Header";

    // trigger OnAfterGetRecord()
    // begin
    //     //TMY / AYAN / setting up a global veriable for the header doc

    //     IF Rec."Document No." <> '' then begin
    //         gPRHdr.Reset();
    //         gPRHdr.SetRange("No.", Rec."Document No.");
    //         gPRHdr.FindFirst();
    //     end;

    // end;

    trigger OnInsertRecord(BelowxRec: Boolean): Boolean
    var
        PRHrdr: Record "Purchase Requisition Header";
    begin
        IF Rec."Document No." <> '' then begin
            PRHrdr.Reset();
            PRHrdr.SetRange("No.", Rec."Document No.");
            PRHrdr.FindFirst();

            IF PRHrdr.Status <> PRHrdr.Status::Open then
                Error('Please reopen the document to create new line.');
        end;

    end;


    trigger OnModifyRecord(): Boolean
    var
        PRVendSelection: Record "Purch. Req Vendor Selection";
    begin
        IF (Rec."PO No." <> '') OR (Rec."PQ No." <> '') then
            Error('You cannot modify this line since this line already processed.');
    end;




}

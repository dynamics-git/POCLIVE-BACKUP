page 50403 Specifications
{
    // version QC1.00

    //  Software Technologies
    // -----------------------------------------
    // Project : Quality Control Addon
    // QC1.00.00
    // No. Sign          Dev     Date            Description
    // --------------------------------------------------------------------------
    // 01  QC1.00.00     GB   07-20-09  New Page.

    AutoSplitKey = false;
    Caption = 'Specifications';
    PageType = ListPlus;
    SourceTable = "Specification Header";
    // ApplicationArea = All;
    UsageCategory = Administration;

    layout
    {
        area(content)
        {
            group(General)
            {
                Caption = 'General';
                field("Spec ID"; "Spec ID")
                {
                    ApplicationArea = All;

                    trigger OnAssistEdit();
                    begin
                        if AssistEdit(xRec) then
                            CurrPage.UPDATE;
                    end;
                }
                field(Description; Description)
                {
                    ApplicationArea = All;
                }
                field(Status; Status)
                {
                    ApplicationArea = All;
                    trigger OnValidate();
                    begin
                        StatusOnAfterValidate;
                    end;
                }
                field("Version Nos."; "Version Nos.")
                {
                    ApplicationArea = All;
                }

                field(ActiveVersionCode; ActiveVersionCode)
                {
                    Caption = 'Active Version';
                    Editable = false;
                    ApplicationArea = All;

                    trigger OnLookup(var Text: Text): Boolean;
                    var
                        SpecVersion: Record "Specification Version";
                    begin
                        SpecVersion.SETRANGE("Specification No.", "Spec ID");
                        SpecVersion.SETRANGE("Version Code", ActiveVersionCode);
                        PAGE.RUNMODAL(PAGE::"Specification Version-1", SpecVersion);
                        ActiveVersionCode := GetSpecVersion("Spec ID", WORKDATE, true);
                    end;
                }

                //TMY / AYAN / 191224 / adding source type
                field("WIP Source Type"; Rec."WIP Source Type")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Type field.', Comment = '%';
                }
            }
            part(Control1000000006; "Specification Subform")
            {
                SubPageLink = "Spec ID" = FIELD("Spec ID"),
                              "Version Code" = CONST('');
                ApplicationArea = All;
            }
        }
        area(factboxes)
        {
            systempart(Control1102154000; Notes)
            {
                ApplicationArea = All;
            }
        }
    }

    actions
    {
        area(navigation)
        {

            action("Co&mments")
            {
                Caption = 'Co&mments';
                Image = ViewComments;
                RunObject = Page "Comment Sheet";
                //RunPageLink = "Table Name" = CONST(6), "No." = FIELD("Spec ID");
                RunPageLink = "No." = FIELD("Spec ID");
                ApplicationArea = All;
                //, "No." = FIELD("Spec ID");
                //14/G/L Account,Customer,Vendor,Item,Resource,Job,             ,Resource Group,Bank Account,Campaign,Fixed Asset,Insurance,Nonstock Item,IC Partner
                //18/G/L Account,Customer,Vendor,Item,Resource,Job,Specification,Resource Group,Bank Account,Campaign,Fixed Asset,Insurance,Nonstock Item,IC Partner
                trigger OnAction()
                var
                    myInt: Integer;
                begin

                end;
            }
            action("&Versions")
            {
                Caption = '&Versions';
                Image = BOMVersions;
                RunObject = Page "Specification Version-1";
                RunPageLink = "Specification No." = FIELD("Spec ID");
                ApplicationArea = All;
            }
        }
        area(processing)
        {
            action(Customer)
            {
                Caption = 'Customer';
                Ellipsis = true;
                Image = Customer;
                Promoted = true;
                PromotedCategory = Process;
                ApplicationArea = All;
                RunObject = page "Customer List";
            }

            action("Copy Specification")
            {
                Caption = 'Copy Specification';
                Ellipsis = true;
                Image = CopyDocument;
                Promoted = true;
                PromotedCategory = Process;
                ApplicationArea = All;

                trigger OnAction();
                begin
                    TESTFIELD("Spec ID");
                    if PAGE.RUNMODAL(0, SpecHeader) = ACTION::LookupOK then
                        SpecCopy.CopySpec(SpecHeader."Spec ID", '', Rec, '');
                end;
            }
            action("Copy Assay")
            {
                Caption = 'Copy Assay';
                Ellipsis = true;
                Image = CopyDocument;
                Promoted = true;
                PromotedCategory = Process;
                ApplicationArea = All;

                trigger OnAction();
                begin
                    CopyAssay;
                end;
            }
            action(Indent)
            {
                Caption = 'Indent';
                Image = Indent;
                Promoted = true;
                PromotedCategory = Process;
                RunObject = Codeunit "Spec Line-Indent-1";
                ApplicationArea = All;
            }
            action("&Print")
            {
                Caption = '&Print';
                Ellipsis = true;
                Image = Print;
                Promoted = true;
                PromotedCategory = Process;
                ApplicationArea = All;

                trigger OnAction();
                begin
                    SpecHeader.SETRANGE("Spec ID", Rec."Spec ID");
                    REPORT.RUN(50402, true, false, SpecHeader);
                    SpecHeader.SETRANGE("Spec ID");
                end;
            }

        }
    }

    trigger OnAfterGetRecord();
    begin

        ActiveVersionCode := GetSpecVersion("Spec ID", WORKDATE, true);
    end;

    local procedure StatusOnAfterValidate();
    begin
        CurrPage.UPDATE;
    end;

    var
        SpecHeader: Record "Specification Header";
        SpecLine: Record "Specification Line";
        SpecLine1: Record "Specification Line";
        ActiveVersionCode: Code[20];
        SpecCopy: Codeunit "Specification-Copy-1";
        VendorItemQcAnalysis1: Report "Vendor Item Qc Analysis-1";
}



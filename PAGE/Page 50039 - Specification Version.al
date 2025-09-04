page 50439 "Specification Version-1"
{
    // version QC1.00

    //  Software Technologies
    // -----------------------------------------
    // Project : Quality Control Addon
    // QC1.00.00
    // No. Sign          Dev     Date            Description
    // --------------------------------------------------------------------------
    // 01  QC1.00.00     GB   07-20-09  New Page.

    Caption = 'Specificatinn Version';
    PageType = ListPlus;
    SourceTable = "Specification Version";
    //ApplicationArea = All;
    //UsageCategory = Administration;

    layout
    {
        area(content)
        {
            group(General)
            {
                Caption = 'General';
                field("Version Code"; "Version Code")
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
                }
                field("Starting Date"; "Starting Date")
                {
                    ApplicationArea = All;
                }
                field("Last Date Modified"; "Last Date Modified")
                {
                    ApplicationArea = All;
                }
            }
            part(Control1102152012; "Specification Subform")
            {
                SubPageLink = "Spec ID" = FIELD("Specification No."),
                              "Version Code" = FIELD("Version Code");
                ApplicationArea = All;
            }
        }
    }

    actions
    {
        area(navigation)
        {
            group("<Action1102152013>")
            {
                Caption = 'F&unctions';
                action("Copy Specification Header")
                {
                    Caption = 'Copy Specification Header';
                    Image = CopyDocument;
                    Promoted = true;
                    PromotedCategory = Process;
                    ApplicationArea = All;

                    trigger OnAction();
                    begin
                        if not CONFIRM(Text000, false) then
                            exit;

                        SpecHeader.GET("Specification No.");
                        SpecCopy.CopySpec("Specification No.", '', SpecHeader, "Version Code");
                    end;
                }
                action("Copy Specification Version")
                {
                    Caption = 'Copy Specification Version';
                    Image = CopyDocument;
                    Promoted = true;
                    PromotedCategory = Process;
                    ApplicationArea = All;

                    trigger OnAction();
                    begin
                        SpecCopy.CopyFromVersion(Rec);
                    end;
                }
                action(Indent)
                {
                    Caption = 'Indent';
                    Image = IndentChartOfAccounts;
                    ApplicationArea = All;

                    trigger OnAction();
                    begin
                        SpecIndent.IndentSpecVersion(Rec);
                    end;
                }
            }
        }
    }

    var
        SpecIndent: Codeunit "Spec Line-Indent-1";
        Text000: Label 'Copy from Specification?';
        SpecHeader: Record "Specification Header";
        SpecCopy: Codeunit "Specification-Copy-1";
}


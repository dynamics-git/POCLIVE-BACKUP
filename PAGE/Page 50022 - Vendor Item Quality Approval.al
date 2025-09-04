page 50422 "Vendor Item Quality Approval"
{
    // version QC1.00

    //  Software Technologies
    // -----------------------------------------
    // Project : Quality Control Addon
    // QC1.00.00
    // No. Sign          Dev     Date            Description
    // --------------------------------------------------------------------------
    // 01  QC1.00.00     GB   07-20-09  New Page.

    Caption = 'Vendor Item Quality Approval';
    DelayedInsert = true;
    PageType = List;
    SourceTable = "Vendor Item Quality Approval";
    ApplicationArea = All;
    UsageCategory = Administration;

    layout
    {
        area(content)
        {
            repeater(Control1000000000)
            {
                field("Item No."; "Item No.")
                {
                    ApplicationArea = All;
                }
                field("Starting Date"; "Starting Date")
                {
                    ApplicationArea = All;
                }
                field("Spec ID"; "Spec ID")
                {
                    ApplicationArea = All;
                }
                field("Ending Date"; "Ending Date")
                {
                    ApplicationArea = All;
                }
                field("Certified Agency"; "Certified Agency")
                {
                    ApplicationArea = All;
                }
                field("Attachment.HASVALUE"; Attachment.HASVALUE)
                {
                    AssistEdit = true;
                    Caption = 'Attachment';
                    ApplicationArea = All;

                    trigger OnAssistEdit();
                    begin
                        if Attachment.HASVALUE then begin
                            QualityAttachmentMgt.SetVendorItemApproval(Rec);
                            QualityAttachmentMgt.OpenAttachment;
                        end;
                    end;
                }
            }
        }
    }

    actions
    {
    }

    trigger OnAfterGetRecord();
    begin
        if "Item No." <> '' then
            CALCFIELDS(Attachment);
    end;

    var
        QualityAttachmentMgt: Codeunit QualityAttachmentManagement;
}


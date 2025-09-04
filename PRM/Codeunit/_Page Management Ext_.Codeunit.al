codeunit 60007 "Page Management Ext"
{
    trigger OnRun()
    begin
    end;

    [EventSubscriber(ObjectType::CodeUnit, Codeunit::"Page Management", 'OnAfterGetPageID', '', true, true)]
    local procedure OnAfterGetPageID(RecordRef: RecordRef; var PageID: Integer)
    begin
        If PageID = 0 then PageID := GetConditionalCardPageID(RecordRef);
    end;

    local procedure GetConditionalCardPageID(RecordRef: RecordRef): Integer
    begin
        case RecordRef.Number of
            Database::"Purchase Requisition Header":
                exit(Page::"Purchase Requisition Document")
        end;
    end;



    //TMY / AYAN / Docuemnt attachment in PR
    [EventSubscriber(ObjectType::Page, Page::"Document Attachment Factbox", 'OnBeforeDrillDown', '', false, false)]
    local procedure OnBeforeDrillDown(DocumentAttachment: Record "Document Attachment"; var RecRef: RecordRef);
    var
        PurchReq: Record "Purchase Requisition Header";
    begin
        case DocumentAttachment."Table ID" of
            DATABASE::"Purchase Requisition Header":
                begin
                    RecRef.Open(DATABASE::"Purchase Requisition Header");
                    if PurchReq.Get(DocumentAttachment."No.") then
                        RecRef.GetTable(PurchReq);
                end;
        end;
    end;

    [EventSubscriber(ObjectType::Table, Database::"Document Attachment", 'OnAfterInitFieldsFromRecRef', '', false, false)]
    local procedure OnAfterInitFieldsFromRecRef(var DocumentAttachment: Record "Document Attachment"; var RecRef: RecordRef)
    var
        FieldRef: FieldRef;
        RecNo: Code[20];
    begin
        case RecRef.Number of
            DATABASE::"Purchase Requisition Header":
                begin
                    FieldRef := RecRef.Field(1);
                    RecNo := FieldRef.Value;
                    DocumentAttachment.Validate("No.", RecNo);
                end;
        end;
    end;

    [EventSubscriber(ObjectType::Page, Page::"Document Attachment Details", 'OnAfterOpenForRecRef', '', false, false)]
    local procedure OnAfterOpenForRecRef(var DocumentAttachment: Record "Document Attachment"; var RecRef: RecordRef);
    var
        DocumentAttachmentDetails: Page "Document Attachment Details";
        FieldRef: FieldRef;
        FieldRef2: FieldRef;
        RecNo: Code[20];
        docType: Option;
    begin

        IF RecRef.Number = Database::"Purchase Requisition Header" then begin
            FieldRef := RecRef.Field(1);
            RecNo := FieldRef.Value;
            FieldRef2 := RecRef.Field(2);
            docType := FieldRef2.Value;

            DocumentAttachment.SetRange("Table ID", RecRef.Number);
            DocumentAttachment.SetRange("No.", RecNo);
            DocumentAttachment.SetRange("Document Type", docType);
        end;
    end;


}

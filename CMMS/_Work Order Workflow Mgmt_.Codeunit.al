codeunit 50201 "Work Order Workflow Mgmt"
{
    trigger OnRun()
    begin
    end;
    var WorkflowMgt: Codeunit "Workflow Management";
    RUNWORKFLOWONSENDFORAPPROVALCODE: Label 'RUNWORKFLOWONSEND%1FORAPPROVAL';
    RUNWORKFLOWONCANCELFORAPPROVALCODE: Label 'RUNWORKFLOWONCANCEL%1FORAPPROVAL';
    NoWorkflowEnabledErr: Label 'No approval workflow for this record type is enabled.';
    WorkflowSendForApprovalEventDescTxt: Label 'Approval of %1 is requested.';
    WorkflowCancelForApprovalEventDescTxt: Label 'Approval of %1 is canceled.';
    procedure CheckApprovalsWorkflowEnabled(var RecRef: RecordRef): Boolean begin
        if not WorkflowMgt.CanExecuteWorkflow(RecRef, GetWorkFlowCode(RUNWORKFLOWONSENDFORAPPROVALCODE, RecRef))then Error(NoWorkflowEnabledErr);
        exit(true);
    end;
    procedure GetWorkFlowCode(WorkFlowCode: Code[128]; RecRef: RecordRef): Code[128]begin
        exit(DelChr(StrSubstNo(WorkFlowCode, RecRef.Name), '=', ' '));
    end;
    [IntegrationEvent(false, false)]
    procedure OnSendWorkOrderForApproval(var RecRef: RecordRef)
    begin
    end;
    [IntegrationEvent(false, false)]
    procedure OnCancelWorkOrderForApproval(var RecRef: RecordRef)
    begin
    end;
    //add events to the library
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Workflow Event Handling", 'OnAddWorkflowEventsToLibrary', '', false, false)]
    local procedure OnAddWorkflowEventsToLibrary()
    var
        RecRef: RecordRef;
        WorkflowEventHandling: Codeunit "Workflow Event Handling";
    begin
        RecRef.Open(Database::"Work Order Header");
        WorkflowEventHandling.AddEventToLibrary(GetWorkFlowCode(RUNWORKFLOWONSENDFORAPPROVALCODE, RecRef), DATABASE::"Work Order Header", GetWorkFlowEventDesc(WorkflowSendForApprovalEventDescTxt, RecRef), 0, false);
        WorkflowEventHandling.AddEventToLibrary(GetWorkFlowCode(RUNWORKFLOWONCANCELFORAPPROVALCODE, RecRef), DATABASE::"Work Order Header", GetWorkFlowEventDesc(WorkflowCancelForApprovalEventDescTxt, RecRef), 0, false);
    end;
    //subscribe
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Work Order Workflow Mgmt", 'OnSendWorkOrderForApproval', '', false, false)]
    local procedure RunWorkflowOnSendWorkOrderForApproval(var RecRef: RecordRef)
    begin
        WorkflowMgt.HandleEvent(GetWorkFlowCode(RUNWORKFLOWONSENDFORAPPROVALCODE, RecRef), RecRef);
    end;
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Work Order Workflow Mgmt", 'OnCancelWorkOrderForApproval', '', false, false)]
    local procedure RunWorkflowOnCancelWorkOrderForApproval(var RecRef: RecordRef)
    begin
        WorkflowMgt.HandleEvent(GetWorkFlowCode(RUNWORKFLOWONCANCELFORAPPROVALCODE, RecRef), RecRef);
    end;
    procedure GetWorkFlowEventDesc(WorkFlowEventDesc: Text; RecRef: RecordRef): Code[128]begin
        exit(StrSubstNo(WorkFlowEventDesc, RecRef.Name));
    end;
    //handle document
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Workflow Response Handling", 'OnOpenDocument', '', false, false)]
    local procedure OnOpenDocument(RecRef: RecordRef; var Handled: Boolean)
    var
        WorkOrderHdr: Record "Work Order Header";
    begin
        case RecRef.Number of Database::"Work Order Header": begin
            RecRef.SetTable(WorkOrderHdr);
            WorkOrderHdr.Validate("Status ", WorkOrderHdr."Status "::OPEN);
            WorkOrderHdr.Modify(true);
            Handled:=true;
        end;
        end;
    end;
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Approvals Mgmt.", 'OnSetStatusToPendingApproval', '', false, false)]
    local procedure OnSetStatusToPendingApproval(RecRef: RecordRef; var Variant: Variant; var IsHandled: Boolean)
    var
        WorkOrderHdr: Record "Work Order Header";
    begin
        case RecRef.Number of Database::"Work Order Header": begin
            RecRef.SetTable(WorkOrderHdr);
            WorkOrderHdr.Validate("Status ", WorkOrderHdr."Status "::"PENDING APPROVAL");
            WorkOrderHdr.Modify(true);
            Variant:=WorkOrderHdr;
            IsHandled:=true;
        end;
        end;
    end;
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Approvals Mgmt.", 'OnPopulateApprovalEntryArgument', '', false, false)]
    local procedure OnPopulateApprovalEntryArgument(var ApprovalEntryArgument: Record "Approval Entry"; var RecRef: RecordRef; WorkflowStepInstance: Record "Workflow Step Instance")
    var
        WorkOrderHdr: Record "Work Order Header";
    begin
        case RecRef.Number of Database::"Work Order Header": begin
            RecRef.SetTable(WorkOrderHdr);
            ApprovalEntryArgument."Table ID":=WorkOrderHdr.RecordId.TableNo;
            ApprovalEntryArgument."Document Type":=WorkOrderHdr.DocumentType;
            ApprovalEntryArgument."Document No.":=WorkOrderHdr."Work Order No.";
            ApprovalEntryArgument."Sender ID":=WorkOrderHdr."Requester (Name)";
        end;
        end;
    end;
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Workflow Response Handling", 'OnReleaseDocument', '', false, false)]
    local procedure OnReleaseDocument(RecRef: RecordRef; var Handled: Boolean)
    var
        WorkOrderHdr: Record "Work Order Header";
    begin
        case RecRef.Number of Database::"Work Order Header": begin
            RecRef.SetTable(WorkOrderHdr);
            WorkOrderHdr.Validate("Status ", WorkOrderHdr."Status "::APPROVED);
            WorkOrderHdr.Modify(true);
            Handled:=true;
        end;
        end;
    end;
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Approvals Mgmt.", 'OnRejectApprovalRequest', '', false, false)]
    local procedure OnRejectApprovalRequest(var ApprovalEntry: Record "Approval Entry")
    var
        RecRef: RecordRef;
        WorkOrderHdr: Record "Work Order Header";
        AppEntry: Record "Approval Entry";
    begin
        case ApprovalEntry."Table ID" of Database::"Work Order Header": begin
            WorkOrderHdr.Reset();
            WorkOrderHdr.SetRange("Work Order No.", ApprovalEntry."Document No.");
            if WorkOrderHdr.FindFirst()then begin
                WorkOrderHdr.Validate("Status ", WorkOrderHdr."Status "::REJECTED);
                WorkOrderHdr.Modify(true);
            end;
        end;
        end;
    end;
}

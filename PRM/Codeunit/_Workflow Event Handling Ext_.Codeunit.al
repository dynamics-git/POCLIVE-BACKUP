codeunit 60004 "Workflow Event Handling Ext"
{
    trigger OnRun()
    begin
    end;

    [EventSubscriber(ObjectType::CodeUnit, Codeunit::"Workflow Event Handling", 'OnAddWorkflowEventsToLibrary', '', true, true)]
    local procedure OnAddWorkflowEventsToLibrary()
    begin
        WorkflowEventHandling.AddEventToLibrary(RunWorkflowOnSendRequisitionForApprovalCode, Database::"Purchase Requisition Header", RequisitionSendForApprovalEventDescText, 0, false);
        WorkflowEventHandling.AddEventToLibrary(RunWorkflowOnCancelRequisitionApprovalCode, Database::"Purchase Requisition Header", RequisitionRequestCancelEventDescText, 0, false);
    end;

    [EventSubscriber(ObjectType::CodeUnit, Codeunit::"Workflow Event Handling", 'OnAddWorkflowEventPredecessorsToLibrary', '', true, true)]
    local procedure OnAddWorkflowEventPredecessorsToLibrary(EventFunctionName: Code[128])
    begin
        case EventFunctionName of
            RunWorkflowOnCancelRequisitionApprovalCode:
                WorkflowEventHandling.AddEventPredecessor(RunWorkflowOnCancelRequisitionApprovalCode, RunWorkflowOnSendRequisitionForApprovalCode);
            WorkflowEventHandling.RunWorkflowOnApproveApprovalRequestCode:
                WorkflowEventHandling.AddEventPredecessor(WorkflowEventHandling.RunWorkflowOnApproveApprovalRequestCode, RunWorkflowOnSendRequisitionForApprovalCode);
        end;
    end;

    procedure RunWorkflowOnSendRequisitionForApprovalCode(): Code[128]
    begin
        exit(UpperCase('RunWorkflowOnSendRequisitionForApproval'))
    end;

    [EventSubscriber(ObjectType::CodeUnit, Codeunit::"Approval Mgmt. Ext", 'OnSendRequisitionForApproval', '', true, true)]
    local procedure RunWorkflowOnSendRequisitionForApproval(var PRRec: Record "Purchase Requisition Header")
    begin
        WorkflowManagement.HandleEvent(RunWorkflowOnSendRequisitionForApprovalCode, PRRec);
    end;

    procedure RunWorkflowOnCancelRequisitionApprovalCode(): Code[128]
    begin
        exit(UpperCase('RunWorkflowOnCancelRequisitionApproval'))
    end;

    [EventSubscriber(ObjectType::CodeUnit, Codeunit::"Approval Mgmt. Ext", 'OnCancelRequisitionForApproval', '', true, true)]
    local procedure RunWorkflowOnCancelRequisitionForApproval(var PRRec: Record "Purchase Requisition Header")
    begin
        WorkflowManagement.HandleEvent(RunWorkflowOnCancelRequisitionApprovalCode, PRRec);
    end;

    var
        WorkflowManagement: Codeunit 1501;
        WorkflowEventHandling: Codeunit 1520;
        RequisitionSendForApprovalEventDescText: TextConst ENU = 'Approval of Requisition Document is requested';
        RequisitionRequestCancelEventDescText: TextConst ENU = 'Approval of a Requisition Document is canceled';
}

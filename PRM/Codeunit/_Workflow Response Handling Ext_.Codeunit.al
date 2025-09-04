codeunit 60005 "Workflow Response Handling Ext"
{
    trigger OnRun()
    begin
    end;

    [EventSubscriber(ObjectType::CodeUnit, Codeunit::"Workflow Response Handling", 'OnOpenDocument', '', true, true)]
    local procedure OnOpenDocument(RecRef: RecordRef; var Handled: Boolean)
    var
        PRRec: Record "Purchase Requisition Header";
    begin
        Case RecRef.Number OF
            DATABASE::"Purchase Requisition Header":
                begin
                    RecRef.SetTable(PRRec);
                    PRRec.Status := PRRec.Status::Open;
                    PRRec.Modify();
                    Handled := true;
                end;
        End;
    end;

    [EventSubscriber(ObjectType::CodeUnit, Codeunit::"Workflow Response Handling", 'OnReleaseDocument', '', true, true)]
    local procedure OnReleaseDocument(RecRef: RecordRef; var Handled: Boolean)
    var
        PRRec: Record "Purchase Requisition Header";
    begin
        Case RecRef.Number OF
            DATABASE::"Purchase Requisition Header":
                begin
                    RecRef.SetTable(PRRec);
                    PRRec.Status := PRRec.Status::Released;
                    PRRec.Modify();
                    Handled := true;
                end;
        End;
    end;

    [EventSubscriber(ObjectType::CodeUnit, Codeunit::"Approvals Mgmt.", 'OnSetStatusToPendingApproval', '', true, true)]
    local procedure OnSetStatusToPendingApproval(RecRef: RecordRef; var Variant: Variant; var IsHandled: Boolean)
    var
        PRRec: Record "Purchase Requisition Header";
    begin
        Case RecRef.Number OF
            DATABASE::"Purchase Requisition Header":
                begin
                    RecRef.SetTable(PRRec);
                    PRRec.Status := PRRec.Status::"Pending Approval";
                    PRRec.Modify();
                    IsHandled := true;
                end;
        End;
    end;

    [EventSubscriber(ObjectType::CodeUnit, Codeunit::"Workflow Response Handling", 'OnAddWorkflowResponsePredecessorsToLibrary', '', true, true)]
    local procedure OnAddWorkflowResponsePredecessorsToLibrary(ResponseFunctionName: Code[128])
    var
        WorkflowResponseHandling: Codeunit 1521;
        WorkflowEventHandlingCust: Codeunit 60004;
    begin
        Case ResponseFunctionName of
            WorkflowResponseHandling.SetStatusToPendingApprovalCode:
                WorkflowResponseHandling.AddResponsePredecessor(WorkflowResponseHandling.SetStatusToPendingApprovalCode, WorkflowEventHandlingCust.RunWorkflowOnSendRequisitionForApprovalCode);
            WorkflowResponseHandling.SendApprovalRequestForApprovalCode:
                WorkflowResponseHandling.AddResponsePredecessor(WorkflowResponseHandling.SendApprovalRequestForApprovalCode, WorkflowEventHandlingCust.RunWorkflowOnSendRequisitionForApprovalCode);
            WorkflowResponseHandling.CancelAllApprovalRequestsCode:
                WorkflowResponseHandling.AddResponsePredecessor(WorkflowResponseHandling.CancelAllApprovalRequestsCode, WorkflowEventHandlingCust.RunWorkflowOnCancelRequisitionApprovalCode);
            WorkflowResponseHandling.OpenDocumentCode:
                WorkflowResponseHandling.AddResponsePredecessor(WorkflowResponseHandling.OpenDocumentCode, WorkflowEventHandlingCust.RunWorkflowOnCancelRequisitionApprovalCode);
        End;
    end;
}

codeunit 60003 "Approval Mgmt. Ext"
{
    trigger OnRun()
    begin
    end;

    [IntegrationEvent(false, false)]
    procedure OnSendRequisitionForApproval(var PRRec: Record "Purchase Requisition Header")
    begin
    end;

    [IntegrationEvent(false, false)]
    procedure OnCancelRequisitionForApproval(var PRRec: Record "Purchase Requisition Header")
    begin
    end;

    procedure CheckRequisitionApprovalsWorkflowEnable(var PRRec: Record "Purchase Requisition Header"): Boolean
    begin
        IF NOT IsRequisitionDocApprovalWorkflowEnable(PRRec) then Error(NoWorkflowEnabledErr);
        exit(true);
    end;

    procedure IsRequisitionDocApprovalWorkflowEnable(var PRRec: Record "Purchase Requisition Header"): Boolean
    begin
        IF PRRec.Status <> PRRec.Status::Open then exit(false);
        exit(WorkflowManagement.CanExecuteWorkflow(PRRec, WorkflowEventHandlingCust.RunWorkflowOnSendRequisitionForApprovalCode));
    end;

    [EventSubscriber(ObjectType::CodeUnit, Codeunit::"Approvals Mgmt.", 'OnPopulateApprovalEntryArgument', '', true, true)]
    local procedure OnPopulateApprovalEntryArgument(var RecRef: RecordRef; var ApprovalEntryArgument: Record "Approval Entry"; WorkflowStepInstance: Record "Workflow Step Instance")
    var
        PRRec: Record "Purchase Requisition Header";
    begin
        Case RecRef.Number of
            Database::"Purchase Requisition Header":
                begin
                    RecRef.SetTable(PRRec);
                    ApprovalEntryArgument."Document No." := PRRec."No.";
                end;
        End;
    end;

    var
        WorkflowManagement: Codeunit 1501;
        WorkflowEventHandlingCust: Codeunit 60004;
        NoWorkflowEnabledErr: TextConst ENU = 'No approval workflow for this record type is enabled.';
}

codeunit 60006 "Workflow Setup Ext"
{
    trigger OnRun()
    begin
    end;

    [EventSubscriber(ObjectType::CodeUnit, Codeunit::"Workflow Setup", 'OnAddWorkflowCategoriesToLibrary', '', true, true)]
    local procedure OnAddWorkflowCategoriesToLibrary()
    begin
        WorkflowSetup.InsertWorkflowCategory(RequisitionsWorkflowCategoryTxt, RequisitionsWorkflowCategoryDescTxt);
    end;

    [EventSubscriber(ObjectType::CodeUnit, Codeunit::"Workflow Setup", 'OnAfterInsertApprovalsTableRelations', '', true, true)]
    local procedure OnAfterInsertApprovalsTableRelations()
    var
        ApprovalEntry: Record 454;
    begin
        WorkflowSetup.InsertTableRelation(Database::"Purchase Requisition Header", 0, Database::"Approval Entry", ApprovalEntry.FIELDNO("Record ID to Approve"));
    end;

    [EventSubscriber(ObjectType::CodeUnit, Codeunit::"Workflow Setup", 'OnInsertWorkflowTemplates', '', true, true)]
    local procedure OnInsertWorkflowTemplates()
    begin
        InsertRequisitionsApprovalWorkflowTemplate();
    end;

    local procedure InsertRequisitionsApprovalWorkflowTemplate()
    var
        Workflow: Record 1501;
    begin
        WorkflowSetup.InsertWorkflowTemplate(Workflow, RequisitionsApprovalWorkflowCodeTxt, RequisitionsApprovalWorkflowDescTxt, RequisitionsWorkflowCategoryTxt);
        InsertRequisitionsApprovalWorkflowDetails(Workflow);
        WorkflowSetup.MarkWorkflowAsTemplate(Workflow);
    end;

    local procedure InsertRequisitionsApprovalWorkflowDetails(var Workflow: Record 1501)
    var
        WorkflowStepArgument: Record 1523;
        BlankDateFormula: DateFormula;
        WorkflowEventHandlingCust: CodeUnit "Workflow Event Handling Ext";
        WorkflowResponseHandling: Codeunit 1521;
        PRRec: Record "Purchase Requisition Header";
    begin
        WorkflowSetup.InitWorkflowStepArgument(WorkflowStepArgument, WorkflowStepArgument."Approver Type"::Approver, WorkflowStepArgument."Approver Limit Type"::"Approver Chain", 0, '', BlankDateFormula, True);
        WorkflowSetup.InsertDocApprovalWorkflowSteps(Workflow, BuildRequisitionsTypeConditions(PRRec.Status::Open), WorkflowEventHandlingCust.RunWorkflowOnSendRequisitionForApprovalCode, BuildRequisitionsTypeConditions(PRRec.Status::"Pending Approval"), WorkflowEventHandlingCust.RunWorkflowOnCancelRequisitionApprovalCode, WorkflowStepArgument, True);
    end;

    local procedure BuildRequisitionsTypeConditions(Status: Enum "Purchase Document Status"): Text
    var
        PRRec: Record "Purchase Requisition Header";
    begin
        PRRec.SetRange("Status", Status);
        Exit(StrSubstNo(RequisitionsTypeCondTxt, WorkflowSetup.Encode(PRRec.GetView(False))));
    end;

    var
        WorkflowSetup: Codeunit 1502;
        RequisitionsWorkflowCategoryTxt: TextConst ENU = 'PRDW';
        RequisitionsWorkflowCategoryDescTxt: TextConst ENU = 'Purchase Requisitions Document';
        RequisitionsApprovalWorkflowCodeTxt: TextConst ENU = 'PRAPW';
        RequisitionsApprovalWorkflowDescTxt: TextConst ENU = 'Purchase Requisitions Approval Workflow';
        RequisitionsTypeCondTxt: TextConst ENU = '<?xml version = "1.0" encoding="utf-8" standalone="yes"?><ReportParameters><DataItems><DataItem name="Purchase Requisition">%1</DataItem></DataItems></ReportParameters>';
}

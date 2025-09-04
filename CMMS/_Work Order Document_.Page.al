page 50217 "Work Order Document"
{
    Caption = 'Work Order Document';
    PageType = Document;
    SourceTable = "Work Order Header";

    layout
    {
        area(content)
        {
            group(General)
            {
                field("Work Order No."; Rec."Work Order No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Work Order No. field.';

                    trigger OnAssistEdit()
                    begin
                        rec.AssistEdit(xRec);
                        CurrPage.Update();
                    end;
                }
                field("Equipment No."; Rec."Equipment No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Equipment No. field.';
                }
                field("Job Plan No."; Rec."Job Plan No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Job Plan No. field.';
                }
                field("Route No."; Rec."Route No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Route No. field.';
                }
                field("Location "; Rec."Location ")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Location  field.';
                }
                field("WO Type"; Rec."WO Type")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the WO Type field.';
                }
                field(Supervisor; Rec.Supervisor)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Supervisor field.';
                }
                field("WO Scheduled Start Date "; Rec."WO Scheduled Start Date ")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the WO Scheduled Start Date  field.';
                }
                field("Actual Start Date"; Rec."Actual Start Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Actual Start Date field.';
                }
                field("MoC Required"; Rec."MoC Required")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the MoC Required field.';
                }
                field("MoC Approved"; Rec."MoC Approved")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the MoC Approved field.';
                }
                field("Primary Discipline"; Rec."Primary Discipline")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Primary Discipline field.';
                }
                field("Priority "; Rec."Priority ")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Priority field.';
                }
                field(Plant; Rec.Plant)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Plant  field.';
                }
                field(Section; Rec.Section)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Section field.';
                }
                field("Requester (Name)"; Rec."Requester (Name)")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Requester (Name)  field.';
                }
                field(Department; Rec.Department)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Department  field.';
                }
                field("WO Date "; Rec."WO Date ")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the WO Date  field.';
                }
                field("Equipment Description "; Rec."Equipment Description ")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Equipment Description  field.';
                }
                field("Job Plan Description"; Rec."Job Plan Description")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Job Plan Description field.';
                }
                field("Route Description "; Rec."Route Description ")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Route Description  field.';
                }
                field("Area"; Rec."Area")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Area field.';
                }
                field("Equipment Warranty Date "; Rec."Equipment Warranty Date ")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Equipment Warranty Date  field.';
                }
                field("PM No."; Rec."PM No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the PM No. field.';
                }
                field("WO Schedule EndDate"; Rec."WO Schedule EndDate")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the WO Schedule End Date field.';
                }
                field("WO Close Date"; Rec."WO Close Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the WO Close Date field.';
                }
                field("Status "; Rec."Status ")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Status  field.';
                }
                field("Last Status Change Date"; Rec."Last Status Change Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Last Status Change Date field.';
                }
                field("Grand Total"; Rec."Grand Total")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Grand Total field.';
                    Editable = false;
                }
            }
            group("")
            {
                grid(Grid1)
                {
                    GridLayout = Rows;

                    group(description)
                    {
                        ShowCaption = false;

                        field("Description of WO"; Rec."Description of WO")
                        {
                            ApplicationArea = All;
                            ToolTip = 'Specifies the value of the Description of WO field.';
                            MultiLine = true;
                            RowSpan = 8;
                        }
                        field("Observation and Action"; Rec."Observation and Action")
                        {
                            ApplicationArea = All;
                            ToolTip = 'Specifies the value of the Observation and Action field.';
                            MultiLine = true;
                        }
                    }
                }
            }
            part("Work Order Task"; "Work Order Line")
            {
                SubPageLink = "Work Order No."=field("Work Order No.");
                ApplicationArea = All;
            }
        }
        area(FactBoxes)
        {
            systempart(Link; Links)
            {
                ApplicationArea = All;
            }
        }
    }
    actions
    {
        area(processing)
        {
            group("Request Approval")
            {
                Caption = 'Request Approval';
                Image = SendApprovalRequest;

                action(SendApprovalRequest)
                {
                    ApplicationArea = Basic, Suite;
                    Caption = 'Send A&pproval Request';
                    Enabled = NOT OpenApprovalEntriesExist;
                    Image = SendApprovalRequest;
                    ToolTip = 'Request approval to change the record.';
                    Promoted = true;
                    PromotedCategory = Process;

                    trigger OnAction()
                    var
                        WorkOrderWorkflowMgmt: Codeunit "Work Order Workflow Mgmt";
                        RecRef: RecordRef;
                    begin
                        RecRef.GetTable(Rec);
                        if rec."Status " = rec."Status "::OPEN then begin
                            if WorkOrderWorkflowMgmt.CheckApprovalsWorkflowEnabled(RecRef)then WorkOrderWorkflowMgmt.OnSendWorkOrderForApproval(RecRef);
                        end
                        else
                            Message('Document must be Open');
                    end;
                }
                action(CancelApprovalRequest)
                {
                    ApplicationArea = Basic, Suite;
                    Caption = 'Cancel Approval Re&quest';
                    Enabled = CanCancelApprovalForRecord;
                    Image = CancelApprovalRequest;
                    ToolTip = 'Cancel the approval request.';
                    Promoted = true;
                    PromotedCategory = Process;

                    trigger OnAction()
                    var
                        WorkOrderWorkflowMgmt: Codeunit "Work Order Workflow Mgmt";
                        RecRef: RecordRef;
                    begin
                        RecRef.GetTable(Rec);
                        WorkOrderWorkflowMgmt.OnCancelWorkOrderForApproval(RecRef);
                    end;
                }
            }
            group(Approval)
            {
                action(Approve)
                {
                    ApplicationArea = all;
                    Caption = 'Approve';
                    Promoted = true;
                    PromotedCategory = New;
                }
            }
        }
    }
    trigger OnAfterGetCurrRecord()
    begin
        OpenApprovalEntriesExistCurrUser:=ApprovalsMgmt.HasOpenApprovalEntriesForCurrentUser(Rec.RecordId);
        OpenApprovalEntriesExist:=ApprovalsMgmt.HasOpenApprovalEntries(Rec.RecordId);
        CanCancelApprovalForRecord:=ApprovalsMgmt.CanCancelApprovalForRecord(Rec.RecordId);
        HasApprovalEntries:=ApprovalsMgmt.HasApprovalEntries(Rec.RecordId);
    end;
    var OpenApprovalEntriesExistCurrUser, OpenApprovalEntriesExist, CanCancelApprovalForRecord, HasApprovalEntries: Boolean;
    ApprovalsMgmt: Codeunit "Approvals Mgmt.";
}

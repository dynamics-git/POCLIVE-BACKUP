codeunit 60002 "Approval Mgt_PR"
{
    Permissions = tabledata "Approval Entry" = rimd;

    var
        ApprovalSetup: Record "Purchase Req Approval Setup";
        PurchReqHdr: Record "Purchase Requisition Header";
        PurchReqLine: Record "Purchase Requisition Line";
        LastApprover: Boolean;

    procedure SendApprovalForPurchaseRequisition(var PurchaseReqHdr: Record "Purchase Requisition Header")
    var
        RecUser: Record "User Setup";
    begin
        IF PurchaseReqHdr."Status" <> PurchReqHdr."Status"::Open THEN ERROR('Document must be Open');
        ApprovalSetup.Reset();
        ApprovalSetup.SetRange("Document Type", ApprovalSetup."Document Type"::Requisition);
        ApprovalSetup.SetRange("User ID", UserId);
        if ApprovalSetup.FindFirst() then begin
            PurchaseReqHdr.CalcFields("Total Amount");
            RecUser.SetRange("User Id", ApprovalSetup."Approver Id");
            if RecUser.FindFirst() then
                if PurchaseReqHdr."Total Amount" > ApprovalSetup."Purchase Amount Approval Limit" then
                    LastApprover := False
                else
                    LastApprover := True;
            MakeApprovalEntry(Database::"Purchase Requisition Header", PurchaseReqHdr.RecordID, ApprovalSetup, PurchaseReqHdr."No.", ApprovalSetup."Approver ID", 'PR', PurchaseReqHdr."Total Amount", PurchaseReqHdr."Created By", LastApprover);
            PurchaseReqHdr.Validate("Status", PurchaseReqHdr."Status"::"Pending Approval");
            PurchaseReqHdr.Modify();
            Message('Document-%1 has been sent for Approval.', PurchaseReqHdr."No.");
        end
        else
            Error('User ID-%1 does not have Approval Setup.', PurchaseReqHdr."Created By");
    end;

    procedure MakeApprovalEntry(TableID: Integer; RecId: RecordID; ApprovalSetup: Record "Purchase Req Approval Setup"; DocNo: Code[20]; ApproverId: Code[50]; ApprovalCode: Code[20]; var DocAmt: Decimal; var SenderId: Code[50]; var LastApprover: Boolean)
    var
        ApprovalEntry: Record "Approval Entry";
        ApprovalEntry2: Record "Approval Entry";
        ApprovalEntry3: Record "Approval Entry";
        ApprovalSetup2: Record "Purchase Req Approval Setup";
        NewSequenceNo: Integer;
        EntryNo: Integer;
        RecUser: Record "User Setup";
        DocType: Enum "Approval Document Type";
    begin
        DocType := DocType::Requisition;
        NewSequenceNo := 1;
        ApprovalEntry2.RESET;
        IF ApprovalEntry2.FINDLAST THEN
            EntryNo := ApprovalEntry2."Entry No." + 1
        ELSE
            EntryNo := 1;
        ApprovalEntry.Init();
        ApprovalEntry.Validate("Entry No.", EntryNo);
        ApprovalEntry.Insert();
        ApprovalEntry.Validate("Record ID to Approve", RecId); //Record Id that links to Purchase Req
        ApprovalEntry.Validate("Table ID", TableID);
        ApprovalEntry.Validate("Document Type", DocType);
        ApprovalEntry.Validate("Document No.", DocNo);
        ApprovalEntry.Validate("Sequence No.", NewSequenceNo);
        ApprovalEntry.Validate("Approval Code", ApprovalCode);
        ApprovalEntry.Validate("Sender ID", SenderId); //USERID;
        ApprovalEntry.Validate("Approver ID", SenderId);
        ApprovalEntry.Validate("Approval Type", ApprovalEntry."Approval Type"::Approver);
        ApprovalEntry.Validate("Amount (LCY)", DocAmt);
        ApprovalEntry.Validate("Date-Time Sent for Approval", CREATEDATETIME(TODAY, TIME));
        ApprovalEntry.Validate("Last Date-Time Modified", CREATEDATETIME(TODAY, TIME));
        ApprovalEntry.Validate("Due Date", Today());
        if LastApprover = false then
            ApprovalEntry.Status := ApprovalEntry.Status::Open
        else
            ApprovalEntry.Status := ApprovalEntry.Status::Approved;
        ApprovalEntry.Modify();
        if LastApprover = false then begin
            ApprovalSetup2.SetRange("User Id", "ApprovalSetup"."Approver Id");
            ApprovalSetup2.SetRange("Document Type", ApprovalSetup."Document Type"::Requisition);
            if ApprovalSetup2.FindSet() then begin
                repeat // Message('Next Layer User Id: %1, Next Layer Approver Id: %2', ApprovalSetup2."User Id", ApprovalSetup2."Approver Id");
                    NewSequenceNo := NewSequenceNo + 1;
                    ApprovalEntry2.Reset();
                    IF ApprovalEntry2.FINDLAST THEN
                        EntryNo := ApprovalEntry2."Entry No." + 1
                    ELSE
                        EntryNo := 1;
                    ApprovalEntry3.Reset();
                    ApprovalEntry3.Init();
                    ApprovalEntry3.Validate("Entry No.", EntryNo);
                    ApprovalEntry3.Insert();
                    ApprovalEntry3.Validate("Record ID to Approve", RecId);
                    ApprovalEntry3.Validate("Table ID", TableID);
                    ApprovalEntry3.Validate("Document Type", DocType);
                    ApprovalEntry3.Validate("Document No.", DocNo);
                    ApprovalEntry3.Validate("Sequence No.", NewSequenceNo);
                    ApprovalEntry3.Validate("Approval Code", ApprovalCode);
                    ApprovalEntry3.Validate("Sender ID", SenderId); //USERID;
                    ApprovalEntry3.Validate("Approver ID", ApprovalSetup2."User Id");
                    ApprovalEntry3.Validate("Approval Type", ApprovalEntry."Approval Type"::Approver);
                    ApprovalEntry3.Validate("Amount (LCY)", DocAmt);
                    ApprovalEntry3.Validate("Date-Time Sent for Approval", CREATEDATETIME(TODAY, TIME));
                    ApprovalEntry3.Validate("Last Date-Time Modified", CREATEDATETIME(TODAY, TIME));
                    ApprovalEntry3.Validate("Due Date", Today());
                    ApprovalEntry3.Modify();
                    ApprovalSetup2.SetRange("User Id", ApprovalSetup2."Approver Id");
                    ApprovalSetup2.SetRange("Document Type", ApprovalSetup2."Document Type"::Requisition);
                until (ApprovalSetup2."Purchase Amount Approval Limit" >= DocAmt) or (ApprovalSetup2.Next() = 0);
            end;
        end;
    end;

    procedure CancelApprovalRequest(var PurchaseReqHdr: Record "Purchase Requisition Header")
    var
        ApprovalEntry: Record "Approval Entry";
    begin
        if PurchaseReqHdr."Status" <> PurchaseReqHdr."Status"::"Pending Approval" then error('Document status must be Pending Approval.');
        PurchaseReqHdr.Validate("Status", PurchaseReqHdr."Status"::"Open");
        PurchaseReqHdr.Modify();
        ApprovalEntry.SetRange("Document Type", ApprovalEntry."Document Type"::Requisition);
        ApprovalEntry.SetRange("Document No.", PurchaseReqHdr."No.");
        if ApprovalEntry.FindSet() then begin
            repeat
                ApprovalEntry.Status := ApprovalEntry.Status::Canceled;
                ApprovalEntry.Modify();
            until ApprovalEntry.Next() = 0;
        end
    end;

    procedure Approve(ApprovalEntry: Record "Approval Entry"; var DocumentNo: Code[20])
    var
        ApprovalEntry2: Record "Approval Entry";
        ApprovalEntry3: Record "Approval Entry";
    begin
        ApprovalSetup.get(ApprovalEntry."Approver ID", ApprovalEntry."Document Type"::Requisition);
        if (ApprovalSetup."Purchase Amount Approval Limit" >= ApprovalEntry."Amount (LCY)") or (ApprovalSetup."Unlimited Purchase Approval") then begin //20000>12000
            ApprovalEntry.Status := ApprovalEntry.Status::Approved;
            ApprovalEntry."Last Date-Time Modified" := CurrentDateTime;
            ApprovalEntry."Last Modified By User ID" := UserId;
            ApprovalEntry.Modify();
            ApprovalEntry2.Reset();
            ApprovalEntry2.SetRange("Document Type", ApprovalEntry."Document Type"::Requisition);
            ApprovalEntry2.SetRange("Document No.", ApprovalEntry."Document No.");
            ApprovalEntry2.SetRange("Approver Id", ApprovalSetup."Approver ID");
            if ApprovalEntry2.FindSet() then begin
                ApprovalEntry2.Status := ApprovalEntry2.Status::Open;
                ApprovalEntry2.Modify();
            end;
            ApprovalEntry3.Reset();
            ApprovalEntry3.SetRange("Document Type", ApprovalEntry."Document Type"::Requisition);
            ApprovalEntry3.SetRange("Document No.", DocumentNo);
            ApprovalEntry3.SetRange("Status", ApprovalEntry3.Status::Created);
            ApprovalEntry3.SetRange("Status", ApprovalEntry3.Status::Open);
            PurchReqHdr.get(DocumentNo);
            if ApprovalEntry3.FindSet() then begin
                PurchReqHdr."Status" := PurchReqHdr."Status"::"Pending Approval";
                PurchReqHdr."Next Approver Id" := ApprovalSetup."Approver Id";
                PurchReqHdr.Modify();
            end
            else begin
                PurchReqHdr."Status" := PurchReqHdr."Status"::Released;
                PurchReqHdr.Modify();
            end;
        end
        else begin
            ApprovalEntry.Status := ApprovalEntry.Status::Approved;
            ApprovalEntry."Last Date-Time Modified" := CurrentDateTime;
            ApprovalEntry."Last Modified By User ID" := UserId;
            ApprovalEntry.Modify();
            ApprovalEntry2.Reset();
            ApprovalEntry2.SetRange("Document Type", ApprovalEntry."Document Type"::Requisition);
            ApprovalEntry2.SetRange("Document No.", ApprovalEntry."Document No.");
            ApprovalEntry2.SetRange("Status", ApprovalEntry.Status::Created);
            ApprovalEntry2.SetRange("Approver Id", ApprovalSetup."Approver ID");
            if ApprovalEntry2.FindSet() then begin
                ApprovalEntry2.Status := ApprovalEntry2.Status::Open;
                ApprovalEntry2.Modify();
            end;
            PurchReqHdr.get(DocumentNo);
            PurchReqHdr."Next Approver Id" := ApprovalSetup."Approver Id";
            PurchReqHdr.Modify();
        end;
    end;

    procedure RejectApprovalRequest(ApprovalEntry: Record "Approval Entry"; var DocumentNo: Code[20])
    var
        ApprovalEntry2: Record "Approval Entry";
    begin
        ApprovalEntry2.Reset();
        ApprovalEntry2.SetRange("Document No.", ApprovalEntry."Document No.");
        ApprovalEntry2.SetRange("Document Type", ApprovalEntry."Document Type");
        ApprovalEntry2.SetFilter(Status, '<>%1&<>%2', ApprovalEntry.Status::Rejected, ApprovalEntry.Status::Canceled);
        if ApprovalEntry2.FindSet() then begin
            repeat
                ApprovalEntry2.Status := ApprovalEntry2.Status::Rejected;
                ApprovalEntry2."Last Date-Time Modified" := CurrentDateTime;
                ApprovalEntry2."Last Modified By User ID" := UserId;
                ApprovalEntry2.Modify();
                PurchReqHdr.Reset();
                PurchReqHdr.Get(DocumentNo);
                PurchReqHdr.Status := PurchReqHdr.Status::Open;
                PurchReqHdr.Modify();
            until ApprovalEntry2.Next() = 0;
        end;
    end;
}

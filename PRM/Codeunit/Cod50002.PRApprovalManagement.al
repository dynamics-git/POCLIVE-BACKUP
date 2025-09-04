codeunit 50002 "PR Approval Management"
{
    Permissions = tabledata "Approval Entry" = rimd;

    var
        ApprovalSetup: Record "Purchase Req Approval Setup";
        PurchReqHdr: Record "Purchase Requisition Header";
        PurchReqLine: Record "Purchase Requisition Line";
        LastApprover: Boolean;

    procedure SendApprovalForPurchaseRequisition(var PurchaseHdr: Record "Purchase Requisition Header")
    var
        LAE: Record "Approval Entry";
        ApprovalStatus: Enum "Approval Status";
        Sequence: Integer;
    begin
        Sequence := 0;
        ApprovalStatus := ApprovalStatus::Open;
        IF PurchaseHdr.Status <> PurchaseHdr.Status::Open THEN
            ERROR('Document must be Open');
        ApprovalSetup.Reset();
        //TMY-ashik-23-sept-2024 added below filter for priority sorting ascending
        ApprovalSetup.SetCurrentKey(Sequence);
        ApprovalSetup.Ascending(true);
        ApprovalSetup.SetRange("Document Type", ApprovalSetup."Document Type"::Requisition);
        ApprovalSetup.SetRange("User ID", PurchaseHdr."Created By");
        if ApprovalSetup.FindSet() then begin
            repeat
                PurchaseHdr.CalcFields("Total Amount");
                if (Sequence <> 0) and (Sequence <> ApprovalSetup.Sequence) then
                    ApprovalStatus := ApprovalStatus::Created;
                MakeApprovalEntry(Database::"Purchase Requisition Header", ApprovalSetup."Document Type", PurchaseHdr."No.", ApprovalSetup."Approver ID", 'P-ORD', PurchaseHdr."Total Amount", PurchaseHdr."Created By", LastApprover, ApprovalStatus, ApprovalSetup.Sequence); //TECSA VK
                Sequence := ApprovalSetup.Sequence;
            until ApprovalSetup.Next() = 0;
            PurchaseHdr.Validate(Status, PurchaseHdr.Status::"Pending Approval");
            PurchaseHdr.Modify();
            Message('Document-%1 has been sent for Approval.', PurchaseHdr."No.");
        end;
    end;

    procedure MakeApprovalEntry(TableID: Integer;
      DocType: Enum "Approval Document Type";
      DocNo: Code[20];
      ApproverId: Code[50];
      ApprovalCode: Code[20];
      var DocAmt: Decimal;
      var SenderId: Code[50];
      var lastApprover: Boolean;
      ApprovalStatus: Enum "Approval Status"; ApprovalSeq: Integer)
    var
        ApprovalEntry: Record "Approval Entry";
        ApprovalEntry2: Record "Approval Entry";
        ApprovalEntry3: Record "Approval Entry";
        NewSequenceNo: Integer;
        EntryNo: Integer;
    begin
        DocType := DocType::Requisition;
        ApprovalEntry2.RESET;
        IF ApprovalEntry2.FINDLAST THEN
            EntryNo := ApprovalEntry2."Entry No." + 1
        ELSE
            EntryNo := 1;
        WITH ApprovalEntry DO BEGIN
            //TECSA VK
            // SETRANGE("Table ID", TableID);
            // SETRANGE("Document Type", DocType);
            // SETRANGE("Document No.", DocNo);
            // IF FIND('+') THEN
            //     NewSequenceNo := "Sequence No." + 1
            // ELSE
            //     NewSequenceNo := 1;
            //TECSA VK
            "Table ID" := TableID;
            "Document Type" := DocType;
            "Document No." := DocNo;
            "Entry No." := EntryNo;
            "Sequence No." := ApprovalSeq; //NewSequenceNo; //TECSA VK
            "Approval Code" := ApprovalCode;
            "Sender ID" := SenderId; //USERID;
            "Approver ID" := ApproverId;
            "Approval Type" := "Approval Type"::Approver;
            Amount := DocAmt;
            Status := ApprovalStatus; //Samia

            "Date-Time Sent for Approval" := CREATEDATETIME(TODAY, TIME);
            "Last Date-Time Modified" := CREATEDATETIME(TODAY, TIME);

            ApprovalEntry3.Reset();
            ApprovalEntry3.setrange("Document Type", "Document Type");
            ApprovalEntry3.SetRange("Document No.", "Document No.");
            ApprovalEntry3.SetRange("Sender ID", SenderId);
            ApprovalEntry3.setrange("Approver ID", ApproverId);
            ApprovalEntry3.setrange(Status, Status);
            ApprovalEntry3.SetRange(Amount, Amount);
            if not ApprovalEntry3.FindFirst() then
                INSERT
            else
                Error('Approval Entry Already exist, Please refresh and check from single Session');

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
        NextSeq: Integer;
        LocApprovalSetup: Record "Purchase Req Approval Setup";
        LocApprovalEntry: Record "Approval Entry";
    begin
        ApprovalSetup.SetRange("User Id", ApprovalEntry."Sender ID");
        ApprovalSetup.SetRange("Document Type", ApprovalEntry."Document Type");

        if ApprovalEntry.Status = ApprovalEntry.Status::Open then begin
            ApprovalEntry.Status := ApprovalEntry.Status::Approved;
            ApprovalEntry."Last Date-Time Modified" := CurrentDateTime;
            ApprovalEntry."Last Modified By User ID" := UserId;
            ApprovalEntry.Modify();

            //TECSA VK approve all same sequence entries
            LocApprovalEntry.Reset();
            LocApprovalEntry.SetRange("Document Type", ApprovalEntry."Document Type");
            LocApprovalEntry.SetRange("Document No.", ApprovalEntry."Document No.");
            LocApprovalEntry.SetRange(Status, ApprovalEntry.Status::Open);
            LocApprovalEntry.SetFilter("Entry No.", '<>%1', ApprovalEntry."Entry No.");
            LocApprovalEntry.SetRange("Sequence No.", ApprovalEntry."Sequence No.");
            if LocApprovalEntry.FindSet() then
                repeat
                    LocApprovalEntry.Status := ApprovalEntry.Status::Approved;
                    LocApprovalEntry.Modify();
                until LocApprovalEntry.Next() = 0;

            LocApprovalEntry.Reset();
            LocApprovalEntry.SetRange("Document Type", ApprovalEntry."Document Type");
            LocApprovalEntry.SetRange("Document No.", ApprovalEntry."Document No.");
            LocApprovalEntry.SetRange(Status, ApprovalEntry.Status::Created);
            LocApprovalEntry.SetRange("Sequence No.", ApprovalEntry."Sequence No." + 1);
            if LocApprovalEntry.FindSet() then
                repeat
                    LocApprovalEntry.Status := ApprovalEntry.Status::Open;
                    LocApprovalEntry.Modify();
                until LocApprovalEntry.Next() = 0;

            LocApprovalEntry.Reset();
            LocApprovalEntry.SetRange("Document Type", ApprovalEntry."Document Type");
            LocApprovalEntry.SetRange("Document No.", ApprovalEntry."Document No.");
            LocApprovalEntry.SetRange(Status, ApprovalEntry.Status::Open);
            if not LocApprovalEntry.FindLast() then begin
                PurchReqHdr.get(DocumentNo);
                //TMY/AYAN/041124/BUG350-On reject approval document line can not able to modify, status was not changing.
                // PurchReqHdr.Status := PurchReqHdr.Status::Approved;
                PurchReqHdr.Validate(Status, PurchReqHdr.Status::Approved);
                PurchReqHdr.Modify();
            end;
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
                //TMY/AYAN/041124/BUG350-On reject approval document line can not able to modify, status was not changing.
                // PurchReqHdr.Status := PurchReqHdr.Status::Open;
                PurchReqHdr.Validate(Status, PurchReqHdr.Status::Open);
                PurchReqHdr.Modify();
            until ApprovalEntry2.Next() = 0;
        end;
    end;


}

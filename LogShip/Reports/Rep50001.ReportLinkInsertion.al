report 50001 "Record Link Insertion"
{
    ApplicationArea = All;
    Caption = 'Update Comment';
    UsageCategory = Administration;
    ProcessingOnly = true;
    dataset
    {
        dataitem("Sales Header"; "Sales Header")
        {
            RequestFilterFields = "No.";
            trigger OnAfterGetRecord()
            var
                RecordLink: Record "Record Link";
                RecordLinkMgt: Codeunit "Record Link Management";
                Length: Integer;
            begin
                Clear(LastLinkId);
                GetLastLinkID();
                Clear(Length);

                RecordLink.Init();
                RecordLink."Link ID" := LastLinkId + 1;
                RecordLink.Insert();
                RecordLink.Company := CompanyName;
                RecordLink.Type := RecordLink.Type::Note;
                RecordLink.Created := CurrentDateTime;
                RecordLink."User ID" := UserId;
                RecordLink."Record ID" := "Sales Header".RecordId;
                RecordLinkMgt.WriteNote(RecordLink, CommentText);
                Length := StrLen(CommentText);
                if Length > 250 then
                    CommentText := CopyStr(CommentText, 1, 250);
                RecordLink.Description := CommentText;
                RecordLink.Modify();
            end;
        }
    }
    requestpage
    {
        layout
        {
            area(content)
            {
                group("")
                {
                    field(CommentText; CommentText)
                    {
                        ApplicationArea = all;
                        Caption = 'Comment';
                    }
                    // field(Comment; Comment)
                    // {
                    //     ApplicationArea = all;
                    //     trigger OnValidate()
                    //     var
                    //         RecordLink: Record "Record Link";
                    //         RecordLinkMgt: Codeunit "Record Link Management";
                    //         RecRef: RecordRef;
                    //     begin
                    //         Clear(LastLinkId);
                    //         GetLastLinkID();


                    //         RecordLink.Init();
                    //         RecordLink."Link ID" := LastLinkId + 1;
                    //         RecordLink.Insert();
                    //         RecordLink.Company := CompanyName;
                    //         RecordLink.Type := RecordLink.Type::Note;
                    //         RecordLink.Created := CurrentDateTime;
                    //         RecordLink."User ID" := UserId;
                    //         // Item.Get(GetValueAtCell(RowNo, 1));
                    //         RecordLink."Record ID" := "Sales Header".RecordId;
                    //         RecordLinkMgt.WriteNote(RecordLink, Comment);
                    //         RecordLink.Modify();

                    //     end;
                    // }
                }
            }
        }
    }

    var
        // Comment: Text[200];
        CommentText: Text[250];
        TrimCommentText: Text[250];
        LastLinkId: Integer;
        SalesOrderNo: Code[20];


    local procedure GetLastLinkID()
    var
        RecordLink1: Record "Record Link";
    begin
        RecordLink1.Reset();
        if RecordLink1.FindLast() then
            LastLinkId := RecordLink1."Link ID"
        else
            LastLinkId := 1;
    end;



}

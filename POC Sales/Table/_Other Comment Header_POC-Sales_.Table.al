table 50002 "Other Comment Header_POC-Sales"
{
    DataClassification = CustomerContent;
    fields
    {
        field(1; "Other Comment No"; Code[20])
        {
            Caption = 'Other Comment No';
            Editable = false;
            trigger OnValidate();
            begin
                if "Other Comment No" <> xRec."Other Comment No" then begin
                    SRSetup.GET;
                    NoSeriesMgt.TestManual(SRSetup."Other Comment Nos.");
                end;
            end;
        }
        field(2; "Description"; Text[50]) //ask : for text length
        {
            Caption = 'Description';
        }
        field(3; "No. Series"; Code[10])
        {
            Caption = 'No. Series';
        }
    }
    var
        NoSeriesMgt: Codeunit NoSeriesManagement;
        newnoseries: Code[20];
        SRSetup: Record "Sales & Receivables Setup";
        OtherCommentHeader: Record "Other Comment Header_POC-Sales";

    // trigger OnInsert()
    // begin
    //     if rec."Other Comment No" = '' then noseriesmgt.InitSeries('POC-SALES_OC', '', Today(), "Other Comment No", newnoseries);
    // end;

    trigger OnInsert();
    begin
        SRSetup.GET;
        SRSetup.TESTFIELD("Other Comment Nos.");
        if "Other Comment No" = '' then begin
            NoSeriesMgt.InitSeries(SRSetup."Other Comment Nos.", xRec."No. Series", 0D, "Other Comment No", "No. Series");
        end;
    end;

    procedure AssistEdit(oldOtherCommentNo: Record "Other Comment Header_POC-Sales"): Boolean;
    begin
        // with OtherCommentHeader do begin
        //     OtherCommentHeader := Rec;
        if NoSeriesMgt.SelectSeries(SRSetup."Other Comment Nos.", oldOtherCommentNo."No. Series", "No. Series") then begin
            SRSetup.GET;
            SRSetup.TESTFIELD("Other Comment Nos.");
            NoSeriesMgt.SetSeries("Other Comment No");
            // Rec := OtherCommentHeader;
            exit(true);
            // end;
        end;
    end;
}

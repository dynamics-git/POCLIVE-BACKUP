table 50000 "Marking Header_POC-Sales"
{
    DataClassification = CustomerContent;
    fields
    {
        field(1; "Marking No."; Code[20])
        {
            Caption = 'Marking No.';
        }
        field(2; "Description"; Text[50]) //ask : for text length
        {
            Caption = 'Description';
        }
    }
    // trigger OnInsert()
    // var
    //     MarkingPocSalesheader: Record "Marking Header_POC-Sales";
    // begin
    //     if "Marking No." = '' then
    //         if MarkingPocSalesheader.FindLast() then
    //             "Marking No." := IncStr(MarkingPocSalesheader."Marking No.")
    //         else
    //             "Marking No." := 'MARKING001';
    // end;
}

report 50004 "Copy Structure"
{
    UsageCategory = ReportsAndAnalysis;
    ApplicationArea = All;
    ProcessingOnly = true;

    dataset
    {
        dataitem("Monthly Cost Sheet Line"; "Monthly Cost Sheet Line")
        {
            DataItemTableView = sorting("Document No.", Month, Year, "Line No.");
            RequestFilterFields = Month;
            trigger OnPreDataItem()
            begin
                /*   if GetFilter("Document No.") = '' then
                      Error('Document No. must not be blank');
                  if GetFilter(Month) = '' then
                      Error('Month must not be blank'); */
                if CopyToMonth = CopyToMonth::" " then
                    Error('Copy to must not be blank');
            end;

            trigger OnPostDataItem()
            begin
                CopyStructureLine("Monthly Cost Sheet Line", CopyFromStr, CopyToMonth, vYear);
                Message('Copied!!!');
            end;

        }
    }

    requestpage
    {
        layout
        {
            area(Content)
            {
                group(GroupName)
                {
                    field(Name; CopyFromStr)
                    {
                        ApplicationArea = All;
                        TableRelation = "BOM Structure";
                        Caption = 'Copy from Structure';
                    }
                    field(CopyFromMonth; CopyFromMonth)
                    {
                        ApplicationArea = All;
                        Caption = 'Copy from Month';
                    }
                    field(CopyToMonth; CopyToMonth)
                    {
                        ApplicationArea = All;
                        Caption = 'Copy to Month';
                    }
                    field(vYear; vYear)
                    {
                        ApplicationArea = All;
                        Caption = 'Year';
                    }
                }
            }
        }

        actions
        {
            area(processing)
            {
                action(ActionName)
                {
                    ApplicationArea = All;

                }
            }
        }
    }

    var
        CopyFromStr: Code[20];
        CopyFromMonth: Enum Month;
        CopyToMonth: Enum Month;
        vYear: Integer;
}
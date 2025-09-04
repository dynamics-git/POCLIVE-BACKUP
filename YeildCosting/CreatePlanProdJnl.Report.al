report 50000 "Create Plan Prod. Journal"
{
    ProcessingOnly = true;
    dataset
    {
        dataitem(Integer; Integer)
        {
            DataItemTableView = sorting(Number) where(Number = const(1));

        }

    }

    requestpage
    {
        SaveValues = true;
        layout
        {

            area(Content)
            {
                group(Selection)
                {
                    field(SourceType; SourceType)
                    {
                        ApplicationArea = All;
                        Caption = 'Source Type';

                    }
                    field(StrCode; StrCode)
                    {
                        ApplicationArea = All;
                        Caption = 'Structure Code';
                        TableRelation = "BOM Structure";
                    }
                    field(DueDate; DueDate)
                    {
                        ApplicationArea = All;
                        Caption = 'Due Date';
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
    trigger OnInitReport()
    begin
        SourceType := SourceType::Family;
        DueDate := WorkDate();
    end;

    procedure GetValues(var pSourceType: Enum "Prod. Order Source Type"; var pFamNo: Code[20]; pDueDate: Date)
    begin
        pSourceType := SourceType;
        pFamNo := StrCode;
        pDueDate := DueDate;
    end;

    var
        SourceType: Enum "Prod. Order Source Type";
        StrCode: Code[20];
        DueDate: Date;
        CallOff: Page "SalesCall-offCard_POC-Log_Shp";
}
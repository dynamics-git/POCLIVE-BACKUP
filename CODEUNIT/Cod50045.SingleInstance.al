codeunit 50045 "Single Instance"
{
    SingleInstance = true;
    trigger OnRun()
    begin

    end;

    procedure SetValue(pOrderNo: code[20])
    begin
        gOrderNo := pOrderNo;
    end;

    procedure Getvalue(): code[20]
    begin
        exit(gOrderNo);
    end;

    procedure SetValue2(DocNo: code[20])
    begin
        gDocNo := DocNo;
    end;

    procedure Getvalue2(): code[20]
    begin
        exit(gDocNo);
    end;

    var
        myInt: Integer;
        gOrderNo: code[20];
        gDocNo: Code[20];
}
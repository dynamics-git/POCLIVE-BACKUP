codeunit 50405 "Spec Line-Indent-1"
{
    // version QC1.00

    //  Software Technologies
    // -----------------------------------------
    // Project : Quality Control Addon
    // QC1.00.00
    // No. Sign          Dev     Date            Description
    // --------------------------------------------------------------------------
    // 01  QC1.00.00     GB   07-20-09  New CodeUnit.

    TableNo = "Specification Header";

    trigger OnRun();
    begin
        if not AutoIndent then
            if not
              CONFIRM(
                STRSUBSTNO(
                  Text000 +
                  Text001 +
                  Text003, "Spec ID"), true)
            then
                exit;

        SpecLine.SETRANGE("Spec ID", "Spec ID");
        SpecLine.SETRANGE("Version Code", '');
        Indent;
    end;

    var
        Text000: Label '"This function updates the indentation of all the characters for specification %1. "';
        Text001: Label 'All Characters between a Begin and the matching End are indented by one level.';
        Text003: Label 'Do you want to indent the Characters?';
        Text004: Label 'Indenting Characters @1@@@@@@@@@@@@@@@@@@';
        Text005: Label 'End %1 is missing a matching Begin.';
        SpecLine: Record "Specification Line";
        Window: Dialog;
        DimValCode: array[10] of Code[20];
        i: Integer;
        AutoIndent: Boolean;

    procedure Indent();
    var
        NoOfChars: Integer;
        Progress: Integer;
    begin
        Window.OPEN(Text004);

        NoOfChars := SpecLine.COUNT;
        if NoOfChars = 0 then
            NoOfChars := 1;
        with SpecLine do
            if FIND('-') then
                repeat
                    Progress := Progress + 1;
                    Window.UPDATE(1, 10000 * Progress div NoOfChars);

                    if "Character Type" = "Character Type"::"End" then begin
                        if i < 1 then
                            ERROR(
                              Text005,
                              "Character Code");
                        i := i - 1;
                    end;

                    Indentation := i;
                    MODIFY;

                    if "Character Type" = "Character Type"::"Begin" then
                        i := i + 1;
                until NEXT = 0;

        Window.CLOSE;
    end;

    procedure ChangeStatus();
    begin
        AutoIndent := true;
    end;

    procedure IndentSpecVersion(SpecVersion: Record "Specification Version");
    begin
        if not AutoIndent then
            if not
              CONFIRM(
                STRSUBSTNO(
                  Text000 +
                  Text001 +
                  Text003, SpecVersion."Specification No."), true)
            then
                exit;

        SpecLine.SETRANGE("Spec ID", SpecVersion."Specification No.");
        SpecLine.SETRANGE("Version Code", SpecVersion."Version Code");
        Indent;
    end;
}


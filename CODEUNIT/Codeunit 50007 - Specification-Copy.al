codeunit 50407 "Specification-Copy-1"
{
    // version QC1.00

    //  Software Technologies
    // -----------------------------------------
    // Project : Quality Control Addon
    // QC1.00.00
    // No. Sign          Dev     Date            Description
    // --------------------------------------------------------------------------
    // 01  QC1.00.00     GB   07-20-09  New CodeUnit.

    TableNo = "Production BOM Header";

    trigger OnRun();
    begin
    end;

    var
        Text000: Label 'The %1 cannot be copied to itself.';
        Text001: Label '%1 on %2 %3 must not be %4';
        Text002: Label '%1 on %2 %3 %4 must not be %5';

    procedure CopySpec(SpecHeaderNo: Code[20]; FromVersionCode: Code[10]; CurrentSpecHeader: Record "Specification Header"; ToVersionCode: Code[10]);
    var
        FromSpecLine: Record "Specification Line";
        ToSpecLine: Record "Specification Line";
        SpecVersion: Record "Specification Version";
    begin
        if (CurrentSpecHeader."Spec ID" = SpecHeaderNo) and
           (FromVersionCode = ToVersionCode)
        then
            ERROR(Text000, CurrentSpecHeader.TABLECAPTION);

        if ToVersionCode = '' then begin
            if CurrentSpecHeader.Status = CurrentSpecHeader.Status::"Under Development" then
                ERROR(
                  Text001,
                  CurrentSpecHeader.FIELDCAPTION(Status),
                  CurrentSpecHeader.TABLECAPTION,
                  CurrentSpecHeader."Spec ID",
                  CurrentSpecHeader.Status);
        end else begin
            SpecVersion.GET(CurrentSpecHeader."Spec ID", ToVersionCode);
            if SpecVersion.Status = SpecVersion.Status::"Under Development" then
                ERROR(
                  Text002,
                  SpecVersion.FIELDCAPTION(Status),
                  SpecVersion.TABLECAPTION,
                  SpecVersion."Specification No.",
                  SpecVersion."Version Code",
                  SpecVersion.Status);
        end;

        ToSpecLine.SETRANGE("Spec ID", CurrentSpecHeader."Spec ID");
        ToSpecLine.SETRANGE("Version Code", ToVersionCode);
        ToSpecLine.DELETEALL;

        FromSpecLine.SETRANGE("Spec ID", SpecHeaderNo);
        FromSpecLine.SETRANGE("Version Code", FromVersionCode);

        if FromSpecLine.FIND('-') then
            repeat
                ToSpecLine := FromSpecLine;
                ToSpecLine."Spec ID" := CurrentSpecHeader."Spec ID";
                ToSpecLine."Version Code" := ToVersionCode;
                ToSpecLine.INSERT;
            until FromSpecLine.NEXT = 0;
    end;

    procedure CopyFromVersion(var SpecVersionList2: Record "Specification Version");
    var
        SpecHeader: Record "Specification Header";
        OldSpecVersionList: Record "Specification Version";
    begin
        OldSpecVersionList := SpecVersionList2;

        SpecHeader."Spec ID" := SpecVersionList2."Specification No.";
        if PAGE.RUNMODAL(0, SpecVersionList2) = ACTION::LookupOK then begin
            if OldSpecVersionList.Status = OldSpecVersionList.Status::"Under Development" then
                ERROR(
                  Text002,
                  OldSpecVersionList.FIELDCAPTION(Status),
                  OldSpecVersionList.TABLECAPTION,
                  OldSpecVersionList."Specification No.",
                  OldSpecVersionList."Version Code",
                  OldSpecVersionList.Status);
            CopySpec(SpecHeader."Spec ID", SpecVersionList2."Version Code", SpecHeader, OldSpecVersionList."Version Code");
        end;

        SpecVersionList2 := OldSpecVersionList;
    end;
}


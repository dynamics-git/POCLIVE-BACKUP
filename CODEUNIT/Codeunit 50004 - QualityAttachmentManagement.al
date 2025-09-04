codeunit 50404 QualityAttachmentManagement
{
    // version QC1.00

    //  Software Technologies
    // -----------------------------------------
    // Project : Quality Control Addon
    // QC1.00.00
    // No. Sign          Dev     Date            Description
    // --------------------------------------------------------------------------
    // 01  QC1.00.00     GB   07-20-09  New CodeUnit.
    // 02  NAV2013            06Nov12   Deleted the "CommonDialogMgt" local variable from ImportAttchment function.
    //                                     Added the code in ImportAttachment function.
    //                                     Deleted the "CommonDialogMgt" local variable from ExportAttchment function.
    //                                     Deleted the "CommonDialogControl" local variable[OCX Type] from OpenFile function.
    //                                     Added the OpenFile,FileExtension,GetDefaultFileType,GetFilterString,CheckFileNameForFileType functions.
    //                                     Commented the code in OpenFile function.


    trigger OnRun();
    begin
    end;

    var
        Text002: Label 'The attachment is empty.';
        Text003: Label 'Attachment is already in use on this machine.';
        Text004: Label 'When you have saved your document, click Yes to import the document.';
        Text005: Label 'Export Attachment';
        Text006: Label 'Import Attachment';
        Text007: Label 'All Files (*.*)|*.*';
        Text008: Label 'Error during copying file.';
        Text009: Label 'Do you want to remove %1?';
        Text010: Label 'External file could not be removed.';
        Text012: Label '\Doc';
        Text013: Label 'Only Microsoft Word documents can be printed.';
        Text014: Label 'Only Microsoft Word documents can be faxed.';
        VendorItemApproval: Record "Vendor Item Quality Approval";
        "--AS--": Integer;
        DefaultFileName: Text[250];

    procedure SetVendorItemApproval(VendorItemApproval2: Record "Vendor Item Quality Approval");
    begin
        VendorItemApproval := VendorItemApproval2;
    end;

    procedure ImportAttchment(): Boolean;
    var
        AttachmentManagement: Codeunit AttachmentManagement;
        FileName: Text[260];
    begin
        //NAV2013>>
        //FileName := CommonDialogMgt.OpenFile(Text006,DefaultFileName,4,Text007,0);
        FileName := OpenFile(Text006, DefaultFileName, 4, Text007, 0);
        //NAV2013<<
        if FileName <> '' then begin
            //AR VendorItemApproval.Attachment.IMPORT(FileName);
            //NAV2013>>
            //VendorItemApproval."File Extension" := UPPERCASE(AttachmentManagement.FileExtension(FileName));
            VendorItemApproval."File Extension" := UPPERCASE(FileExtension(FileName));
            //NAV2013>>
            VendorItemApproval.MODIFY;
            exit(true)
        end else
            exit(false);
    end;

    procedure ExportAttachment(ExportToFile: Text[260]): Boolean;
    var
        FileName: Text[260];
        FileFilter: Text[260];
    begin
        VendorItemApproval.CALCFIELDS(Attachment);
        if VendorItemApproval.Attachment.HASVALUE then begin
            if ExportToFile = '' then begin
                FileFilter := UPPERCASE(VendorItemApproval."File Extension") + ' ';
                FileFilter := FileFilter + '(*.' + VendorItemApproval."File Extension" + ')|*.' + VendorItemApproval."File Extension";
                //NAV2013>>
                //FileName := CommonDialogMgt.OpenFile(Text005,DefaultFileName,4,FileFilter,1);
                FileName := OpenFile(Text005, DefaultFileName, 4, FileFilter, 1);
                //NAV2013<<
            end else
                FileName := ExportToFile;

            if FileName <> '' then begin
                //AR VendorItemApproval.Attachment.EXPORT(FileName);
                exit(true);
            end else
                exit(false)
        end else
            exit(false)
    end;

    procedure OpenAttachment();
    var
        WordManagement: Codeunit "Word Template";
        AttachmentManagement: Codeunit AttachmentManagement;
        FileName: Text[260];
    begin
        VendorItemApproval.CALCFIELDS(Attachment);
        if not VendorItemApproval.Attachment.HASVALUE then
            ERROR(Text002);
        FileName := ConstFilename;
        //AR if EXISTS(FileName) then
        if not DeleteFile(FileName) then
            ERROR(Text003);
        ExportAttachment(FileName);
        HYPERLINK(FileName);

        DeleteFile(FileName);
    end;

    procedure ConstFilename() FileName: Text[260];
    var
        I: Integer;
        DocNo: Text[30];
    begin
        repeat
            if I <> 0 then
                DocNo := FORMAT(I);
            //AR FileName := TEMPORARYPATH + Text012 + DocNo + '.' + VendorItemApproval."File Extension";
            //AR if not EXISTS(FileName) then
            exit;
            I := I + 1;
        until I = 999;
        MESSAGE('%1', FileName);
    end;

    procedure DeleteFile(FileName: Text[260]): Boolean;
    var
        I: Integer;
    begin
        if FileName = '' then
            exit(false);

        //AR
        /*
            if not EXISTS(FileName) then
            exit(true);

        repeat
            SLEEP(250);
            I := I + 1;
        until ERASE(FileName) or (I = 25);
        exit(not EXISTS(FileName));
        */
    end;

    procedure RemoveAttachment(Prompt: Boolean) DeleteOK: Boolean;
    var
        DeleteYesNo: Boolean;
    begin
        DeleteOK := false;
        DeleteYesNo := true;
        if Prompt then
            if not CONFIRM(
              Text009, false, VendorItemApproval.FIELDCAPTION(Attachment))
            then
                DeleteYesNo := false;
        if DeleteYesNo then begin
            CLEAR(VendorItemApproval.Attachment);
            VendorItemApproval."File Extension" := '';
            DeleteOK := true;
        end;
    end;

    procedure "--NAV2013--"();
    begin
    end;

    procedure OpenFile(WindowTitle: Text[50]; DefaultFileName: Text[1024]; DefaultFileType: Option " ",Text,Excel,Word,Custom,Xml,Htm,Xsd,Xslt; FilterString: Text[250]; "Action": Option Open,Save): Text[260];
    var
        "Filter": Text[255];
    begin
        if DefaultFileType = DefaultFileType::Custom then begin
            GetDefaultFileType(DefaultFileName, DefaultFileType);
            Filter := FilterString;
        end else
            Filter := GetFilterString(DefaultFileType);
        //NAV2013>>
        /*
        CommonDialogControl.MaxFileSize := 2048;
        CommonDialogControl.FileName := DefaultFileName;
        CommonDialogControl.DialogTitle := WindowTitle;
        CommonDialogControl.Filter := Filter;
        CommonDialogControl.InitDir := DefaultFileName;
        
        IF Action = Action::Open THEN
          CommonDialogControl.ShowOpen
        ELSE
          CommonDialogControl.ShowSave;
        EXIT(CommonDialogControl.FileName);
        */
        //NAV2013<<

    end;

    procedure FileExtension(FileName: Text[260]) Extension: Text[260];
    var
        I: Integer;
    begin
        I := STRLEN(FileName);
        while COPYSTR(FileName, I, 1) <> '.' do
            I := I - 1;
        Extension := COPYSTR(FileName, I + 1, STRLEN(FileName) - I);
    end;

    local procedure GetDefaultFileType(DefaultFileName: Text[1024]; var DefaultFileType: Option " ",Text,Excel,Word,Custom,Xml,Htm,Xsd,Xslt);
    begin
        case true of
            CheckFileNameForFileType(DefaultFileName, '.DOC'):
                DefaultFileType := DefaultFileType::Word;
            CheckFileNameForFileType(DefaultFileName, '.XLS'):
                DefaultFileType := DefaultFileType::Excel;
            CheckFileNameForFileType(DefaultFileName, '.TXT'):
                DefaultFileType := DefaultFileType::Custom;
            CheckFileNameForFileType(DefaultFileName, '.XML'):
                DefaultFileType := DefaultFileType::Xml;
            CheckFileNameForFileType(DefaultFileName, '.HTM'):
                DefaultFileType := DefaultFileType::Htm;
            CheckFileNameForFileType(DefaultFileName, '.XSD'):
                DefaultFileType := DefaultFileType::Xsd;
            CheckFileNameForFileType(DefaultFileName, '.XSLT'):
                DefaultFileType := DefaultFileType::Xslt;
            else
                DefaultFileType := DefaultFileType::Custom;
        end;
    end;

    procedure GetFilterString(FileType: Option " ",Text,Excel,Word,Custom,Xml,Htm,Xsd,Xslt): Text[255];
    begin
        case FileType of
            FileType::Text:
                exit(Text003);
            FileType::Excel:
                exit(Text004);
            FileType::Word:
                exit(Text005);
            FileType::Xml:
                exit(Text006);
            FileType::Htm:
                exit(Text007);
            FileType::Xsd:
                exit(Text008);
            FileType::Xslt:
                exit(Text009);
            FileType::Custom:
                exit('');
        end;
    end;

    local procedure CheckFileNameForFileType(DefaultFileName: Text[1024]; FileExtension: Text[5]): Boolean;
    var
        Position: Integer;
    begin
        Position := STRPOS(UPPERCASE(DefaultFileName), FileExtension);
        exit((Position > 0) and (Position - 1 = STRLEN(DefaultFileName) - STRLEN(FileExtension)));
    end;
}


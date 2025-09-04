report 50406 "Vendor Item Qc Analysis-1"
{
    // version QC1.00

    //  Software Technologies
    // -----------------------------------------
    // Project : Quality Control Addon
    // QC1.00.00
    // No. Sign          Dev     Date            Description
    // --------------------------------------------------------------------------
    // 01  QC1.00.00     GB   07-20-09  New Report.
    Caption = 'Vendor Item Qc Analysis';
    DefaultLayout = RDLC;
    RDLCLayout = '.vscode/ReportLayout/Vendor Item Qc Analysis.rdlc';
    ApplicationArea = All;
    UsageCategory = ReportsAndAnalysis;

    dataset
    {
        dataitem("Inspection Receipt Header"; "Inspection Receipt Header")
        {
            DataItemTableView = SORTING("Vendor No.", "Item No.") WHERE(Status = FILTER(<> false));
            PrintOnlyIfDetail = false;
            RequestFilterFields = "Item No.", "Vendor No.";
            column(Inspection_Receipt_Header__No__; "No.")
            {
            }
            column(CompAddr_1_; CompAddr[1])
            {
            }
            column(CompAddr_2_; CompAddr[2])
            {
            }
            column(CompAddr_3_; CompAddr[3])
            {
            }
            column(CompAddr_4_; CompAddr[4])
            {
            }
            column(VendorInfo_3_; VendorInfo[3])
            {
            }
            column(VendorInfo_2_; VendorInfo[2])
            {
            }
            column(VendorInfo_1_; VendorInfo[1])
            {
            }
            column(Rej; Rej)
            {
            }
            column(Accpt; Accpt)
            {
            }
            column(RejQty; RejQty)
            {
            }
            column(AccptQty; AccptQty)
            {
            }
            column(TotalQty; TotalQty)
            {
            }
            column(Inspection_Receipt_Header__Item_Description_; "Item Description")
            {
            }
            column(Inspection_Receipt_Header__Item_No__; "Item No.")
            {
            }
            column(Inspection_Receipt_Header__No__Caption; FIELDCAPTION("No."))
            {
            }
            column(Vendor___Item_Quality_AnalysisCaption; Vendor___Item_Quality_AnalysisCaptionLbl)
            {
            }
            column(Company_Name__Caption; Company_Name__CaptionLbl)
            {
            }
            column(Compnay_Address__Caption; Compnay_Address__CaptionLbl)
            {
            }
            column(Compnay_Address2__Caption; Compnay_Address2__CaptionLbl)
            {
            }
            column(City__Caption; City__CaptionLbl)
            {
            }
            column(Rej__Caption; Rej__CaptionLbl)
            {
            }
            column(Accepted__Caption; Accepted__CaptionLbl)
            {
            }
            column(Qty_RejectedCaption; Qty_RejectedCaptionLbl)
            {
            }
            column(Qty_AcceptedCaption; Qty_AcceptedCaptionLbl)
            {
            }
            column(Total_QtyCaption; Total_QtyCaptionLbl)
            {
            }
            column(Inspection_Receipt_Header__Item_Description_Caption; Inspection_Receipt_Header__Item_Description_CaptionLbl)
            {
            }
            column(Inspection_Receipt_Header__Item_No__Caption; Inspection_Receipt_Header__Item_No__CaptionLbl)
            {
            }
            column(AddressCaption; AddressCaptionLbl)
            {
            }
            column(Vendor_NameCaption; Vendor_NameCaptionLbl)
            {
            }
            column(Vendor_No_Caption; Vendor_No_CaptionLbl)
            {
            }
            column(Inspection_Receipt_Header_Vendor_No_; "Vendor No.")
            {
            }

            trigger OnAfterGetRecord();
            begin
                VendorInfo[1] := "Vendor No.";
                VendorInfo[2] := "Vendor Name";
                VendorInfo[3] := Address;
                VendorInfo[4] := "Address 2";
                COMPRESSARRAY(VendorInfo);

                //ADSK>>
                /*
                if ISSERVICETIER then begin
                    CLEAR(AccptQty);
                    CLEAR(RejQty);
                    CLEAR(TotalQty);
                    CLEAR(Accpt);
                    CLEAR(Rej);
                end;
                */
                //ADSK<<

                if Status = Status::"False" then
                    AccptQty := Quantity
                else
                    if Status = Status::"True" then
                        RejQty := Quantity;
                TotalQty := AccptQty + RejQty;
                if TotalQty = 0 then
                    exit;
                Accpt := (AccptQty / TotalQty) * 100;
                Rej := (RejQty / TotalQty) * 100;
            end;

            trigger OnPreDataItem();
            begin
                CompInfo.GET;
                CompAddr[1] := CompInfo.Name;
                CompAddr[2] := CompInfo.Address;
                CompAddr[3] := CompInfo."Address 2";
                CompAddr[4] := CompInfo.City;
                COMPRESSARRAY(CompAddr);
            end;
        }
    }

    requestpage
    {

        layout
        {
        }

        actions
        {
        }
    }

    labels
    {
    }

    var
        VendorInfo: array[4] of Text[50];
        TotalQty: Integer;
        AccptQty: Integer;
        RejQty: Integer;
        UnderProgs: Integer;
        Accpt: Decimal;
        Rej: Decimal;
        CompInfo: Record "Company Information";
        CompAddr: array[4] of Text[30];
        Vendor___Item_Quality_AnalysisCaptionLbl: Label 'Vendor - Item Quality Analysis';
        Company_Name__CaptionLbl: Label 'Company Name :';
        Compnay_Address__CaptionLbl: Label 'Compnay Address :';
        Compnay_Address2__CaptionLbl: Label 'Compnay Address2 :';
        City__CaptionLbl: Label 'City :';
        Rej__CaptionLbl: Label 'Rej %';
        Accepted__CaptionLbl: Label 'Accepted %';
        Qty_RejectedCaptionLbl: Label 'Qty Rejected';
        Qty_AcceptedCaptionLbl: Label 'Qty Accepted';
        Total_QtyCaptionLbl: Label 'Total Qty';
        Inspection_Receipt_Header__Item_Description_CaptionLbl: Label 'Item Description';
        Inspection_Receipt_Header__Item_No__CaptionLbl: Label 'Item No.';
        AddressCaptionLbl: Label 'Address';
        Vendor_NameCaptionLbl: Label 'Vendor Name';
        Vendor_No_CaptionLbl: Label 'Vendor No.';
}


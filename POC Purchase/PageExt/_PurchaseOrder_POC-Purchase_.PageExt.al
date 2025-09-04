pageextension 50702 "PurchaseOrder_POC-Purchase" extends "Purchase Order"
{
    layout
    {

        modify("No.")
        {
            Visible = true;
        }
        modify("Shipment Method Code")
        {
            Caption = 'Delivery Term';
        }
        addafter("Shipment Method Code")
        {
            field(Destination; rec.Destination)
            {
                ApplicationArea = all;

                trigger OnLookup(var Text: Text): Boolean
                var
                    Port: Record "Port_POC-Log_Shp";
                begin
                    port.Reset();
                    if port.FindFirst() then begin
                        if Page.RunModal(Page::"Port List_POC-Log_Shp", port) = Action::LookupOK then Rec.Destination := port.Description;
                    end;
                end;
            }
        }
        addafter("Buy-from Country/Region Code")
        {
            field("Country Name"; rec."Country Name")

            {
                ApplicationArea = all;
                Editable = false;
            }
        }

        modify("Buy-from Vendor No.")
        {
            trigger OnAfterValidate()
            var
                Vendor: Record Vendor;
                "Country/Region": record "Country/Region";

            begin
                Vendor.Reset();
                Vendor.SetRange(vendor."No.", rec."Buy-from Vendor No.");
                if Vendor.FindFirst() then begin
                    rec."Your Reference" := Vendor."Your Reference";
                    rec.Modify();
                end;
                "Country/Region".Reset();
                "Country/Region".SetRange(Code, rec."Buy-from Country/Region Code");
                if "Country/Region".FindFirst() then
                    rec."Country Name" := "Country/Region".Name;
                rec.Modify();
            end;

        }

        addafter("Buy-from Vendor Name")
        {
            field("Trans Type"; rec."Trans Type")
            {
                ApplicationArea = all;
            }
        }

        addafter(General)
        {
            group("POC-Purchase")
            {
                field("Freight Term Code"; Rec."Freight Term Code")
                {
                    ApplicationArea = all;

                    //TMY/Samia//241123//POC Bug Tracking-v1.0
                    trigger OnLookup(var Text: Text): Boolean
                    var
                        ShipmentMethod: Record "Shipment Method";
                    begin
                        ShipmentMethod.Reset();
                        if ShipmentMethod.FindFirst() then begin
                            if Page.RunModal(Page::"Shipment Methods", ShipmentMethod) = Action::LookupOK then
                                Rec."Freight Term Code" := ShipmentMethod.Code
                        end;
                    end;
                }
                field(Packing; Rec."Packing Types")
                {
                    ApplicationArea = all;
                    Caption = 'Packing Types';
                    trigger OnLookup(var Text: Text): Boolean
                    var
                        Packings: Record Packings;
                        SCO: Record "SalesCall-offHdr_POC-Log_Shp";
                    begin
                        if Page.RunModal(Page::"Packing List", Packings) = Action::LookupOK then begin
                            Rec."Packing Types" := Packings.Code;
                        end;
                    end;
                }
                field("PR No."; rec."PR No.")
                {
                    ApplicationArea = all;
                    Editable = false;
                }

                field("Your Contract No"; Rec."Your Contract No")
                {
                    ApplicationArea = all;
                }
                field(Brooker; rec.Brooker)
                {
                    ApplicationArea = all;
                    Caption = 'Broker';

                    trigger OnValidate()
                    var
                        Vendor: Record Vendor;
                    begin
                        Vendor.Reset();
                        Vendor.SetRange("No.", rec.Brooker);
                        if Vendor.FindFirst() then
                            Rec.Brooker := Vendor.Name;
                    end;
                }
                field("Broker Contract No"; Rec."Broker Contract No")
                {
                    ApplicationArea = all;
                }
                field("Other Comments No"; Rec."Other Comments No")
                {
                    ApplicationArea = All;

                    trigger OnLookup(var Text: Text): Boolean
                    var
                        OtherComments: Record "Other Comment Header_POC-Purch";
                    begin
                        //OtherComments.Reset();
                        //if OtherComments.FindFirst() then begin
                        if Page.RunModal(Page::"Other Comment List_POC-Purch", OtherComments) = Action::LookupOK then Rec."Other Comments No" := OtherComments."Other Comment No" // end;
                    end;
                }
                field("Marking No."; Rec."Marking No.")
                {
                    ShowMandatory = true;
                    ApplicationArea = All;
                    Visible = false; //TMY/Samia//241123//POC Bug Tracking-v1.0

                    trigger OnLookup(var Text: Text): Boolean
                    var
                        Marking: Record "Marking Header_POC-Purchase";
                    begin
                        // Marking.Reset();
                        // if Marking.FindFirst() then begin
                        if Page.RunModal(Page::"Marking List_POC-Purchase", Marking) = Action::LookupOK then Rec."Marking No." := Marking."Marking No.";
                        // end;
                    end;
                }
                field("Vendor PO Date"; Rec."Vendor PO Date")
                {
                    ApplicationArea = all;
                }
                field("Equipment Type"; Rec."Equipment Type")
                {
                    ApplicationArea = all;
                    trigger OnLookup(var Text: Text): Boolean
                    var
                        Equipment: Record "Equipment Type_POC-Log_Shp";
                    begin
                        if Page.RunModal(Page::"Equipment Type_POC-Log_Shp", Equipment) = Action::LookupOK then
                            Rec."Equipment Type" := Equipment.Code;
                    end;
                }
                field(Incoterm; Rec.Incoterm)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Incoterm field.';
                }
                field("Specification ID"; Rec."Specification ID")
                {
                    ShowMandatory = true;
                    ApplicationArea = all;
                    Visible = false;

                    // trigger OnLookup(var Text: Text): Boolean
                    // var
                    //     Specification: Record "Specification Header";
                    //     PurchLine: Record "Purchase Line";
                    // begin
                    //     Specification.Reset();
                    //     if Specification.FindFirst() then begin
                    //         if Page.RunModal(Page::"Specification List", Specification) = Action::LookupOK then begin
                    //             Rec."Specification ID" := Specification."Spec ID";
                    //             if rec."Specification ID" <> xRec."Specification ID" then begin
                    //                 PurchLine.Reset();
                    //                 PurchLine.SetRange("Document No.", Rec."No.");
                    //                 if PurchLine.FindFirst() then begin
                    //                     repeat
                    //                         PurchLine."Specification ID" := Rec."Specification ID";
                    //                         PurchLine.Modify();
                    //                     until PurchLine.Next() = 0;
                    //                     CurrPage.PurchLines.Page.UpdatePage();
                    //                 end;
                    //             end;
                    //         end;
                    //     end;
                    // end;
                }

                field("Order Type"; Rec."Order Type")
                {
                    ShowMandatory = true;

                    ApplicationArea = all;
                    // trigger OnValidate()
                    // var
                    //     PurchLine: Record "Purchase Line";
                    // begin
                    //     PurchLine.Reset();
                    //     PurchLine.SetRange("Document Type", rec."Document Type");
                    //     PurchLine.SetRange("Document No.", rec."No.");
                    //     if PurchLine.FindFirst() then
                    //         // SetFieldsVisible(true, false, false);
                    //     PurchLine.SetFieldsVisible(SpecVisible)
                    // end;
                }

                // tmy // ADARSH // 08-1-25

                field(Closed; rec.Closed)
                {
                    ApplicationArea = all;
                }

                // tmy // ADARSH // 08-1-25


            }

        }
        addafter(Status)
        {
            field(Remark; rec.Remark)
            {
                ApplicationArea = all;
                MultiLine = true;

                trigger OnValidate()
                begin
                    // setRemarkData(RemarkText);
                    rec.Modify();
                end;
            }
            field("Terms & Conditions"; "Terms & Conditions")
            {
                ApplicationArea = all;
            }
        }
    }
    actions
    {
        addafter(CopyDocument)
        {
            action("Create Inspection Datasheets")
            {
                Caption = 'Create Inspection Datasheets';
                Image = CreateDocument;
                Promoted = true;
                PromotedCategory = Process;
                ApplicationArea = All;
                trigger OnAction()
                var
                    PurchaseLine: Record "Purchase Line";
                begin
                    CurrPage.PurchLines.Page.CreateInspectionDataSheets();
                end;
            }
        }
        addafter("Create &Whse. Receipt")
        {
            action(OtherComments)
            {
                Caption = 'Other Comments';
                ApplicationArea = all;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                Image = ViewComments;

                trigger OnAction()
                var
                    OtherCommentDocument: Page "Other Comments_POC-Purch";
                    OtherCommentRecord: Record "Other Comment Header_POC-Purch";
                begin
                    if OtherCommentRecord.Get(Rec."Other Comments No") then begin
                        OtherCommentDocument.SetRecord(OtherCommentRecord);
                        OtherCommentDocument.Run;
                    end
                    else
                        Message('No other comment for this purchase order.');
                end;
            }
            action(Marking)
            {
                Caption = 'Marking';
                ApplicationArea = all;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                Image = Document;

                trigger OnAction()
                var
                    MarkingDocument: Page "Markings_POC-Purchase";
                    MarkingRecord: Record "Marking Header_POC-Purchase";
                begin
                    if MarkingRecord.Get(Rec."Marking No.") then begin
                        MarkingDocument.SetRecord(MarkingRecord);
                        MarkingDocument.Run;
                    end
                    else
                        Message('No marking for this purchase order.');
                end;
            }
        }
        addafter("O&rder")
        {
            action("Reports")
            {
                Caption = 'Purchase Order Oil';
                ApplicationArea = all;
                Promoted = true;
                PromotedCategory = Report;
                PromotedIsBig = true;
                Image = Report;

                trigger OnAction()
                var
                    PurchaseOrderReport: Report "Purchase Order oil";
                    purchsaeHeader: Record "Purchase Header";
                begin
                    purchsaeHeader.Reset();
                    purchsaeHeader.SetRange("No.", rec."No.");
                    purchsaeHeader.SetRange("Document Type", rec."Document Type");
                    if purchsaeHeader.find('-') then begin
                        report.Run(50670, true, true, purchsaeHeader);
                    end;

                end;
            }

            action("Purchase Order general")
            {
                Caption = 'Purchase Order General';
                ApplicationArea = all;
                Promoted = true;
                PromotedCategory = Report;
                PromotedIsBig = true;
                Image = Report;

                trigger OnAction()
                var
                    PurchaseOrderReport: Report "Purchase Order General";
                    purchsaeHeader: Record "Purchase Header";
                begin
                    purchsaeHeader.Reset();
                    purchsaeHeader.SetRange("No.", rec."No.");
                    purchsaeHeader.SetRange("Document Type", rec."Document Type");
                    if purchsaeHeader.find('-') then begin
                        report.Run(50671, true, true, purchsaeHeader);
                    end;

                end;
            }
        }
    }
    // trigger OnAfterGetRecord()
    // var
    //     ICInboxOutBoxMgt: Codeunit ICInboxOutboxMgt;
    // begin
    //     RemarkText := getRemarkData();

    // end;

    var
        SpecVisible: Boolean;
    // RemarkText: Text;



    // procedure getRemarkData() RemarkData: Text
    // var
    //     TypeHelper: Codeunit "Type Helper";
    //     InStream: InStream;
    // begin
    //     CalcFields("Remark");
    //     "Remark".CreateInStream(InStream, TextEncoding::UTF8);
    //     exit(TypeHelper.TryReadAsTextWithSepAndFieldErrMsg(InStream, TypeHelper.LFSeparator(), FieldName("Remark")));

    // end;

    // procedure setRemarkData(NewRemarkData: Text)
    // var
    //     OutStream: OutStream;
    // begin
    //     Clear("Remark");
    //     "Remark".CreateOutStream(OutStream, TextEncoding::UTF8);
    //     OutStream.WriteText(NewRemarkData);
    //     Modify();
    // end;


}

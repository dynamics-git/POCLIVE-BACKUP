pageextension 50400 "Item Card" extends "Item Card"
{
    layout
    {
        addafter("Service Item Group")
        {
            field("Oil Type"; "Oil Type")
            {
                ApplicationArea = all;
            }
        }
        // modify("Description 2")
        // {
        //     Visible = true;
        // }
        addafter("Gross Weight")
        {
            field("Flexibag Tare Weight"; "Flexibag Tare Weight")
            {
                ApplicationArea = all;
            }
        }
        addlast(Item)
        {



            field("BUSINESS AREA"; Rec."BUSINESS AREA")
            {

                // ApplicationArea = All;
                ApplicationArea = Dimensions;
                ToolTip = 'Specifies the value of the BUSINESS AREA field.';
                Visible = false;

                //PMS 48
                //TMY/Samia//030123// As per Prem and General Ledger Setup shortcut dimension 3 value is used.
                trigger OnLookup(var Text: Text): Boolean
                var
                    GLS: Record "General Ledger Setup";
                    DV: Record "Dimension Value";
                begin
                    GLS.Get();
                    DV.Reset();
                    DV.SetRange("Dimension Code", GLS."Shortcut Dimension 3 Code");
                    if DV.FindSet() then begin
                        if Page.RunModal(Page::"Dimension Values", DV) = Action::LookupOK then Rec."BUSINESS AREA" := DV.Code;
                    end;
                end;
                //

            }
            field("MPOB CODE"; Rec."MPOB CODE")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the value of the MPOB CODE field.';
                Visible = true;
                trigger OnLookup(var Text: Text): Boolean
                var
                    DelMethod: Record "Delivery Method_POC-Sales ";
                begin
                    if Page.RunModal(Page::"DeliveryMethod_POC-Sales ", DelMethod) = Action::LookupOK then
                        Rec."MPOB CODE" := DelMethod."Delivery Method No";
                end;
            }
            field("AOMG CODE"; Rec."AOMG CODE")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the value of the AOMG CODE field.';
                Visible = true;
                trigger OnLookup(var Text: Text): Boolean
                var
                    AOMG: Record AOMG;
                begin
                    if Page.RunModal(Page::"AOMG List", AOMG) = Action::LookupOK then
                        Rec."AOMG CODE" := AOMG."Code";
                end;
            }
            field("REFERENCE ID"; Rec."REFERENCE ID")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the value of the REFERENCE ID field.';
            }
            field("PACKED ITEM"; Rec."PACKED ITEM")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the value of the PACKED ITEM field.';
                trigger OnLookup(var Text: Text): Boolean
                var
                    PackedItem: Record "Packed Item";
                begin
                    if Page.RunModal(Page::"Packed Item", PackedItem) = Action::LookupOK then
                        Rec."PACKED ITEM" := PackedItem."Code";
                end;
            }
            field(RSPO; RSPO)
            {
                ApplicationArea = all;
            }
            field("RSPO MB"; "RSPO MB")
            {
                ApplicationArea = all;

            }
            field("RSPO SG"; "RSPO SG")
            {
                ApplicationArea = all;
            }
        }

        addafter(Item)
        {
            group("POC-Sales")
            {
                field(Status; Rec.Status)
                {
                    ApplicationArea = All;
                }
                field("Order Type"; Rec."Order Type")
                {
                    ApplicationArea = All;
                }
                field("Reverse BOM"; Rec."Reverse BOM")
                {
                    ApplicationArea = All;
                }
            }
        }
        addafter(Item)
        {
            group("QC")
            {
                field("Spec ID"; "Spec ID") { ApplicationArea = all; }
                field("QC Enabled"; "QC Enabled") { ApplicationArea = all; }
                field("Lots Accept"; "Lots Accept") { ApplicationArea = all; }
                field("Quantity Under Inspection"; "Quantity Under Inspection") { ApplicationArea = all; }
                field("Quantity Rejected"; "Quantity Rejected") { ApplicationArea = all; }
                field("WIP Spec ID"; "WIP Spec ID") { ApplicationArea = all; }
                field("WIP QC Enabled"; "WIP QC Enabled") { ApplicationArea = all; }
                field("Quantity Accepted"; "Quantity Accepted") { ApplicationArea = all; }
                field("Quantity Rework"; "Quantity Rework") { ApplicationArea = all; }
                field("Quantity Sent for Rework"; "Quantity Sent for Rework") { ApplicationArea = all; }
                field("Rejection Location"; "Rejection Location") { ApplicationArea = all; }
            }
        }
        addafter("Base Unit of Measure")
        {
            field("POC Unit of Measure"; "POC Unit of Measure")
            {
                ApplicationArea = all;
            }
        }
        addafter(Description)
        {
            //field("Description 2"; rec."Description 2")
            // {
            //ApplicationArea = all;
            //}
            field("Detailed Description"; rec."Detailed Description")
            {
                ApplicationArea = all;
                MultiLine = true;
                trigger OnValidate()
                begin
                    // setDetailDescription(DetaildDesc);
                    rec.Modify();
                end;
            }
            //TMY / AYAN / 100225 / adding new dummy item
            field("Dummy Item"; Rec."Dummy Item")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the value of the Dummy Item field.', Comment = '%';
            }
        }
    }
    actions
    {
        addafter("Export Item Data")
        {
            action("Quality Ledger Entries")
            {
                Caption = 'Quality Ledger Entries';
                Promoted = true;
                Image = ItemLedger;
                ApplicationArea = "#Basic", "#Suite";
                PromotedCategory = Category5;
                PromotedIsBig = true;
                RunObject = page "Quality Ledger Entries";
                RunPageLink = "Item No." = field("No.");
                RunPageView = SORTING("Item No.") ORDER(Descending);
            }
            action("Quality Item Ledger Entries")
            {
                Caption = 'Quality Item Ledger Entries';
                Promoted = true;
                Image = ItemLedger;
                ApplicationArea = "#Basic", "#Suite";
                PromotedCategory = Category5;
                PromotedIsBig = true;
                RunObject = page "Quality Item Ledger Entries";
                RunPageLink = "Item No." = field("No.");
                RunPageView = SORTING("Item No.") ORDER(Descending);
            }
            action("Yield List")
            {
                Image = Comment;
                ApplicationArea = All;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                RunObject = page "Yield List";
                RunPageLink = "No." = field("No.");
            }
        }
    }

    // trigger OnAfterGetRecord()
    // var
    //     ICInboxOutBoxMgt: Codeunit ICInboxOutboxMgt;
    // begin
    //     // DetaildDesc := getDetailDescription();

    // end;

    var
    // DetaildDesc: Text;


    // procedure getDetailDescription() DetailDescription: Text
    // var
    //     TypeHelper: Codeunit "Type Helper";
    //     InStream: InStream;
    // begin
    //     CalcFields("Detailed Description");
    //     "Detailed Description".CreateInStream(InStream, TextEncoding::UTF8);
    //     exit(TypeHelper.TryReadAsTextWithSepAndFieldErrMsg(InStream, TypeHelper.LFSeparator(), FieldName("Detailed Description")));

    // end;

    // procedure setDetailDescription(NewDetailDescription: Text)
    // var
    //     OutStream: OutStream;
    // begin
    //     Clear("Detailed Description");
    //     "Detailed Description".CreateOutStream(OutStream, TextEncoding::UTF8);
    //     OutStream.WriteText(NewDetailDescription);
    //     Modify();
    // end;
}
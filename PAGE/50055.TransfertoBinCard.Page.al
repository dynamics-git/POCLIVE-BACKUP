page 50055 "Transfer to Bin Header"
{
    Caption = 'Transfer to Bin';
    PageType = Document;
    SourceTable = "Transfer To Bin Header";
    RefreshOnActivate = true;

    layout
    {
        area(Content)
        {
            Group(General)
            {
                field("No."; Rec."No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the No. field.', Comment = '%';
                    Editable = rec.Status = rec.Status::Open;
                }

                field("Transfer-from Code"; Rec."Transfer-from Code")
                {
                    ApplicationArea = all;
                    Caption = 'Location';
                    ToolTip = 'Specifies the value of the Transfer-from Code field.', Comment = '%';
                    Editable = rec.Status = rec.Status::Open;

                    trigger OnValidate()
                    var
                        locations: Record Location;
                        country: Record "Country/Region";
                        RecLine: Record "Transfer To Bin Line";
                    begin
                        IsTransferLinesEditable := Rec.TransfertoBinLinesEditable();//TECSA VR 14.10.2024
                        locations.Reset();
                        locations.SetRange(Code, Rec."Transfer-from Code");
                        IF locations.FindFirst() then begin
                            Rec."Transfer-from Name" := locations.Name;
                            Rec."Transfer-from Name 2" := locations."Name 2";
                            rec."Transfer-from Address" := locations.Address;
                            Rec."Transfer-from Address 2" := locations."Address 2";
                            Rec."Transfer-from City" := locations.City;
                            Rec."Transfer-from Post Code" := locations."Post Code";
                            Rec."Trsf.-from Country/Region Code" := locations."Country/Region Code";
                            Rec."Transfer-from Contact" := locations.Contact;
                            country.Reset();
                            country.SetRange(Code, locations."Country/Region Code");
                            IF country.FindFirst() then
                                Rec."Transfer-from County" := country.Name;
                            Rec.Modify();
                        end;

                        RecLine.Reset();
                        RecLine.SetRange("Document No.", Rec."No.");
                        if RecLine.FindSet() then
                            RecLine.ModifyAll("Transfer-from Code", rec."Transfer-from Code");

                    end;

                }
                field("Posting Date"; Rec."Posting Date")
                {
                    ApplicationArea = all;
                    ToolTip = 'Specifies the value of the Posting Date field.', Comment = '%';
                }
                field("Assigned User ID"; Rec."Assigned User ID")
                {
                    ApplicationArea = all;
                    ToolTip = 'Specifies the value of the Assigned User ID field.', Comment = '%';
                    Editable = rec.Status = rec.Status::Open;
                }
                field(Status; Rec.Status)
                {
                    ApplicationArea = all;
                    ToolTip = 'Specifies the value of the Status field.', Comment = '%';
                    Editable = false;
                }
                field(Closed; Closed)
                {
                    ApplicationArea = all;
                    Editable = true;
                }
                field("External Doc. No."; "External Doc. No.")
                {
                    ApplicationArea = all;
                    Editable = true;
                }
                field("Ref Order No.";"Ref Order No."){
                    ApplicationArea = all;
                    Editable = true;
                }
            }
            part(TransferLines; "Transfer to Bin Line Subform")
            {
                Caption = 'Transfer Bin Lines';
                ApplicationArea = all;
                SubPageLink = "Document No." = field("No.");
                UpdatePropagation = Both;
                Editable = IsTransferLinesEditable;
                Enabled = IsTransferLinesEditable;
            }
            group("Address & Contact")
            {

                field("Transfer-from Name"; Rec."Transfer-from Name")
                {
                    ApplicationArea = all;
                    ToolTip = 'Specifies the value of the Transfer-to Name field.', Comment = '%';
                    Caption = 'Name';
                }
                field("Transfer-from Name 2"; Rec."Transfer-from Name 2")
                {
                    ApplicationArea = all;
                    ToolTip = 'Specifies the value of the Transfer-to Name 2 field.', Comment = '%';
                    Caption = 'Name 2';
                }
                field("Transfer-from Address"; Rec."Transfer-from Address")
                {
                    ApplicationArea = all;
                    ToolTip = 'Specifies the value of the Transfer-to Address field.', Comment = '%';
                    Caption = 'Address';
                }
                field("Transfer-from Address 2"; Rec."Transfer-from Address 2")
                {
                    ApplicationArea = all;
                    ToolTip = 'Specifies the value of the Transfer-to Address 2 field.', Comment = '%';
                    Caption = 'Address 2';
                }
                field("Transfer-from City"; Rec."Transfer-from City")
                {
                    ApplicationArea = all;
                    ToolTip = 'Specifies the value of the Transfer-to City field.', Comment = '%';
                    Caption = 'City';
                }
                field("Transfer-from Post Code"; Rec."Transfer-from Post Code")
                {
                    ApplicationArea = all;
                    ToolTip = 'Specifies the value of the Transfer-to Post Code field.', Comment = '%';
                    Caption = 'Post Code';
                }
                field("Transfer-from County"; Rec."Transfer-from County")
                {
                    ApplicationArea = all;
                    ToolTip = 'Specifies the value of the Transfer-to County field.', Comment = '%';
                    Caption = 'County';
                }
                field("Transfer-from Contact"; Rec."Transfer-from Contact")
                {
                    ApplicationArea = all;
                    ToolTip = 'Specifies the value of the Transfer-to Contact field.', Comment = '%';
                    Caption = 'Contact';
                }



            }
            group(Shipment)
            {
                field("Shipment Date"; Rec."Shipment Date")
                {
                    ApplicationArea = all;
                    ToolTip = 'Specifies the value of the Shipment Date field.', Comment = '%';
                }
                field("Shipment Method Code"; Rec."Shipment Method Code")
                {
                    ApplicationArea = all;
                    ToolTip = 'Specifies the value of the Shipment Method Code field.', Comment = '%';
                }
                field("Shipping Agent Service Code"; Rec."Shipping Agent Service Code")
                {
                    ApplicationArea = all;
                    ToolTip = 'Specifies the value of the Shipping Agent Service Code field.', Comment = '%';
                }
                field("Shipping Agent Code"; Rec."Shipping Agent Code")
                {
                    ApplicationArea = all;
                    ToolTip = 'Specifies the value of the Shipping Agent Code field.', Comment = '%';
                }
                field("Receipt Date"; Rec."Receipt Date")
                {
                    ApplicationArea = all;
                    ToolTip = 'Specifies the value of the Receipt Date field.', Comment = '%';
                }
            }
        }
    }
    actions
    {
        area(processing)
        {
            action("Post")
            {
                ApplicationArea = all;
                Image = Post;
                Promoted = true;
                PromotedCategory = Process;

                trigger OnAction()
                var
                    TransferToBinLine: Record "Transfer To Bin Line";
                begin
                    TrnBinJnlMgmt.PostJournal(Rec);
                    // checkForArchive();//TECSA VR 12.10.2024
                end;

            }
        }
    }

    var
        TrnBinJnlMgmt: Codeunit "Transfer To Bin Jnl Mgmt";
        IsTransferLinesEditable: Boolean;//TECSA VK 14.10.2024
    // DeleteOnClose: Boolean; //TECSA VR 12.10.2024


    trigger OnOpenPage()
    var
        users: Record User;
    begin
        // DeleteOnClose := false;//TECSA VR 12.10.2024
        If Rec."Assigned User ID" = '' then begin
            Users.Reset();
            Users.SetRange("User Name", UserId);
            If Users.FindFirst() then
                Rec."Assigned User ID" := Users."User Name";
        end;
        IsTransferLinesEditable := Rec.TransfertoBinLinesEditable();//TECSA VR 14.10.2024
    end;
    //TECSA VR 14.10.2024
    trigger OnAfterGetCurrRecord()
    begin
        IsTransferLinesEditable := Rec.TransfertoBinLinesEditable();
    end;
    //TECSA VR 14.10.2024
    //TECSA VR 12.10.2024
    // trigger OnClosePage()
    // begin
    //     if DeleteOnClose then
    //         Rec.Delete(false);
    // end;
    //TECSA VR 12.10.2024
    local procedure checkForArchive()
    var
        transBinLine: Record "Transfer To Bin Line";
        allLinePosted: Boolean;
    begin
        allLinePosted := true;
        transBinLine.Reset();
        transBinLine.SetRange("Document No.", Rec."No.");
        transBinLine.SetRange("Transfer-from Code", rec."Transfer-from Code");
        If transBinLine.FindSet() then begin
            repeat
                IF (transBinLine."Qty. to Ship" <> 0) and (transBinLine.Quantity <> transBinLine."Qty. Shipped") then
                    allLinePosted := false;
            until transBinLine.Next() = 0;
        end;

        if allLinePosted then begin
            //TECSA VR 12.10.2024
            // TrnBinJnlMgmt.ArchiveTransferToBinDocument(rec, transBinLine);
            // DeleteOnClose := true;
            //TECSA VR 12.10.2024
            CurrPage.Update(false);
            CurrPage.Close();

        end else begin
            // DeleteOnClose := false;  //TECSA VR 12.10.2024
            CurrPage.Update(false);
        end;

    end;

}

pageextension 50058 "Transfer Order" extends "Transfer Order"
{

    layout
    {
        modify("Transfer-to Code")
        {
            trigger OnAfterValidate()
            var
                Country: Record "Country/Region";
            begin
                Country.Reset();
                Country.SetRange(Code, rec."Trsf.-to Country/Region Code");
                if Country.FindFirst() then begin
                    rec."Transfer to Country Name" := Country.Name;
                    rec.Modify();
                end;
            end;
        }

        modify("Transfer-from Code")
        {
            trigger OnAfterValidate()
            var
                Country: Record "Country/Region";
            begin
                Country.Reset();
                Country.SetRange(Code, rec."Trsf.-from Country/Region Code");
                if Country.FindFirst() then begin
                    rec."Transfer from Country Name" := Country.Name;
                    rec.Modify();
                end;
            end;
        }
        modify("Trsf.-to Country/Region Code")
        {
            trigger OnAfterValidate()
            var
                Country: Record "Country/Region";
            begin
                Country.Reset();
                Country.SetRange(Code, rec."Trsf.-to Country/Region Code");
                if Country.FindFirst() then begin
                    rec."Transfer to Country Name" := Country.Name;
                    rec.Modify();
                end;
            end;
        }

        // Add changes to page layout here
        addafter("Trsf.-to Country/Region Code")
        {
            field("Transfer to Country Name"; "Transfer to Country Name")
            {
                ApplicationArea = all;
            }

        }
        addafter(Status)
        {
            field("External Document No."; "External Document No.")
            {
                ApplicationArea = all;
                Visible = true;
            }
            field("Blanket Order No."; "Blanket Order No.")
            {
                ApplicationArea = all;
                trigger OnValidate()
                var
                    Blanket: Record "Sales Header";
                    country: Record "Country/Region";
                begin
                    Blanket.Reset();
                    Blanket.SetRange("Document Type", Blanket."Document Type"::"Blanket Order");
                    Blanket.SetRange("No.", "Blanket Order No.");
                    if Blanket.FindFirst() then begin
                        rec."Customer Name" := Blanket."Sell-to Customer Name";
                        rec."Customer No." := Blanket."Sell-to Customer No.";
                        rec."Sell-to Address" := Blanket."Sell-to Address";
                        rec."Sell-to Address 2" := Blanket."Sell-to Address 2";
                        rec."Sell-to City" := Blanket."Sell-to City";
                        rec."Sell-to Contact" := Blanket."Sell-to Contact";
                        rec."Sell-to Post Code" := Blanket."Sell-to Post Code";
                        country.Reset();
                        country.SetRange(Code, Blanket."Sell-to Country/Region Code");
                        if country.FindFirst() then
                            rec."Sell-to Country" := country.Name;
                            // rec.Modify();
                    end;
                end;
            }
            field("Customer No."; "Customer No.")
            {
                ApplicationArea = all;
                Editable = false;
            }
            field("Customer Name"; "Customer Name")
            {
                ApplicationArea = all;
                Editable = false;
            }
            field("Sell-to Address"; "Sell-to Address")
            {
                ApplicationArea = all;
                Editable = false;
            }
            field("Sell-to Address 2"; "Sell-to Address 2")
            {
                ApplicationArea = all;
                Editable = false;
            }
            field("Sell-to City"; "Sell-to City")
            {
                ApplicationArea = all;
                Editable = false;
            }
            field("Sell-to Post Code"; "Sell-to Post Code")
            {
                ApplicationArea = all;
                Editable = false;
            }
            field("Sell-to Country"; "Sell-to Country")
            {
                ApplicationArea = all;
                Editable = false;
            }
            field("Sell-to Contact"; "Sell-to Contact")
            {
                ApplicationArea = all;
                Editable = false;
            }

        }
        modify("Trsf.-from Country/Region Code")
        {
            trigger OnAfterValidate()
            var
                Country: Record "Country/Region";
            begin
                Country.Reset();
                Country.SetRange(Code, rec."Trsf.-from Country/Region Code");
                if Country.FindFirst() then begin
                    rec."Transfer from Country Name" := Country.Name;
                    rec.Modify();
                end;
            end;
        }
        addafter("Trsf.-from Country/Region Code")
        {
            field("Transfer From Country Name"; "Transfer From Country Name")
            {
                ApplicationArea = all;
            }
            // tmy adarsh 23-1-25
            field(Closed; Closed)
            {
                ApplicationArea = all;
            }
            // tmy adarsh 23-1-25

        }


    }

    actions
    {
        // Add changes to page actions here
    }

    var
        "Sell-to Contact": Text[100];
        "Sell-to County": Text[30];
        myInt: Integer;
}
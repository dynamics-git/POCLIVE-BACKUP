page 50048 TransferOrder
{
    APIGroup = 'poc';
    APIPublisher = 'tecsa';
    APIVersion = 'v1.0';
    Caption = 'transferOrder';
    DelayedInsert = true;
    EntityName = 'TransferOrder';
    EntitySetName = 'TransferOrders';
    PageType = API;
    SourceTable = "Transfer Header";
    ODataKeyFields = SystemId;

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field("ID"; Rec.SystemId)
                {
                    Caption = 'SystemId';
                }
                field(no; Rec."No.")
                {
                    Caption = 'No.';
                }
                field(transferToName; Rec."Transfer-to Name")
                {
                    Caption = 'Transfer-to Name';
                }
                field(transferToName2; Rec."Transfer-to Name 2")
                {
                    Caption = 'Transfer-to Name 2';
                }
                field(transferToAddress; Rec."Transfer-to Address")
                {
                    Caption = 'Transfer-to Address';
                }
                field(transferToAddress2; Rec."Transfer-to Address 2")
                {
                    Caption = 'Transfer-to Address 2';
                }
                field(transferToCity; Rec."Transfer-to City")
                {
                    Caption = 'Transfer-to City';
                }
                field("TransfertoCountry"; "Transfer to Country Name")
                {

                }
                field(transferToPostCode; Rec."Transfer-to Post Code")
                {
                    Caption = 'Transfer-to Post Code';
                }
                field(transferToCounty; Rec."Transfer-to County")
                {
                    Caption = 'Transfer-to County';
                }
                field(transferToContact; Rec."Transfer-to Contact")
                {
                    Caption = 'Transfer-to Contact';
                }
                field(transferFromName; Rec."Transfer-from Name")
                {
                    Caption = 'Transfer-from Name';
                }
                field(transferFromName2; Rec."Transfer-from Name 2")
                {
                    Caption = 'Transfer-from Name 2';
                }
                field(transferFromAddress; Rec."Transfer-from Address")
                {
                    Caption = 'Transfer-from Address';
                }
                field(transferFromAddress2; Rec."Transfer-from Address 2")
                {
                    Caption = 'Transfer-from Address 2';
                }
                field(transferFromCity; Rec."Transfer-from City")
                {
                    Caption = 'Transfer-from City';
                }
                field("TransferFromCountry"; "Transfer From Country Name")
                {

                }
                field(transferFromPostCode; Rec."Transfer-from Post Code")
                {
                    Caption = 'Transfer-from Post Code';
                }
                field(transferFromCounty; Rec."Transfer-from County")
                {
                    Caption = 'Transfer-from County';
                }
                field(transferFromContact; Rec."Transfer-from Contact")
                {
                    Caption = 'Transfer-from Contact';
                }
                field("BlanketOrderNo"; "Blanket Order No.")
                {

                }
                field("CustomerNo"; "Customer No.") { }
                field("CustomerName"; "Customer Name") { }
                field("SelltoAddress"; "Sell-to Address")
                {
                    ApplicationArea = all;

                }
                field("SelltoAddress2"; "Sell-to Address 2")
                {
                    ApplicationArea = all;

                }
                field("SelltoCity"; "Sell-to City")
                {
                    ApplicationArea = all;

                }
                field("SelltoPostCode"; "Sell-to Post Code")
                {
                    ApplicationArea = all;

                }
                field("SelltoCountry"; "Sell-to Country")
                {
                    ApplicationArea = all;
                }
                field("SelltoContact"; "Sell-to Contact")
                {
                    ApplicationArea = all;
                
                }

                part(tranOrderLines; TransferOrderForAPI)
                {
                    ApplicationArea = all;
                    SubPageLink = "Document No." = field("No.");
                    EntityName = 'TreansferLine';
                    EntitySetName = 'tranOrderLines';

                }

            }

        }
    }
}

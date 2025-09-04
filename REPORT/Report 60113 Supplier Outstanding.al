report 60113 "Supplier Outstanding"
{ 
    Caption = 'Supplier Outstanding';
    DefaultLayout = RDLC;
    RDLCLayout = './src/RDLC/Supplier Outstanding.rdlc';
    //PreviewMode = PrintLayout;
    ApplicationArea = All;
    UsageCategory = ReportsAndAnalysis;


    dataset
    {
        dataitem("Company Information"; "Company Information")
        {
            DataItemTableView = sorting("Primary Key");
            column(COMPANYNAME; COMPANYNAME)
            {
            }
            column(Name; Name)                                                                                                                          
            { }
            column(Address; Address)
            { }
            column(Address_2; "Address 2")
            { }
            column(City; City)
            { }
            column(County; County)
            { }
            column(Phone_No_; "Phone No.")
            { }
            column(Fax_No_; "Fax No.")
            { }
            column(E_Mail; "E-Mail")
            { }

            // column(Home_Page; "Home Page")
            // { }

            column(Picutre; "Company Information".Picture)
            {
            }
            dataitem("Purchase Line";"Purchase Line")
            {
                // DataItemTableView = sorting("Item No.") where("Entry Type" = filter('Purchase'), "Document Type" = filter('Purchase Receipt'));
              
    
                column(Gross_Weight; "Gross Weight") { }
                //    CustName
                //    Custadd1
                //    CustAdd2
                //    Custpost
                //     custtel
                //     Custfax
                //    custCity
                // CustCountry
                // column(CustName; CustName) { }
                // column(Custadd1; Custadd1) { }
                // column(CustAdd2; CustAdd2) { }
                // column(Custpost; Custpost) { }
                // column(custtel; custtel) { }
                // column(Custfax; Custfax) { }
                // column(custcity; custcity) { }
                // column(CustCountry; CustCountry) { }




                


                }



                trigger OnAfterGetRecord()
                var
                    CompInfo: Record "Company Information";
                    Customer: Record Customer;
                    Country3: Record "Country/Region";

                begin
                    // CompInfo.get();
                    // if CompInfo.FindFirst() then begin
                    //     pictures := CompInfo.Picture;
                    // end;
                    // Customer.Reset();
                    // Customer.SetRange("No.", "Customer No.");
                    // if Customer.FindFirst() then begin
                    //     CustName := Customer.Name;
                    //     Custadd1 := Customer.Address;
                    //     CustAdd2 := Customer."Address 2";
                    //     Custpost := Customer."Post Code";
                    //     custtel := Customer."Phone No.";
                    //     Custfax := customer."Fax No.";
                    //     custCity := Customer.City;
                    //     country3.Reset();
                    //     Country3.SetRange(Code, Customer."Country/Region Code");
                    //     if country3.FindFirst() then
                    //         CustCountry := country3.Name;
                    // end;
                end;


            }



        }
    


    requestpage
    {
        AboutTitle = 'Teaching tip title';
        AboutText = 'Teaching tip content';
        layout
        {
            area(Content)
            {
                group("Date Filter")
                {

                    // field(Name; SourceExpression)
                    // {

                    // }
                    // field("Start Date"; "Start Date")
                    // {
                    //     ApplicationArea = all;
                    //     ShowMandatory = true;
                    //     // ClosingDates = true;
                    // }
                    // field("End Date"; "End Date")
                    // {
                    //     ApplicationArea = all;
                    //     ShowMandatory = true;
                    //     Visible = false;
                    // }

                    // field(PackedItemFilter; PackedItemFilter)
                    // {
                    //     ApplicationArea = all;
                    // }
                }
            }
        }

        actions
        {
            area(processing)
            {
                action(LayoutName)
                {

                }
            }
        }
    }

    // rendering
    // {
    //     layout(LayoutName)
    //     {
    //         Type = Excel;
    //         LayoutFile = 'mySpreadsheet.xlsx';
    //     }
    // }

    var
        QtyLoaded: Decimal;
        CustName: Text[100];
        custcity: text[30];
        CustCountry: Text[50];
        NewValueShpmt: Decimal;
        PortDiscDesc: text[50];
        PortDiscCount: text[50];
        PortLoadCount: text[50];
        PortLoadDesc: Text[50];
        Custadd1: text[100];
        CustAdd2: text[50];
        Custpost: code[20];
        custtel: text[30];
        Custfax: text[30];
        vendName: Text[100];
        AmtOrdExl: Decimal;
        RecDesc: Text[100];
        RecUom: Text[50];
        RecPoPrice: Decimal;
        RecQty: Decimal;
        SuppName: Text[100];
        BusDim: code[20];
        ProdDim: code[20];
        "Start Date": Date;
        "End Date": Date;

}
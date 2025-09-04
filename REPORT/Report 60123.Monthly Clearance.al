report 60123 "Monthly Clearance"
{
    Caption = 'Monthly Clearance';
    DefaultLayout = RDLC;
    RDLCLayout = './src/RDLC/Monthly Clearance.rdlc';
    //PreviewMode = PrintLayout;
    ApplicationArea = All;
    UsageCategory = ReportsAndAnalysis;


    dataset
    {
        dataitem("G/L Entry"; "G/L Entry")
        {
            RequestFilterFields = "Posting Date";
            DataItemTableView = sorting("Posting Date") order(ascending) where("G/L Account No." = filter('13040801'));
            column(G_L_Account_No_; "G/L Account No.") { }
            column(Posting_Date; "Posting Date") { }
            column(Reference_3; "Reference 3") { }
            column(Comment; Comment) { }
            column(Reference_2; "Reference 2") { }
            column(PostingEndMonth; MonthAndYear) { }
            // column(PostingEndYear; PostingEndYear) { }
            column(Amount; Amount) { }
            trigger OnPreDataItem()
            begin

            end;

            trigger OnAfterGetRecord()
            var

            begin
                MonthAndYear := FORMAT("Posting Date", 0, '<Month,2>-<Year,2>');
                // PostingEndMonth := Date2DMY("Posting Date", 2);
                // PostingEndYear := Date2DMY("Posting Date", 3);
                // ShortYear := CopyStr(Format(PostingEndYear), 3, 2);
                // case PostingEndMonth of
                //     1:
                //         MonthName := 'Jan';
                //     2:
                //         MonthName := 'Feb';
                //     3:
                //         MonthName := 'Mar';
                //     4:
                //         MonthName := 'Apr';
                //     5:
                //         MonthName := 'May';
                //     6:
                //         MonthName := 'Jun';
                //     7:
                //         MonthName := 'Jul';
                //     8:
                //         MonthName := 'Aug';
                //     9:
                //         MonthName := 'Sep';
                //     10:
                //         MonthName := 'Oct';
                //     11:
                //         MonthName := 'Nov';
                //     12:
                //         MonthName := 'Dec';
                // end;
                // MonthAndYear := (MonthName) + '-' + (ShortYear);
            end;
        }
    }
    requestpage
    {
        SaveValues = true;
        AboutTitle = 'Teaching tip title';
        AboutText = 'Teaching tip content';
        layout
        {

            area(Content)
            {

                group("Date Filter")
                {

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
    var
        ShortYear: Text;
        MonthAndYear: Text;
        MonthName: Text;
        PostingDateColumn: Integer;
        PostingEndMonth: Integer;
        PostingEndYear: Integer;
        MorethenAll: Decimal;
        MorethenNinty: Decimal;
        MorethenSixty: Decimal;
        newGl: code[20];
        newDate: Date;
        GlNo: code[20];
        "MorethenThirty": Decimal;
        NoDues: Decimal;
        StartDate: date;
        EndDate: date;
}

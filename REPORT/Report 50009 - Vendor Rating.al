report 50409 "Vendor Rating"
{
    // version QC1.00

    //  Software Technologies
    // -----------------------------------------
    // Project : Quality Control Addon
    // QC1.00.00
    // No. Sign          Dev     Date            Description
    // --------------------------------------------------------------------------
    // 01  QC1.00.00     GB   07-20-09  New Report.
    DefaultLayout = RDLC;
    RDLCLayout = '.vscode/ReportLayout/Vendor Rating.rdlc';
    ApplicationArea = All;
    UsageCategory = ReportsAndAnalysis;

    dataset
    {
        dataitem("Vendor Rating"; "Vendor Rating")
        {
            RequestFilterFields = "Vendor No.", "Item No.", "Date Filter";
            column(COMPANYNAME; COMPANYNAME)
            {
            }
            column(Vendor_Rating__Vendor_Rating___Accepted_UD_; "Vendor Rating"."Accepted UD")
            {
            }
            column(Vendor_Rating__Vendor_Rating__Rework; "Vendor Rating".Rework)
            {
            }
            column(Vendor_Rating__Vendor_Rating__Reject; "Vendor Rating".Reject)
            {
            }
            column(Vendor_Rating__Vendor_Rating__Accepted; "Vendor Rating".Accepted)
            {
            }
            column(Vendor_Rating__Vendor_Rating__Inspected; "Vendor Rating".Inspected)
            {
            }
            column(Rating; Rating)
            {
            }
            column(Vendor_Rating__Item_No__; "Item No.")
            {
            }
            column(Vendor_Rating__Vendor_No__; "Vendor No.")
            {
            }
            column(Vendor_Rating__Vendor_No__Caption; FIELDCAPTION("Vendor No."))
            {
            }
            column(Vendor_Rating__Vendor_Rating__RejectCaption; FIELDCAPTION(Reject))
            {
            }
            column(Vendor_Rating__Vendor_Rating__ReworkCaption; FIELDCAPTION(Rework))
            {
            }
            column(Vendor_Rating__Vendor_Rating___Accepted_UD_Caption; FIELDCAPTION("Accepted UD"))
            {
            }
            column(Vendor_Rating__Vendor_Rating__AcceptedCaption; FIELDCAPTION(Accepted))
            {
            }
            column(InspectedCaption; InspectedCaptionLbl)
            {
            }
            column(Rating_PointsCaption; Rating_PointsCaptionLbl)
            {
            }
            column(Vendor_Rating__Item_No__Caption; FIELDCAPTION("Item No."))
            {
            }

            trigger OnAfterGetRecord();
            begin
                CALCFIELDS(Inspected, Accepted, Reject, Rework, "Accepted UD");
                ReceivedItems := "Vendor Rating".Inspected;

                AcceptedItems := 0;
                "Acc.UDItems" := 0;
                ReworkItems := 0;
                RejectedItems := 0;

                if Inspected <> 0 then begin
                    AcceptedItems := (100 / ReceivedItems) * "Vendor Rating".Accepted;
                    "Acc.UDItems" := (100 / ReceivedItems) * "Vendor Rating"."Accepted UD";
                    RejectedItems := (100 / ReceivedItems) * "Vendor Rating".Reject;
                    ReworkItems := (100 / ReceivedItems) * "Vendor Rating".Rework;
                    Rating := AcceptedItems * RatingForAccepted + "Acc.UDItems" * RatingForAccUD +
                              ReworkItems * RatingForRework + RejectedItems * RatingForRejected;
                end;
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
        ReceivedItems: Decimal;
        AcceptedItems: Decimal;
        RejectedItems: Decimal;
        "Acc.UDItems": Decimal;
        ReworkItems: Decimal;
        Rating: Decimal;
        RatingForAccepted: Decimal;
        RatingForAccUD: Decimal;
        RatingForRework: Decimal;
        RatingForRejected: Decimal;
        InspectedCaptionLbl: Label 'Inspected';
        Rating_PointsCaptionLbl: Label 'Rating Points';
}


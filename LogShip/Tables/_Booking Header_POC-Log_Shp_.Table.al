table 50251 "Booking Header_POC-Log_Shp"
{
    Caption = 'Booking Header';
    DataClassification = CustomerContent;


    fields
    {
        field(1; "Booking No."; Code[20])
        {
            Caption = 'Booking No.';
            trigger OnValidate()
            begin
                if "Booking No." <> xRec."Booking No." then begin
                    SalesSetup.Get();
                    SalesSetup.TestField("Booking_POC-Shp_Log Nos.");
                    NoSeriesMgt.TestManual(SalesSetup."Booking_POC-Shp_Log Nos.");
                    "No. Series" := ''
                end;
            end;
        }
        field(60; "No. Series"; Code[20])
        {
            Caption = 'No. Series';
        }
        // field(2; "Booking Line No."; Integer)
        // {
        //     Caption = 'Booking Line No.';
        //     DataClassification = ToBeClassified;
        // }
        field(2; "Booking Date"; Date)
        {
            Caption = 'Booking Date';
        }
        //New
        field(3; "Total Quantity"; Decimal)
        {
            Caption = 'Total Quantity';
            CalcFormula = Sum("SalesCall-offHdr_POC-Log_Shp".Quantity WHERE("Booking No." = FIELD("Booking No.")));
            FieldClass = flowfield;
            DecimalPlaces = 0 : 5;
        }
        field(4; "Freight Costing (per Eqpmnt)"; Decimal)
        {
            Caption = 'Freight Costing (per Eqpmnt)';
        }
        field(5; "Carrier Booking No."; Code[25])
        {
            Caption = 'Carrier Booking No.';
        }
        field(6; "Agent Booking No."; Code[25])
        {
            Caption = 'Agent Booking No.';
        }
        field(7; "Carrier "; Code[100])
        {
            Caption = 'Carrier ';
        }
        field(8; "Agent "; Code[100])
        {
            Caption = 'Agent ';
        }
        field(9; "Port of Loading"; Code[20]) //Need to check the data type
        {
            Caption = 'Port of Loading';
        }
        // field(9; "Port of Disc/Final Des"; Text[50]) //Need to check the data type
        // {
        //     Caption = 'Port of Discharge/Final Destination';
        //     DataClassification = ToBeClassified;
        // }
        //New
        field(10; "Port of Discharge"; Code[20])
        {
            Caption = 'Port of Discharge';
        }
        field(61; "Port of Discharge 2"; Text[50])
        {
            Caption = 'Port of Discharge 2';
        }
        //New            
        field(11; "Final Destination"; Code[20])
        {
            Caption = 'Final Destination';
        }
        field(12; "Vessel Closing"; DateTime)
        {
            Caption = 'Vessel Closing';
        }
        field(13; "Vessel Closing Rmks (ETD date)"; Date)
        {
            Caption = 'Vessel Closing Remarks (ETD date)';
        }
        //New
        field(14; "Vessel ETA"; DateTime)
        {
            Caption = 'Vessel ETA';

        }
        //New
        field(15; "Vessel Closing (Port System)"; Date)
        {
            Caption = 'Vessel Closing (Port System)';
        }
        //New
        field(16; "Vessel ETA (Port System)"; DateTime)
        {
            Caption = 'Vessel ETA (Port System)';
        }
        field(17; "ETA Port of Loading"; Date)
        {
            Caption = 'ETA Port of Loading';
        }
        field(18; "SI Cut-off"; DateTime)
        {
            Caption = 'SI Cut-off';
        }
        field(19; "BL/AMS/ENS Cut-off"; DateTime)
        {
            Caption = 'BL/AMS/ENS Cut-off';
        }
        field(20; "VGM Cut-off"; DateTime)
        {
            Caption = 'VGM Cut-off';
        }
        field(21; "Transshipment Date"; Date)
        {
            Caption = 'Transshipment Date';
        }
        field(22; "ETA Port of Dis/Final Des"; DateTime)
        {
            Caption = 'ETA Port of Discharge/Final Destination';
        }
        field(23; "Reason of Delay"; Text[50])
        {
            Caption = 'Reason of Delay';
        }
        field(24; "Booking Status"; Option)
        {
            Caption = 'Booking Status';
            // TableRelation = "Booking Status_POC-Log_Shp".Code; //1) Booking Completed, 2) Pending Booking, 3) Unconfirmed Call off
            OptionMembers = "Pending Booking","Booking Completed","Unconfirmed Call off"; //TMY/Samia//031023 //Will need to update status
        }
        field(25; "Call-Off ID"; Code[20])
        {
            Caption = 'Call-Off ID';
        }
        field(26; "Sales Order No."; Code[20])
        {
            Caption = 'Sales Order No.';
        }
        field(27; "Sales Line No."; Integer)
        {
            Caption = 'Sales Line No.';
        }
        field(28; "Blanket Sales Order No."; Code[20])
        {
            Caption = 'Blanket Sales Order No.';
        }
        field(29; "Date Received File"; Date)
        {
            Caption = 'Date Received File';
        }
        field(30; Orderline; Integer)
        {
            Caption = 'Orderline';
        }
        field(31; "Orderline Status"; Option)
        {
            Caption = 'Orderline Status';
            OptionMembers = "Open","Pending Approval","Released"; //TMY/Samia//031023 //Will need to update status
        }
        field(32; "Plan Truck In Date"; Date)
        {
            Caption = 'Plan Truck In Date';
        }
        field(33; "Plan Truck Out Date"; Date)
        {
            Caption = 'Plan Truck Out Date';
        }
        field(34; "Cargo Readiness Status"; option)
        {
            Caption = 'Cargo Readiness Status';
            OptionMembers = " ","Readied","Not Ready";
        }
        field(35; "Cargo Readiness Date"; Date)
        {
            Caption = 'Cargo Readiness Date';
        }
        field(36; "Cargo Location"; Code[20])
        {
            Caption = 'Cargo Location';
        }
        field(37; "Balance Vehicle To Truck In"; Integer)
        {
            Caption = 'Balance Vehicle To Truck In';
        }
        field(38; "Balance Vehicle To Truck Out"; Integer)
        {
            Caption = 'Balance Vehicle To Truck Out';
        }
        field(39; "Haulage Company"; Code[20])
        {
            Caption = 'Haulage Company';
        }
        field(40; "Haulage Booking Status"; Option)
        {
            Caption = 'Haulage Booking Status';
            OptionMembers = "Open","Pending Approval","Released"; //TMY/Samia//031023 //Will need to update status
        }
        field(41; "Feeder Vessel"; Text[100])
        {
            Caption = 'Feeder Vessel';
        }
        field(42; "Mother Vessel"; Text[100])
        {
            Caption = 'Mother Vessel';
        }
        field(43; "Surveyor"; Code[20])
        {
            Caption = 'Surveyor';
        }
        //New
        field(44; "Ocean Freight"; Decimal)
        {
            Caption = 'Ocean Freight';
        }
        field(45; "Insurance"; Decimal)
        {
            Caption = 'Insurance';
            DecimalPlaces = 0 : 5;
        }
        field(46; "PI Date"; Date)
        {
            Caption = 'PI Date';
        }
        field(47; "Shipping Method"; Code[20]) //Need to confirm Data Type
        {
            Caption = 'Shipping Method';
            TableRelation = "Shipment Method".Code;
        }
        field(48; "Incoterm Destination"; Code[20]) //Need to confirm Data Type
        {
            Caption = 'Incoterm Destination';
            TableRelation = "Port_POC-Log_Shp".Code;
        }
        field(49; "Free Text"; Text[100])
        {
            Caption = 'Free Text';
        }
        field(50; "Transporter"; Code[20])
        {
            Caption = 'Transporter';
        }
        field(51; "Equipment Free Day"; Text[20]) //Need to confirm Data Type
        {
            Caption = 'Equipment Free Day';
        }
        field(52; "Total No. of Equipments/Trips"; Integer) //Need to confirm Data Type
        {
            Caption = 'Total No. of Equipments/Trips';
            //TMY-ashik-8-oct-2024 bug 368
            CalcFormula = Sum("SalesCall-offHdr_POC-Log_Shp"."Number of Equipment" WHERE("Booking No." = FIELD("Booking No.")));
            FieldClass = flowfield;
        }
        field(53; "Balance Vehicle to Load"; Integer) //Need to confirm Data Type
        {
            Caption = 'Balance Vehicle to Load';
        }

        field(55; "MPOB Status"; Text[20]) //TMY/Samia//031023 //Will need to update status
        {
            Caption = 'MPOB Status';
            // OptionMembers = "Open","Pending Approval","Released";
        }
        field(56; "K2 No."; Code[20]) //Need to confirm Data Type
        {
            Caption = 'K2 No.';
        }
        field(57; "Forward to WB Status"; Code[20]) //Need to confirm Data Type
        {
            Caption = 'Forward to WB Status';
        }
        field(58; "Remarks for Logistics"; Code[100]) //Need to confirm Data Type
        {
            Caption = 'Remarks for Logistics';
        }
        field(59; "Remarks for Shipping"; Code[100]) //Need to confirm Data Type
        {
            Caption = 'Remarks for Shipping';
        }
        field(62; "Payment Received Date"; Date)
        {
            Caption = 'Payment Received Date';
        }
        field(63; "Vessel Agent"; Code[20])
        {
            Caption = 'Vessel Agent';
        }
        field(64; "Shipping Agent"; Code[20])
        {
            Caption = 'Shipping Agent';
        }
        field(65; "LSD"; Date)
        {
            Caption = 'LSD';
        }
        field(66; "EXP"; Date)
        {
            Caption = 'EXP';
        }
        field(67; "Posted"; Boolean)
        {
            Caption = 'Posted';
        }
        field(68; "Equipment"; Text[20])
        {
            DataClassification = ToBeClassified;
        }
        field(69; "Number of Equipment"; Integer)
        {
            // DataClassification = ToBeClassified;
            Editable = true;
        }
        field(70; "Equipment Type"; option)
        {
            DataClassification = ToBeClassified;
            // OptionMembers = " ","20ft GP","20ft Felxibag","20ft Isotank","20ft Isotank by road","40ft GP","40ft HC","LCL Lorry","LCL Shipment","Air Freight","Unknown","Road Tanker","Chartered Lorry","Bulk Shipment";
            OptionMembers = " ","20ft GP","20ft Flexibag","20ft Isotank","20ft Isotank by road","40ft GP","40ft HC","LCL Lorry","LCL Shipment","Air Freight","Unknown","Road Tanker","Chartered Lorry","Bulk Shipment";

            Caption = 'Vehicle/Equipment Type';

        }
        field(71; "Date Submit MPOB"; Date)
        {
            DataClassification = ToBeClassified;
        }
        field(72; "PIC Submit MPOB"; Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(73; "Date Amend MPOB"; date)
        {
            DataClassification = ToBeClassified;
        }
        field(74; "PIC Amend MPOB"; code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(75; "MPOB no."; Code[20])
        {
            DataClassification = ToBeClassified;
        }
        // field(76; "Perfoma Invoice Status"; Option)
        // {
        //     OptionMembers = "","Pending Approval","Open","Release";
        // }

        field(77; "Port Opening Status"; Date)
        {
            DataClassification = ToBeClassified;
        }
        field(78; "Proforma Invoice Date"; Date)
        {
            DataClassification = ToBeClassified;
        }
        field(79; "Date Receipt Email K2"; date)
        {
            DataClassification = ToBeClassified;
        }
        field(80; "Date receipt Original K2"; date)
        {
            DataClassification = ToBeClassified;
        }
        field(81; "Proforma Invoice Status"; Option) //TMY/Samia//031023 //Will need to update status
        {
            OptionMembers = "","Open","Pending Approval","Released";
        }
        field(82; "k2 Status"; Option)
        {
            OptionMembers = " ","open","P_K2 Email","P_K2 Original","P_AMENDMENT","RELEASE";
        }

        field(83; "Forwarding Agent"; Code[60])
        {
            DataClassification = ToBeClassified;
            TableRelation = Vendor."No.";
        }
        field(84; "Dangerous Goods"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        // field(85; "Code"; code[20])
        // {
        //     DataClassification = ToBeClassified;
        // }
        field(86; "Name"; Text[50])
        {
            DataClassification = ToBeClassified;
        }
        field(89; "Assigned Department"; code[20])
        {
            DataClassification = ToBeClassified;
        }
        // TMY /Adarsh / 17-04-24

        field(90; "Sales PIC"; Code[20])
        {
            Caption = 'Sales PIC';
        }
        field(91; "Call-off Date"; Date)
        {
            Caption = 'Call-off Date';
        }
        field(92; "Customer Name"; Text[100])
        {
            Caption = 'Customer Name';
        }
        field(93; "Customer PO"; Text[35])
        {
            Caption = 'Customer PO';
            DataClassification = ToBeClassified;
        }
        field(94; Description; Text[100])
        {
            Caption = 'Description';
        }
        field(95; "Description 2"; Text[50])
        {
            Caption = 'Description 2';
        }
        field(96; Quantity; Decimal)
        {
            Caption = 'Quantity';
            DecimalPlaces = 0 : 5;
        }
        // field(97; "Shipping Type"; Option)
        // {
        //     Caption = 'Shipping Type';
        //     OptionMembers = " ","Chartered Lorry","LCL Lorry","Road Tanker","Isotank by Road","Isotank","20ft GP","40ft GP","Flexibags","LCL Shipment","Air Shipment";
        // }
        field(98; "Cust Requested Delivery Date"; Date)
        {
            Caption = 'Customer Requested Delivery Date';
        }
        field(99; "Cust Requested Arrival Date"; Date)
        {
            Caption = 'Customer Requested Arrival Date';
        }

        field(100; "Veterinary Certificate"; Boolean)
        {
            DataClassification = ToBeClassified;
            Caption = 'Veterinary Certificate';
        }
        field(101; "Health Certificate"; Boolean)
        {
            DataClassification = ToBeClassified;
            Caption = 'Health Certificate';
        }
        field(102; "Radioactive Certificate"; Boolean)
        {
            DataClassification = ToBeClassified;
            Caption = 'Radioactive Certificate';
        }
        field(103; "Phytosanitary Certificate"; Boolean)
        {
            DataClassification = ToBeClassified;
            Caption = 'Phytosanitary Certificate';
        }
        field(104; "Payment Terms"; Code[20])
        {
            Caption = 'Payment Terms';
        }
        field(105; "Payment Status "; Option)  //1) Pending LC, 2) Pending Payment, 3) Payment received, 4) Not Applicable
        {
            Caption = 'Payment Status ';
            OptionMembers = "Not Applicable","Pending LC","LC Received","Pending Payment","Payment Received",;

        }
        field(106; "BaseCalCode"; code[20])
        {
            DataClassification = ToBeClassified;
        }

        field(107; "Ship To"; Text[100])
        {
            Caption = 'Ship To Address 1';
        }

        field(108; "Ship to Party"; Text[100])
        {
            DataClassification = ToBeClassified;
        }

        field(201; "Ship to Address 2"; text[50])
        {
            DataClassification = ToBeClassified;
        }
        field(202; "Ship to City"; text[30])
        {
            DataClassification = ToBeClassified;
        }

        field(203; "Ship to post"; text[30])
        {
            DataClassification = ToBeClassified;
        }
        field(204; "Ship to country"; text[30])
        {
            DataClassification = ToBeClassified;
        }

        // TMY /Adarsh / 17-04-24
        field(109; "Sailing on Board (ETD)"; Date)
        {
            DataClassification = ToBeClassified;
        }
        field(110; "ETA"; Date)
        {
            DataClassification = ToBeClassified;
        }
        field(111; "Vessel Name"; Text[100])
        {
            DataClassification = ToBeClassified;
        }
        field(112; "Bill of Lading Number"; code[40])
        {
            DataClassification = ToBeClassified;
        }
        field(113; "Ship On Board (SOB) Date"; Date)
        {

        }
        field(114; "Vessle ETA at POD"; Date)
        {
            DataClassification = ToBeClassified;
        }
        field(115; "Doc. Credit Number"; code[40])
        {
            DataClassification = ToBeClassified;
        }
        field(116; "Date of Issue"; Date)
        {
            DataClassification = ToBeClassified;
        }
        field(117; "Date of Presentation"; Date)
        {
            DataClassification = ToBeClassified;
        }
        field(118; "Agent/Liner invoice Number "; code[40])
        {
            DataClassification = ToBeClassified;
        }
        field(119; "Invoice Processed Date"; Date)
        {
            DataClassification = ToBeClassified;
        }
        field(120; "Document Remark"; Code[100])
        {
            DataClassification = ToBeClassified;
        }
        field(121; "Logistic Booking Group"; Text[200]) // Test Field so that ""Logistic Booking (Delivery Information)"" Group can be visible to cleint 
        {
            DataClassification = ToBeClassified;
        }
        field(122; "Ship to (Address 2)"; Text[100])
        {
            DataClassification = ToBeClassified;
        }
        field(123; City; Text[100])
        {
            DataClassification = ToBeClassified;
        }
        field(124; "Post Code"; Text[100])
        {
            DataClassification = ToBeClassified;
        }
        field(125; "Fumigator"; text[100])
        {
            DataClassification = ToBeClassified;
            TableRelation = Vendor."No.";
        }
        field(126; "Depot"; code[50])
        {
            DataClassification = ToBeClassified;
            TableRelation = "Depot Options".Depot;
        }
        // field(127; "Cargo Lo"; Blob)
        // {
        //     DataClassification = ToBeClassified;
        // }
        field(127; "Packing Types"; code[50])
        {
            Caption = 'Packing Types';
            TableRelation = Packings.Code;
        }
        field(128; "Customer No."; Code[20])
        {
            Caption = 'Customer No.';
        }
        field(129; "Sales Trip No."; Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(130; "Person In-charge"; Code[50])
        {
            DataClassification = ToBeClassified;
        }
        field(131; "Vessel History"; Code[200])
        {
            DataClassification = ToBeClassified;
        }
        field(132; "Port of Loading Description"; Text[100])
        {
            DataClassification = ToBeClassified;
        }
        field(133; "Port of Discharge Description"; Text[100])
        {
            DataClassification = ToBeClassified;
        }
        field(134; "Final Destination Description"; Text[100])
        {
            DataClassification = ToBeClassified;
        }
        field(135; "Cargo Location Description"; Text[100])
        {
            DataClassification = ToBeClassified;
        }
        field(136; "Haulage Company Description"; Text[100])
        {
            DataClassification = ToBeClassified;
        }
        field(137; "Vessel Agent Description"; Text[100])
        {
            DataClassification = ToBeClassified;
        }
        field(138; "Shipping Agent Description"; Text[100])
        {
            DataClassification = ToBeClassified;
        }
        field(139; "Transporter Description"; Text[100])
        {
            DataClassification = ToBeClassified;
        }
        field(140; "Surveyor Description"; Text[100])
        {
            DataClassification = ToBeClassified;
        }
        field(141; "LC POL & POD Entry Required"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(142; "LC Port of Loading"; TEXT[100])
        {
            DataClassification = ToBeClassified;
        }
        field(143; "LC Port of Discharge"; Text[100])
        {
            DataClassification = ToBeClassified;
        }
        field(144; "Sample Request"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(145; "Sample Details"; Code[500])
        {
            DataClassification = ToBeClassified;
        }
        // tmy // adarsh / 26-12-24

        field(146; "Gross Weight"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        // tmy // adarsh / 26-12-24


        // tmy / adarsh / 28-1-25

        // Tmy // adarsh // 25-2-25.. no need of frt charges and frt curr code instead take from actual costing 
        // tmy / adarsh / 28-1-25

        //TMY / AYAN / 200225 / adding boolean fields for report
        field(60118; "GMP+"; Boolean)
        {
            Caption = 'GMP +';
            DataClassification = ToBeClassified;
        }

        // telex filed required in SI to Finance Report //TMY / ADARSH / 25-2-25
        field(60119; "Telex Charges Applicable"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        // telex filed required in SI to Finance Report //TMY / ADARSH / 25-2-25

        field(60020; "Other Charges"; Decimal)
        {
            DataClassification = ToBeClassified;
        }

        // auto flow these values from Port of loading while creating Booking
        field(60021; "VGM Charges"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(60022; "Currency Code"; Code[10])
        {
            DataClassification = ToBeClassified;
            TableRelation = Currency.Code;
        }
        field(60023; "Weighbrifdge Charges"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        // auto flow these values from Port of loading while creating Booking
        // new requirement for SI to finance report (TMY / ADARSH / 2-6-25)
        field(60024; "Include Local Charges"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(60025; "Other Charges Editable"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        // new requirement for SI to finance report (TMY / ADARSH / 2-6-25)
        field(60026; "Stuffer"; code[20])
        {
            DataClassification = ToBeClassified;
            TableRelation = Vendor."No.";
            trigger OnValidate()
            var
                Vendor: Record Vendor;
            begin
                Vendor.Reset();
                Vendor.SetRange("No.", Stuffer);
                if Vendor.FindFirst() then begin
                    rec."Stuffer Description" := Vendor.Name;
                end;
            end;
        }
        field(60027; "Stuffer Description"; Code[100])
        {
            DataClassification = ToBeClassified;
        }
        field(60028; "Notify Party for COA/PL"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(60029; "Notify Party"; Text[2048])
        {
            DataClassification = ToBeClassified;
        }

    }
    keys
    {
        key(PK; "Booking No.")
        {
            Clustered = true;
        }
    }
    procedure AssistEdit(OldBookingHeader: Record "Booking Header_POC-Log_Shp"): Boolean
    var
        IsHandled: Boolean;
    begin
        SalesSetup.get();
        SalesSetup.TESTFIELD("Booking_POC-Shp_Log Nos.");
        if NoSeriesMgt.SelectSeries(SalesSetup."Booking_POC-Shp_Log Nos.", OldBookingHeader."No. Series", "No. Series") then begin
            NoSeriesMgt.SetSeries("Booking No.");
            exit(true);
        end;
    end;

    trigger OnInsert()
    var
    begin
        if "Booking No." = '' then begin
            SalesSetup.Get();
            SalesSetup.TestField("Booking_POC-Shp_Log Nos.");
            NoSeriesMgt.InitSeries(SalesSetup."Booking_POC-Shp_Log Nos.", SalesSetup."Booking_POC-Shp_Log Nos.", 0D, "Booking No.", SalesSetup."Booking_POC-Shp_Log Nos.");
            Rec."Booking Date" := WorkDate();
            Rec."Plan Truck In Date" := WorkDate();
            Rec."Transshipment Date" := WorkDate();
            Rec."Plan Truck Out Date" := WorkDate();
            Rec."Cargo Readiness Date" := WorkDate();
            Rec."Vessel Closing Rmks (ETD date)" := WorkDate();
            //TMY/Samia//130224// As per Prem's requirement the data type of the field was changed from Date to DateTime//Bug 118
            // Rec."Vessel Closing Rmks (ETD date)" := CurrentDateTime;
            Rec."Date Received File" := WorkDate();
            Rec."PI Date" := WorkDate();
        end;
    end;

    //TMY/Samia//061023//To update the call off if anything is changed in booking for mapped fields
    trigger OnModify()
    var
        SalesCallOff: Record "SalesCall-offHdr_POC-Log_Shp";
    begin
        SalesCallOff.Reset();
        SalesCallOff.SetRange("Booking No.", Rec."Booking No.");
        // SalesCallOff.SetRange("Sales Order No.", Rec."Sales Order No.");
        // SalesCallOff.SetRange("Sales Line No.", Rec."Sales Line No.");
        // if SalesCallOff.FindFirst() then begin
        if SalesCallOff.FindSet() then
            repeat
                // SalesCallOff."Port of Discharge" := Rec."Port of Discharge";
                // SalesCallOff."Final Destination" := Rec."Final Destination";
                // SalesCallOff."Call-off ID" := Rec."Call-Off ID";
                // SalesCallOff."Sales Order No." := Rec."Sales Order No.";
                // SalesCallOff."Sales Line No." := Rec."Sales Line No.";
                // SalesCallOff."Contract No." := REc."Blanket Sales Order No.";
                SalesCallOff."Cargo Readiness (LTO)" := Rec."Cargo Readiness Date";
                // SalesCallOff."Warehouse Location" := Rec."Cargo Location";
                // SalesCallOff."Shipping Method" := Rec."Shipping Method";
                // SalesCallOff."Incoterm Destination" := Rec."Incoterm Destination";
                // SalesCallOff."Number of Equipment" := REc."Total No. of Equipments/Trips";
                // SalesCallOff."Port of Loading" := Rec."Port of Loading";
                //From New Mapping by Kenny
                // SalesCallOff."Freight Costing" := Rec."Freight Costing (per Eqpmnt)";
                // SalesCallOff."Carrier Ref. Booking No." := Rec."Carrier Booking No.";
                // SalesCallOff.Carrier := Rec."Carrier ";
                // SalesCallOff."Forwarding Agent" := Rec."Agent ";
                // SalesCallOff."Port of Loading" := Rec."Port of Loading";
                SalesCallOff."Carrier Ref. Booking No." := Rec."Carrier Booking No.";
                // SalesCallOff."Contract/Blanket Order No." := Rec."Blanket Sales Order No.";
                SalesCallOff."Cargo Readiness (LTO)" := Rec."Cargo Readiness Date";
                // SalesCallOff."Warehouse Location" := Rec."Cargo Location";
                SalesCallOff."Bal. Vehicle to Truck In" := Rec."Balance Vehicle To Truck In";
                SalesCallOff."Bal. Vehicle to Truck Out" := Rec."Balance Vehicle To Truck Out";
                SalesCallOff."Connecting Vessel" := Rec."Feeder Vessel";
                SalesCallOff."Vessel Name" := Rec."Mother Vessel";
                SalesCallOff.Surveyor := Rec.Surveyor;
                SalesCallOff."Ocean Freight" := Rec."Ocean Freight";
                SalesCallOff."PI Date" := Rec."PI Date";
                SalesCallOff.Transporter := Rec.Transporter;
                SalesCallOff."Bal. Vehicle to Load" := Rec."Balance Vehicle to Load";
                SalesCallOff."K2 No." := Rec."K2 No.";
                SalesCallOff."Remarks for Logistic" := Rec."Remarks for Logistics";
                SalesCallOff."Remarks for Shipping" := Rec."Remarks for Shipping";
                //
                SalesCallOff.Modify();
            // end;
            until SalesCallOff.Next() = 0;
    end;
    //

    trigger OnDelete()
    var
        CallOff: Record "SalesCall-offHdr_POC-Log_Shp";
        TripHeader: Record "Sales Trip Plan Header";
    begin
        TripHeader.Reset();
        TripHeader.SetRange("Booking No", rec."Booking No.");
        if TripHeader.FindFirst() then
            Error('Cannot delete this booking as Sales trip plan %1 already exists for this booking', TripHeader.Code);

        CallOff.SetRange("Booking No.", Rec."Booking No.");
        if CallOff.FindSet() then begin
            if CallOff."Call-off ID" <> '' then Error('Booking cannot be deleted because call off for this booking Already exists');
            repeat
                Clear(CallOff."Booking No.");
                CallOff.Modify();
            until CallOff.Next() = 0;
        end;
    end;

    procedure ReqForCOA()
    var
        SalesTripLine: Record "Sales_Trip_Planner_POC-Log_Shp";
        SalesTripHeader: Record "Sales Trip Plan Header";
        BookingHdr: Record "Booking Header_POC-Log_Shp";
        BookingLine: Record "SalesCall-offHdr_POC-Log_Shp";
        WbTicket: Code[20];
        totalQtyLoaded: Decimal;
        NewTrip: Record "Sales_Trip_Planner_POC-Log_Shp";
        InspCount: Integer;
        newbooking: Record "SalesCall-offHdr_POC-Log_Shp";
    begin
        // TMY / ADARSH / 25-3-25/ stop inspection creation if inspection created is true for all lines 
        InspCount := 0;
        newbooking.Reset();
        newbooking.SetRange("Booking No.", rec."Booking No.");
        if newbooking.FindFirst() then begin
            repeat
                NewTrip.Reset();
                NewTrip.SetRange("Booking No.", newbooking."Booking No.");
                if NewTrip.FindFirst() then begin
                    repeat
                        if (NewTrip."Inspection Created" = false) AND (NewTrip."WB Ticket No." <> '') then
                            InspCount += 1;
                    until NewTrip.Next() = 0;
                    if InspCount = 0 then Error('There is nothing to create Please check the Wb ticket No. or the Inspection Created Boolean');
                end;
            until newbooking.Next() = 0;
        end;
        // TMY / ADARSH / 25-3-25/ stop inspection creation if inspection created is true for all lines 
        BookingLine.Reset();
        BookingLine.SetRange("Booking No.", Rec."Booking No.");
        if BookingLine.FindSet() then begin
            repeat

                // for roadtank and other types
                SalesTripLine.Reset();
                SalesTripLine.SetRange("Booking No.", BookingLine."Booking No.");
                SalesTripLine.SetRange("Call-Off No.", BookingLine."Call-off ID");
                SalesTripLine.SetRange("Sales Order No.", BookingLine."Sales Order No.");
                SalesTripLine.SetFilter("Equipment Type", '%1|%2|%3|%4',
                    SalesTripLine."Equipment Type"::"20ft isotank by road",
                    SalesTripLine."Equipment Type"::"LCL lorry",
                    SalesTripLine."Equipment Type"::"Road tanker",
                    SalesTripLine."Equipment Type"::"chartered lorry");
                SalesTripLine.SetFilter("WB Ticket No.", '<>%1', ''); // WB Ticket must not be blank

                if SalesTripLine.FindSet() then begin
                    repeat
                        if SalesTripLine."Inspection Created" = false then begin
                            Clear(WbTicketRef);
                            InitManualInsp(SalesTripLine, SalesTripLine."Quantity Loaded");
                            SalesTripLine."No. of Inspection" := SalesTripLine."No. of Inspection" + 1;
                            SalesTripLine."Inspection Created" := true;
                            SalesTripLine.Modify();
                        end;
                    until SalesTripLine.Next() = 0;
                end;
                // Else
                //     Error('Inspection cannot be created as wb ticket no = %1', SalesTripLine."WB Ticket No.");


                // for all others  

                SalesTripLine.Reset();
                SalesTripLine.SetRange("Booking No.", BookingLine."Booking No.");
                SalesTripLine.SetRange("Call-Off No.", BookingLine."Call-off ID");
                SalesTripLine.SetRange("Sales Order No.", BookingLine."Sales Order No.");
                SalesTripLine.SetFilter("Equipment Type", '<>%1&<>%2&<>%3&<>%4', SalesTripLine."Equipment Type"::"20ft isotank by road", SalesTripLine."Equipment Type"::"LCL lorry", SalesTripLine."Equipment Type"::"Road tanker", SalesTripLine."Equipment Type"::"chartered lorry");
                SalesTripLine.SetFilter("Completely Shipped", '= %1', false);
                if SalesTripLine.FindFirst() then Error('Completely shipped must be true for all the line.');




                SalesTripLine.Reset();
                SalesTripLine.SetRange("Booking No.", BookingLine."Booking No.");
                SalesTripLine.SetRange("Call-Off No.", BookingLine."Call-off ID");
                SalesTripLine.SetRange("Sales Order No.", BookingLine."Sales Order No.");
                // SalesTripLine.SetFilter("Equipment Type", '<> %1', SalesTripLine."Equipment Type"::"Road Tanker");
                SalesTripLine.SetFilter("Equipment Type", '<>%1&<>%2&<>%3&<>%4', SalesTripLine."Equipment Type"::"20ft isotank by road", SalesTripLine."Equipment Type"::"LCL lorry", SalesTripLine."Equipment Type"::"Road tanker", SalesTripLine."Equipment Type"::"chartered lorry");
                SalesTripLine.SetRange("Completely Shipped", true);
                if SalesTripLine.FindSet() then begin
                    Clear(WbTicketRef);
                    Clear(totalQtyLoaded);
                    repeat
                        WbTicketRef.Add(SalesTripLine."WB Ticket No.");
                        totalQtyLoaded += SalesTripLine."Quantity Loaded";
                    until SalesTripLine.Next() = 0;
                    repeat
                        if SalesTripLine."Inspection Created" = false then begin
                            InitManualInsp(SalesTripLine, totalQtyLoaded);
                            SalesTripLine."No. of Inspection" := SalesTripLine."No. of Inspection" + 1;
                        end;
                    until SalesTripLine.Next() = 0;

                end;
                SalesTripLine.Reset();
                SalesTripLine.SetRange("Booking No.", BookingLine."Booking No.");
                SalesTripLine.SetRange("Call-Off No.", BookingLine."Call-off ID");
                SalesTripLine.SetRange("Sales Order No.", BookingLine."Sales Order No.");
                SalesTripLine.SetFilter("Equipment Type", '<>%1&<>%2&<>%3&<>%4', SalesTripLine."Equipment Type"::"20ft isotank by road", SalesTripLine."Equipment Type"::"LCL lorry", SalesTripLine."Equipment Type"::"Road tanker", SalesTripLine."Equipment Type"::"chartered lorry");
                SalesTripLine.SetFilter("Completely Shipped", '= %1', true);
                if SalesTripLine.FindSet() then begin
                    repeat
                        SalesTripLine."Inspection Created" := true;
                        SalesTripLine.Modify();
                    until SalesTripLine.Next() = 0;
                end;

            until BookingLine.Next() = 0;
        end;
        Message('Inspection Data Sheet created.');
    end;

    local procedure InitManualInsp(var STP: Record "Sales_Trip_Planner_POC-Log_Shp"; tQtyLoaded: Decimal)
    var
        NoSeriesMgt: Codeunit NoSeriesManagement;
        QualitySetup: Record "Quality Control Setup";
        NoSeries: Record "No. Series";
        InspectionHdr: Record "Inspection Datasheet Header";
        CallOff: Record "SalesCall-offHdr_POC-Log_Shp";
        SalesTripPlanner: Record "Sales_Trip_Planner_POC-Log_Shp";
        Customer: Record Customer;
        InspectionDataSheet: Page "Inspection Data Sheet";
        InspData: Codeunit "Inspection Data Sheets";
        DescGood: Record "Description of Goods";
        QtyLoaded: Boolean;
        OutStream: OutStream;
        i: Integer;
        WbTicket: Code[20];
    begin
        QtyLoaded := false;
        SalesTripPlanner.Reset();
        SalesTripPlanner.SetRange(SalesTripPlanner."Call-Off No.", STP."Call-Off No.");
        SalesTripPlanner.SetRange(SalesTripPlanner."Entry No.", STP."Entry No.");
        SalesTripPlanner.SetRange(SalesTripPlanner."Line No.", STP."Line No.");
        if SalesTripPlanner.FindFirst() then begin
            CallOff.Reset();
            CallOff.SetRange(CallOff."Call-off ID", SalesTripPlanner."Call-Off No.");
            if CallOff.FindFirst() then begin
                InspectionHdr.Init();
                QualitySetup.Get();
                NoSeriesMgt.TestManual(QualitySetup."Inspection Datasheet Nos.");
                if NoSeries.Get(QualitySetup."Inspection Datasheet Nos.") then begin
                    InspectionHdr."No." := NoSeriesMgt.GetNextNo(QualitySetup."Inspection Datasheet Nos.", WORKDATE, true);
                end;

                InspectionHdr.Validate("Item No.", CallOff."Item No. ");
                InspectionHdr."Spec ID" := CallOff."Specification ID";
                InspectionHdr."Item Description" := SalesTripPlanner.Description;
                InspectionHdr."Description 2" := SalesTripPlanner."Description 2 ";
                InspectionHdr."Customer No." := CallOff."Customer No.";
                InspectionHdr."Sales Order No." := CallOff."Sales Order No.";
                InspectionHdr."Sales Line No" := CallOff."Sales Line No.";
                InspectionHdr.Location := CallOff."Warehouse Location";
                InspectionHdr."Document Type" := InspectionHdr."Document Type"::Shipment;
                InspectionHdr."Source Type" := InspectionHdr."Source Type"::"Out Bound";
                InspectionHdr."Marking No." := CallOff."Marking No.";
                InspectionHdr."Sales Call-Off ID " := CallOff."Call-off ID";
                InspectionHdr."Blanket Sales Order No" := SalesTripPlanner."Contract No.";
                InspectionHdr."Quantity Loaded" := tQtyLoaded;
                InspectionHdr."Sales Trip Line no" := STP."Line No.";
                InspectionHdr."Sales Trip No." := STP."Document No.";   // Tmy ADARSH / 24-06-25
                InspectionHdr.ETD := rec."Vessel Closing Rmks (ETD date)";
                InspectionHdr."Vessel Name" := rec."Feeder Vessel";
                if Customer.Get(InspectionHdr."Customer No.") then begin
                    InspectionHdr."Customer Name" := Customer.Name;
                    InspectionHdr."Customer Name 2" := Customer."Name 2";
                    InspectionHdr."Customer Address" := Customer.Address;
                    InspectionHdr."Customer Address2" := Customer."Address 2";
                    InspectionHdr."Contact Person" := Customer.Contact;
                end;
                InspectionHdr.Quantity := STP."Original Quantity";
                InspectionHdr."Customer PO No." := CallOff."Customer PO";
                InspectionHdr."Purch Call-Off Id" := STP."Call-Off No.";

                if (STP."Equipment Type" = STP."Equipment Type"::"20ft GP") or
                 (STP."Equipment Type" = STP."Equipment Type"::"20ft Flexibag") or
                  (STP."Equipment Type" = STP."Equipment Type"::"40ft GP") or
                  (STP."Equipment Type" = STP."Equipment Type"::"40ft HC") then
                    InspectionHdr."Container No" := STP."Vehicle/Equipment No.";

                if (STP."Equipment Type" = STP."Equipment Type"::"20ft Isotank") or
                 (STP."Equipment Type" = STP."Equipment Type"::"20ft Isotank by road") then
                    InspectionHdr."Isotank No." := STP."Vehicle/Equipment No.";

                if (STP."Equipment Type" = STP."Equipment Type"::"LCL Lorry") or
                 (STP."Equipment Type" = STP."Equipment Type"::"LCL Shipment") or
                  (STP."Equipment Type" = STP."Equipment Type"::"Air Freight") or
                  (STP."Equipment Type" = STP."Equipment Type"::"Road Tanker") or
                  (STP."Equipment Type" = STP."Equipment Type"::"Chartered Lorry") or
                  (STP."Equipment Type" = STP."Equipment Type"::"Bulk Shipment") then
                    InspectionHdr."Vehicle No" := STP."Vehicle/Equipment No.";

                if (STP."Equipment Type" = STP."Equipment Type"::"20ft isotank by road") or (STP."Equipment Type" = STP."Equipment Type"::"LCL lorry") or (STP."Equipment Type" = STP."Equipment Type"::"Road tanker") or (STP."Equipment Type" = STP."Equipment Type"::"chartered lorry") then begin
                    InspectionHdr."WB Ticket No" := STP."WB Ticket No.";
                end;
                Clear(InspectionHdr."WB Ticket Referance");
                InspectionHdr."WB Ticket Referance".CreateOutStream(OutStream, TEXTENCODING::UTF8);
                foreach WbTicket in WbTicketRef do begin
                    OutStream.WriteText(WbTicket + ', ');
                end;
                InspectionHdr.Quantity := STP."Quantity to Load";
                InspectionHdr."Quantity (Base)" := STP."Original Quantity";
                InspectionHdr."Purch Trip Planner Entry No" := STP."Entry No.";
                InspectionHdr.Insert();
                InspData.InsertInspectionDataHeaderFromCallOff(InspectionHdr."No.", STP."Spec ID");

            end;
        end;

    end;
    var
        SalesSetup: Record "Sales & Receivables Setup";
        NoSeriesMgt: Codeunit NoSeriesManagement;
        WbTicketRef: List of [Code[20]];

}

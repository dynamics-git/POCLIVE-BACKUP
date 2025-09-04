table 50250 "SalesCall-offHdr_POC-Log_Shp"
{
    Caption = 'Sales Call-off Header';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Call-off ID"; Code[20])
        {
            Caption = 'Call-off ID';
        }
        field(2; "Call-off Date"; Date)
        {
            Caption = 'Call-off Date';
        }
        field(3; "Sales PIC"; Code[20])
        {
            Caption = 'Sales PIC';
        }
        field(4; "Lot No."; Code[20])
        {
            Caption = 'Lot No.';
        }
        field(5; "Contract No."; Code[20])
        {
            Caption = 'Contract No.';
        }
        field(6; "Customer Name"; Text[100])
        {
            Caption = 'Customer Name';
        }
        field(7; "Combined Qty. per Shpt"; Decimal)
        {
            Caption = 'Combined Quantity per Shipment';
        }
        field(8; "Customer PO"; Text[35])
        {
            Caption = 'Customer PO';
        }
        field(9; "Item No. "; Code[20])
        {
            Caption = 'Item No. ';
        }
        field(10; Description; Text[100])
        {
            Caption = 'Description';
        }
        field(11; "Description 2"; Text[50])
        {
            Caption = 'Description 2';
        }
        field(12; Quantity; Decimal)
        {
            Caption = 'Quantity';
            DecimalPlaces = 0 : 5;
            trigger OnValidate()
            begin

            end;
        }
        field(13; "Shipping Method"; Code[20])
        {
            Caption = 'Shipping Method';
        }
        // field(14; "Equipment Type"; Option)
        // {
        //     // Caption = 'Equipment Type';
        //     Caption = 'Equipment Type';
        //     OptionMembers = " ","Isotank","Flexitank","Container","Chartered Lorry","Lorry","Tanker","Flexibags";
        //     Editable = false;
        //     // TableRelation = "Equipment Type_POC-Log_Shp";

        // }
        field(14; "Equipment Type"; option)
        {
            DataClassification = ToBeClassified;
            OptionMembers = " ","20ft GP","20ft Flexibag","20ft Isotank","20ft Isotank by road","40ft GP","40ft HC","LCL Lorry","LCL Shipment","Air Freight","Unknown","Road Tanker","Chartered Lorry","Bulk Shipment";
            Caption = 'Vehicle/Equipment Type';
            trigger OnValidate()
            var
                booking: Record "Booking Header_POC-Log_Shp";
            begin
                booking.Reset();
                booking.SetRange(booking."Call-Off ID", rec."Call-off ID");
                if booking.FindFirst() then 
                Error('Cannot edit the Equipment type becuase booking for this call off is already created');
            end;

        }
        field(15; "Number of Equipment"; Integer)
        {
            Caption = 'Number of Equipment';
            Editable = false;
        }
        field(16; "Freight Costing"; Decimal)
        {
            Caption = 'Freight Costing';
        }
        field(17; "Destination"; Text[35])
        {
            Caption = 'Destination ';
        }
        field(18; "Cust Requested Delivery Date"; Date)
        {
            Caption = 'Customer Requested Delivery Date';
        }
        field(19; "Cust Requested Arrival Date"; Date)
        {
            Caption = 'Customer Requested Arrival Date';
        }
        field(20; "Payment Terms"; Code[20])
        {
            Caption = 'Payment Terms';
        }
        // TMY / ADARSH / 17-04-24
        // field(21; "Payment Status "; Code[20])
        // {
        //     Caption = 'Payment Status '; // Previous Code
        // }

        field(21; "Payment Status "; Option)
        {
            Caption = 'Payment Status ';
            OptionMembers = " ","Pending LC","Pending Payment","Payment Received","Not Applicable"; // new code 

        }
        // TMY / ADARSH / 17-04-24

        field(22; "Cargo Readiness (LTO)"; Date)
        {
            Caption = 'Cargo Readiness (LTO)';
        }
        field(23; Remarks; Text[50])
        {
            Caption = 'Remarks';
        }
        field(24; "Sales Order No."; Code[20])
        {
            Caption = 'Sales Order No.';
        }
        field(25; "Sales Line No."; Integer)
        {
            Caption = 'Sales Line No.';
        }
        field(26; "Booking No."; Code[20])
        {
            Caption = 'Booking No.';
        }
        field(27; "Booking Line No."; Integer)
        {
            Caption = 'Booking Line No.';
        }
        field(28; "Responsible Department"; Code[20])
        {
            Caption = 'Responsible Department';
        }
        field(29; "Marking No."; Code[20])
        {
            Caption = 'Marking No.';
        }
        field(30; "Other Comments No."; Code[20])
        {
            Caption = 'Other Comments No.';
        }
        field(92; "Packing Types"; code[50])
        {
            Caption = 'Packing Types';
        }
        field(31; "Packing Description"; Text[50])
        {
            Caption = 'Packing Description';
        }
        field(32; "Specification ID"; Code[20])
        {
            Caption = 'Specification ID';
        }
        field(33; "Ship To"; Text[100])
        {
            Caption = 'Ship to Address 1';
        }
        field(34; "Bill To"; Text[100])
        {
            Caption = 'Bill To';
        }
        field(35; "Customer PO Date"; Date)
        {
            Caption = 'Customer PO Date';
        }
        field(36; "Incoterm Destination"; code[20])
        {
            Caption = 'Incoterm Destination';
            TableRelation = "Port_POC-Log_Shp".Code;
        }
        field(37; "HS Code"; Code[20])
        {
            Caption = 'HS Code';
        }
        field(38; "Type"; Option)
        {
            //TMY/Samia//260923
            Caption = 'Type (Export/Local)';
            // TMY /ADARSH / 30-5-25, need a new option Sundry
            OptionMembers = " ","Export","Local","Sundry";
            Editable = false;
        }
        field(39; "Final Destination"; Text[50])
        {
            Caption = 'FInal Destination';
            TableRelation = "Port_POC-Log_Shp".Code;
            //TMY /AYAN / 131124 / BUG380 - added procedure call on validate of final destination. 
            trigger OnValidate()
            begin
                GetFinalDestinationDetails();
            end;
        }
        field(40; "Port of Loading"; Text[50])
        {
            Caption = 'Port of Loading';
            TableRelation = "Port_POC-Log_Shp".Code;
        }
        field(41; "Port of Discharge"; Text[50])
        {
            Caption = 'Port of Discharge';
            TableRelation = "Port_POC-Log_Shp".Code;
        }
        field(99; "Port of Discharge 2"; Text[50])
        {
            Caption = 'Port of Discharge 2';
            TableRelation = "Port_POC-Log_Shp".Code;
        }
        field(42; Acknowledge; Boolean)
        {
            Caption = 'Acknowledge';
        }
        field(43; Department; Code[20])
        {
            Caption = 'Department';
            Editable = false;
        }
        field(44; Updated; Boolean)
        {
            Caption = 'Updated';
            Editable = false;
        }
        field(45; "Last Updated"; DateTime)
        {
            Caption = 'Last Updated';
            Editable = false;
        }
        field(46; "Firm Planned Order No."; Code[20])
        {
            Caption = 'Firm Planned Order No.';
            Editable = false;
        }
        field(47; "Address 2"; Text[50])
        {
            Caption = 'Address 2';
        }
        field(48; "City"; Text[30])
        {
            Caption = 'City';
        }
        // field(49; "State"; Text[30])
        // {
        //     Caption = 'State';
        // }
        field(50; "Postcode"; Code[20])
        {
            Caption = 'Postcode';
        }
        field(51; "Warehouse Location"; Code[10])
        {
            Caption = 'Warehouse Location';
        }
        // field(52; "Insurance (Budget)"; Text[20])
        field(52; "Insurance (Budget)"; Decimal) //TMY/Samia//260923
        {

            Caption = 'Insurance (Budget)';
        }
        // field(53; "Freight (Budget)"; Text[20])
        field(53; "Freight (Budget)"; Decimal) //TMY/Samia//260923
        {
            Caption = 'Freight (Budget)';
        }
        field(54; "Customer No."; Code[20])
        {
            Caption = 'Customer No.';
        }
        field(55; "Prod. Order Quantity"; Decimal)
        {
            FieldClass = FlowField;
            CalcFormula = sum("Production Order".Quantity where("Calloff ID" = field("Call-off ID")));
            Caption = 'Prod. Order Quantity';
            Editable = false;
        }

        //TMY/Samia//270923
        field(56; "Shipping Type"; Option)
        {
            Caption = 'Shipping Type';
            OptionMembers = " ","Chartered Lorry","LCL Lorry","Road Tanker","Isotank by Road","Isotank","20ft GP","40ft GP","Flexibags","LCL Shipment","Air Shipment";
        }
        field(57; "Remarks for Logistic"; Text[100])
        {
            Caption = 'Remarks for Logistic';
        }
        field(58; "Remarks for Shipping"; Text[100])
        {
            Caption = 'Remarks for Shipping';
        }
        field(59; "Contract/Blanket Order No."; Code[20])
        {
            Caption = 'Contract/Blanket Sales Order No.';
            Editable = false;
        }
        field(60; "Cont/Blanket Order Line No."; Integer)
        {
            Caption = 'Contract/Blanket Order Line No.';
        }
        field(61; "Assigned User ID"; Code[50])
        {
            Caption = 'Assigned User ID';
        }
        field(62; "No. of Trips"; Integer)
        {
            Caption = 'No. of Trips';
        }
        field(63; "Bal. Vehicle to Truck In"; Integer)
        {
            Caption = 'Bal. Vehicle to Truck In';
        }
        field(64; "Bal. Vehicle to Load"; Integer)
        {
            Caption = 'Bal. Vehicle to Load';
        }
        field(65; "Carrier Ref. Booking No."; Code[25])
        {
            Caption = 'Carrier Ref. Booking No.';
        }
        field(66; "Freight Frwd Booking Ref. No."; Code[20])
        {
            Caption = 'Freight Forwarder Booking Ref. No.';
        }
        field(67; "Ocean Freight"; Decimal)
        {
            Caption = 'Ocean Freight';
        }
        field(68; "Vessel Name"; Text[100])
        {
            Caption = 'Vessel Name';
        }
        field(69; "Connecting Vessel"; Text[100])
        {
            Caption = 'Feeder Vessel';
        }
        field(70; "Vessel Closing (Shipping)"; Code[20])
        {
            Caption = 'Vessel Closing (Shipping)';
        }
        field(71; "Vessel ETA (Shipping)"; Code[20])
        {
            Caption = 'Vessel ETA (Shipping)';
        }
        field(72; "Vessel Closing (Port System)"; Date)
        {
            Caption = 'Vessel Closing (Port System)';
        }
        field(73; "Vessel ETA (Port System)"; Code[20])
        {
            Caption = 'Vessel ETA (Port System)';
        }
        field(74; "Carrier"; Code[100])
        {
            Caption = 'Carrier';
        }
        field(75; "Freight Forwarder"; Code[20])
        {
            Caption = 'Freight Forwarder';
        }
        field(76; "Forwarding Agent"; Code[60])
        {
            Caption = 'Forwarding Agent';
        }
        field(77; "Transporter"; Code[20])
        {
            Caption = 'Transporter';
        }
        field(78; "Surveyor"; Code[20])
        {
            Caption = 'Surveyor';
        }
        field(79; "Equipment Free Day"; Text[20])
        {
            Caption = 'Equipment Free Day';
        }
        field(80; "Proforma Invoice Status"; Code[20])
        {
            Caption = 'Proforma Invoice Status';
        }
        field(81; "PI Date"; Date)
        {
            Caption = 'PI Date';
        }
        //Need to change type
        field(82; "MPOB Status"; Text[20])
        {
            Caption = 'MPOB Status';
        }
        field(83; "K2 No."; Code[20])
        {
            Caption = 'K2 No.';
        }
        field(84; "Status Forward to WB"; code[20])
        {
            Caption = 'Status Forward to WB';
        }
        field(85; "Bal. Vehicle to Truck Out"; Integer)
        {
            Caption = 'Bal. Vehicle to Truck Out';
        }
        field(86; "Prod. Order No."; Code[20])
        {
            DataClassification = ToBeClassified;
            Caption = 'Prod. Order No.';
        }
        field(87; "Production Status"; Enum "Production Status")
        {
            DataClassification = ToBeClassified;
            Caption = 'Production Status';
        }
        field(88; "Shipping Code"; Code[20])
        {
            FieldClass = FlowField;
            CalcFormula = lookup("Sales Header"."Shipment Method Code" where("No." = field("Sales Order No.")));
        }
        field(89; "Shipping Agent Code"; Code[20])
        {
            FieldClass = FlowField;
            CalcFormula = lookup("Sales Header"."Shipping Agent Code" where("No." = field("Sales Order No.")));
        }
        field(90; "Agent Service"; Code[20])
        {
            FieldClass = FlowField;
            CalcFormula = lookup("Sales Header"."Shipping Agent Service Code" where("No." = field("Sales Order No.")));
        }
        field(91; "Package Tracking No"; Code[20])
        {
            FieldClass = FlowField;
            CalcFormula = lookup("Sales Header"."Package Tracking No." where("No." = field("Sales Order No.")));
        }

        //
        field(98; "Cargo Readiness Status"; Option)
        {
            Caption = 'Cargo Readiness Status';
            OptionMembers = " ","Readied","Not Ready";
        }

        field(50024; "Vessel Closing Rmks (ETD date)"; Date)
        {
            Caption = 'Vessel Closing Remarks (ETD date)';
        }
        field(50025; "Shipment Period"; Text[50])
        {
            DataClassification = ToBeClassified;
            Caption = 'Shipment Period';
        }
        field(50026; "Bill of Loading (BL)"; Boolean)
        {
            DataClassification = ToBeClassified;
            Caption = 'Bill of Loading (BL)';
        }
        field(50027; "Invoice POC"; Boolean)
        {
            DataClassification = ToBeClassified;
            Caption = 'Invoice';
        }
        field(50028; "Packing List"; Boolean)
        {
            DataClassification = ToBeClassified;
            Caption = 'Packing List';
        }
        field(50029; "Certificate of Analysis (COA)"; Boolean)
        {
            DataClassification = ToBeClassified;
            Caption = 'Certificate of Analysis (COA)';
        }
        field(50030; "MaterialSafetyDataSheet (MSDS)"; Boolean)
        {
            DataClassification = ToBeClassified;
            Caption = 'Material Safety Data Sheet (MSDS)';
        }
        field(50031; "Surveyor Report"; Boolean)
        {
            DataClassification = ToBeClassified;
            Caption = 'Surveyor Report';
        }
        field(50032; "Fumigation/Heat Treatment Cert"; Boolean)
        {
            DataClassification = ToBeClassified;
            Caption = 'Fumigation/Heat Treatment Certificate';
        }
        field(50033; "Certificate of Origin"; Boolean)
        {
            DataClassification = ToBeClassified;
            Caption = 'Certificate of Origin';
        }
        field(50034; "Chamber of Commerce"; Boolean)
        {
            DataClassification = ToBeClassified;
            Caption = 'Chamber of Commerce';
        }
        field(50035; "AANZFTA"; Boolean)
        {
            DataClassification = ToBeClassified;
            Caption = 'AANZFTA';
        }
        field(50036; "ACFTA (Form E)"; Boolean)
        {
            DataClassification = ToBeClassified;
            Caption = 'ACFTA (Form E)';
        }
        field(50037; "AHKFTA"; Boolean)
        {
            DataClassification = ToBeClassified;
            Caption = 'AHKFTA';
        }
        field(50038; "AIFTA + Carotar"; Boolean)
        {
            DataClassification = ToBeClassified;
            Caption = 'AIFTA + Carotar';
        }
        field(50039; "AJCEP"; Boolean)
        {
            DataClassification = ToBeClassified;
            Caption = 'AJCEP';
        }
        field(50040; "AKFTA"; Boolean)
        {
            DataClassification = ToBeClassified;
            Caption = 'AKFTA';
        }
        field(50041; "ATIGA (Form D)"; Boolean)
        {
            DataClassification = ToBeClassified;
            Caption = 'ATIGA (Form D)';
        }
        field(50042; "CPTPP"; Boolean)
        {
            DataClassification = ToBeClassified;
            Caption = 'CPTPP';
        }
        field(50043; "MICECA + Carotar"; Boolean)
        {
            DataClassification = ToBeClassified;
            Caption = 'MICECA + Carotar';
        }
        field(50044; "MJEPA"; Boolean)
        {
            DataClassification = ToBeClassified;
            Caption = 'MJEPA';
        }
        field(50045; "MPCEPA"; Boolean)
        {
            DataClassification = ToBeClassified;
            Caption = 'MPCEPA';
        }
        field(50046; "MTFTA"; Boolean)
        {
            DataClassification = ToBeClassified;
            Caption = 'MTFTA';
        }
        field(50047; "RCEP"; Boolean)
        {
            DataClassification = ToBeClassified;
            Caption = 'RCEP';
        }
        field(50048; "MCFTA"; Boolean)
        {
            DataClassification = ToBeClassified;
            Caption = 'MCFTA';
        }
        field(50049; "Veterinary Certificate"; Boolean)
        {
            DataClassification = ToBeClassified;
            Caption = 'Veterinary Certificate';
        }
        field(50050; "Health Certificate"; Boolean)
        {
            DataClassification = ToBeClassified;
            Caption = 'Health Certificate';
        }
        field(50051; "Radioactive Certificate"; Boolean)
        {
            DataClassification = ToBeClassified;
            Caption = 'Radioactive Certificate';
        }
        field(50052; "Phytosanitary Certificate"; Boolean)
        {
            DataClassification = ToBeClassified;
            Caption = 'Phytosanitary Certificate';
        }
        field(50053; "Certificate of Insurance"; Boolean)
        {
            DataClassification = ToBeClassified;
            Caption = 'Certificate of Insurance';
        }
        field(50054; "Cargo X-Nafeza Invoice Excel"; Boolean)
        {
            DataClassification = ToBeClassified;
            Caption = 'Cargo X-Nafeza Invoice Excel';
        }
        field(50055; "PackingDeclaration of Non-Wood"; Boolean)
        {
            DataClassification = ToBeClassified;
            Caption = 'Packing Declaration of Non-Wood';
        }
        field(50056; "Plastic Declaration"; Boolean)
        {
            DataClassification = ToBeClassified;
            Caption = 'Plastic Declaration';
        }
        field(50057; "Product Specification"; Boolean)
        {
            DataClassification = ToBeClassified;
            Caption = 'Product Specification';
        }
        field(50058; "Halal Certificate"; Boolean)
        {
            DataClassification = ToBeClassified;
            Caption = 'Halal Certificate';
        }
        field(50059; "Shipping Certificate"; Boolean)
        {
            DataClassification = ToBeClassified;
            Caption = 'Shipping Certificate';
        }
        field(50060; "Beneficiary Certificate"; Boolean)
        {
            DataClassification = ToBeClassified;
            Caption = 'Beneficiary Certificate';
        }
        field(50061; "Kosher Certificate - Product"; Boolean)
        {
            DataClassification = ToBeClassified;
            Caption = 'Kosher Certificate - Product';
        }
        field(50062; "Kosher Certificate - Tank"; Boolean)
        {
            DataClassification = ToBeClassified;
            Caption = 'Kosher Certificate - Tank';
        }

        field(50069; "Posted"; Boolean)
        {
            Caption = 'Posted';
        }
        field(50070; Equipment; text[20])
        {
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(50071; "Assigned Department"; Text[20])
        {
            DataClassification = ToBeClassified;
            Editable = false;
        }

        field(50072; "K2 Status"; Option)
        {
            OptionMembers = " ","open","P_K2 Email","P_K2 Original","P_AMENDMENT","RELEASE";
            DataClassification = ToBeClassified;
        }
        field(50073; "Date receipt Email K2"; Date)
        {
            DataClassification = ToBeClassified;
        }
        field(50074; "Date receipt Original K2"; Date)
        {
            DataClassification = ToBeClassified;
        }
        field(50075; "Order Type"; Option)
        {
            Caption = 'Order Type';
            OptionMembers = " ","25- PO Receiving","31- Sales Contract Delivery","50- Warehouse Receive","51- Warehouse Issuing","92- Location Transfer";
        }
        field(50077; "Name"; Text[20])
        {
            Caption = 'Name';
        }
        field(50078; "Combine Refer No."; Text[50])
        {
            DataClassification = ToBeClassified;
        }
        field(50079; "PACKED ITEM"; Code[20])
        {
            DataClassification = ToBeClassified;

        }

        // TMY / ADARSH / 12-4-24
        field(50080; "Shipment Method Code"; Code[20])
        {
            DataClassification = ToBeClassified;
            Editable = true;
        }
        field(50081; "Sell-to Customer No."; Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(50082; "Bill-to Address"; Text[100])
        {
            DataClassification = ToBeClassified;
        }
        field(50083; "Bill-to Address 2"; Text[50])
        {
            DataClassification = ToBeClassified;
        }
        field(50084; "Bill-to Post Code"; code[20])
        {
            DataClassification = ToBeClassified;

        }
        field(50085; "Sell-to Country/Region Code"; code[10])
        {
            DataClassification = ToBeClassified;

        }
        field(50086; "Unit of Measure Code"; code[20])
        {
            DataClassification = ToBeClassified;
        }

        field(50087; "Tare Weight"; Decimal)
        {
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(50088; "PPD Est Gross Weight"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(50089; "Cargo Readiness Date"; Date)
        {
            DataClassification = ToBeClassified;
        }
        field(50090; "Delivery Number"; code[20])
        {
            DataClassification = ToBeClassified;
        }
        // TMY / ADARSH / 12-4-24

        // TMY / ADARSH / 30-04-24
        field(50091; "RSPO Certification No."; code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(50092; "RSPO Expiry Date"; Date)
        {
            DataClassification = ToBeClassified;
            Caption = 'RSPO Expiry Date';
        }



        // TMY / ADARSH / 30-04-24
        field(50093; "Sales Trip No."; code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(50094; "Sales Order Qty"; Decimal)
        {
            DataClassification = ToBeClassified;
        }

        field(50095; "Ship to Party"; Text[100])
        {
            DataClassification = ToBeClassified;
        }
        field(50096; "Company Bank Account Code "; Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(50097; "LC Details"; Text[2048])
        {
            DataClassification = ToBeClassified;
        }
        field(50098; "RSPO MB"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(50099; "RSPO SG"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(50100; "Rspo"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(500101; "Country Name"; Text[50])
        {
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(500102; "Base unit of Measure"; code[10])
        {
            DataClassification = ToBeClassified;
        }
        field(500103; "Quantity (Base)"; Decimal)
        {
            DataClassification = ToBeClassified;
            DecimalPlaces = 0 : 5;
        }
        field(500104; "Incoterm Year"; text[50])
        {
            DataClassification = ToBeClassified;
        }
        field(500105; "Feeder Vessel new"; Text[100])
        {
            DataClassification = ToBeClassified;
        }

        //TMY /AYAN / 131124 / BUG380 - added two fields 
        field(60100; "Final Destination Description"; text[50])
        {
            DataClassification = ToBeClassified;
        }
        field(60101; "Final Destination Country"; text[50])
        {
            DataClassification = ToBeClassified;
        }

        //TMY / AYAN / 200225 / adding boolean fields for report
        field(60118; "GMP+"; Boolean)
        {
            Caption = 'GMP +';
            DataClassification = ToBeClassified;
        }

        field(60119; "Kosher Quality"; Option)
        {
            Caption = 'Kosher Quality';
            DataClassification = CustomerContent;
            OptionMembers = " ","Y","N";
        }

        // TMY / ADARSH / 23-6-25
        field(50019; Palatalized; Boolean)
        {
            DataClassification = ToBeClassified;
            Caption = 'Palletized';
        }
        // TMY / ADARSH / 23-6-25

        field(50020; "Part of "; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(50118; "Sample boolean"; Boolean)
        {
            DataClassification = ToBeClassified;
        }



    }
    keys
    {
        key(PK; "Call-off ID")
        {
            Clustered = true;
        }
        key(Key2; "Booking No.")
        {
        }
        key(Key3; "Customer Name")
        {
        }
        Key(Key4; "Shipping Method")
        // , "Incoterm Destination", "Port of Loading", "Port of Discharge", "FInal Destination", "Equipment Type")
        {
        }
        key(PK2; "Prod. Order No.", "Production Status")
        {

        }
    }

    //TMY/Samia//061023//To update the booking if anything is changed in call off
    trigger OnModify()
    var
        Booking: Record "Booking Header_POC-Log_Shp";
        SalesCallOff: Record "SalesCall-offHdr_POC-Log_Shp";
    begin
        Booking.Reset();
        Booking.SetRange("Booking No.", Rec."Booking No.");
        // Booking.SetRange("Sales Order No.", Rec."Sales Order No.");
        // Booking.SetRange("Sales Line No.", Rec."Sales Line No.");
        if Booking.FindFirst() then begin
            Booking."Port of Discharge" := Rec."Port of Discharge";
            Booking."Final Destination" := Rec."Final Destination";
            Booking."Call-Off ID" := Rec."Call-off ID";
            Booking."Sales Order No." := Rec."Sales Order No.";
            Booking."Sales Line No." := Rec."Sales Line No.";
            Booking."Blanket Sales Order No." := Rec."Contract No.";
            Booking."Cargo Readiness Date" := Rec."Cargo Readiness (LTO)";
            Booking."Cargo Location" := Rec."Warehouse Location";
            Booking."Shipping Method" := Rec."Shipping Method";
            Booking."Incoterm Destination" := Rec."Incoterm Destination";
            Booking."Total No. of Equipments/Trips" := Rec."Number of Equipment";
            Booking."Port of Loading" := Rec."Port of Loading";
            //From New Mapping by Kenny
            Booking."Freight Costing (per Eqpmnt)" := Rec."Freight Costing";
            Booking."Carrier Booking No." := Rec."Carrier Ref. Booking No.";
            Booking."Carrier " := Rec.Carrier;
            Booking."Agent " := Rec."Forwarding Agent";
            Booking."Port of Loading" := Rec."Port of Loading";
            Booking."Carrier Booking No." := Rec."Carrier Ref. Booking No.";
            Booking."Blanket Sales Order No." := Rec."Contract/Blanket Order No.";
            Booking."Cargo Readiness Date" := Rec."Cargo Readiness (LTO)";
            Booking."Cargo Location" := Rec."Warehouse Location";
            Booking."Balance Vehicle To Truck In" := Rec."Bal. Vehicle to Truck In";
            Booking."Balance Vehicle To Truck Out" := Rec."Bal. Vehicle to Truck Out";
            Booking."Feeder Vessel" := Rec."Connecting Vessel";
            Booking."Mother Vessel" := Rec."Vessel Name";
            Booking.Surveyor := Rec.Surveyor;
            Booking."Ocean Freight" := Rec."Ocean Freight";
            Booking."PI Date" := Rec."PI Date";
            Booking.Transporter := Rec.Transporter;
            Booking."Balance Vehicle to Load" := Rec."Bal. Vehicle to Load";
            Booking."K2 No." := Rec."K2 No.";
            Booking."Remarks for Logistics" := Rec."Remarks for Logistic";
            Booking."Remarks for Shipping" := Rec."Remarks for Shipping";

            //
            Booking.Modify();
        end;
    end;
    //

    trigger OnDelete()
    var
        SalesLine: Record "Sales Line";
    begin
        if rec."Booking No." <> '' then Error('Booking No. must be blank in order to delete the call off');
        SalesLine.SetRange("Call-Off No", Rec."Call-off ID");
        if SalesLine.FindFirst() then begin
            Clear(SalesLine."Call-Off No");
            SalesLine."Call-Off Created" := false;
            SalesLine.Modify();
        end;
    end;


    //TMY /AYAN / 131124 / BUG380 - added procedure to get final destination information 
    procedure GetFinalDestinationDetails()
    var
        PortRecord: Record "Port_POC-Log_Shp";
        country: Record "Country/Region";
    begin

        If "Final Destination" <> '' then begin
            PortRecord.Reset();
            PortRecord.SetRange(Code, Rec."Final Destination");
            if PortRecord.FindFirst() then begin
                rec."Final Destination Description" := PortRecord.Description;
                Rec.Modify();
                if PortRecord.Country <> '' then begin
                    country.Reset();
                    country.SetRange(Code, PortRecord.Country);
                    if country.FindFirst() then begin
                        Rec."Final Destination Country" := country.Name;
                        Rec.Modify();
                    end;
                end;
            end;
        end;

    end;
}

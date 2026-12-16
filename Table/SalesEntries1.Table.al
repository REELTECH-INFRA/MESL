table 80007 "Sales Entries1"
{

    fields
    {
        field(1; SN; Integer)
        {
        }
        field(2; "Transaction Date"; Date)
        {
        }
        field(3; Branch; Code[20])
        {
        }
        field(4; Region; Code[20])
        {
        }
        field(5; "Customer name"; Text[50])
        {
        }
        field(6; "Customer No"; Code[20])
        {
            TableRelation = Customer;
        }
        field(7; "Transaction No"; Code[20])
        {
        }
        field(8; "Transaction ID"; Code[20])
        {
        }
        field(9; "Description 2"; Text[100])
        {
        }
        field(10; "Item Code"; Code[20])
        {
        }
        field(11; Quantity; Decimal)
        {
        }
        field(12; "Unit Price"; Decimal)
        {
        }
        field(13; Type; Option)
        {
            OptionCaption = ' ,G/L Account,Item,Resource,Fixed Asset,Charge (Item)';
            OptionMembers = " ","G/L Account",Item,Resource,"Fixed Asset","Charge (Item)";
        }
        field(14; VATPRod; Code[10])
        {
        }
        field(15; Description; Text[100])
        {
            DataClassification = ToBeClassified;
        }
        field(16; Amount; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(17; "Amount FCY"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(18; Currency; Code[10])
        {
            DataClassification = ToBeClassified;
        }
        field(19; Rate; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(20; "Due Date"; Date)
        {
            DataClassification = ToBeClassified;
        }
        field(21; "Shipment Date"; Date)
        {
            DataClassification = ToBeClassified;
        }
        field(22; "PO No"; Code[10])
        {
            DataClassification = ToBeClassified;
        }
    }

    keys
    {
        key(Key1; SN)
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }
}


table 80008 "Sales Entries Header1"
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
        }
        field(7; "Transaction No."; Code[20])
        {
        }
        field(8; "Transaction ID"; Code[20])
        {
        }
        field(9; Memo; Text[150])
        {
        }
        field(10; "PO No."; Code[50])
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
        field(14; "Shipment Date"; Date)
        {
            DataClassification = ToBeClassified;
        }
        field(15; Currency; Code[10])
        {
            DataClassification = ToBeClassified;
        }
        field(16; "Due Date"; Date)
        {
            DataClassification = ToBeClassified;
        }
        field(17; Rate; Decimal)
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


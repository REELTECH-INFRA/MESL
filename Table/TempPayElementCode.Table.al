table 50036 "Temp Pay Element Code"
{

    fields
    {
        field(1; "Pay Element Code"; Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(2; Description; Code[100])
        {
            DataClassification = ToBeClassified;
        }
        field(3; "G/L Code"; Code[20])
        {
            DataClassification = ToBeClassified;
        }
    }

    keys
    {
        key(Key1; "Pay Element Code")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }
}


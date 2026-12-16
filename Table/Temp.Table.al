table 80009 Temp
{

    fields
    {
        field(1; SN; Integer)
        {
            DataClassification = ToBeClassified;
        }
        field(2; Date; Date)
        {
            DataClassification = ToBeClassified;
        }
        field(3; "External Doc No"; Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(4; "Docn No"; Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(5; Amount; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(6; Desc; Text[100])
        {
            DataClassification = ToBeClassified;
        }
        field(7; "Wrong Desc"; Text[100])
        {
            CalcFormula = Lookup ("G/L Entry".Description WHERE ("Document No."=FIELD("Docn No")));
            FieldClass = FlowField;
        }
        field(8;"Existing Amount";Decimal)
        {
            CalcFormula = Lookup("G/L Entry".Amount WHERE ("Document No."=FIELD("Docn No")));
            FieldClass = FlowField;
        }
    }

    keys
    {
        key(Key1;SN)
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }
}


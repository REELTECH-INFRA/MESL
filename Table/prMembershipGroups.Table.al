table 50015 "prMembership Groups"
{
    // DrillDownPageID = 39005516; -- page 39005516 
    // LookupPageID = 39005516; -- page 39005516 
    fields
    {
        field(1; "Group No"; Code[10])
        {
        }
        field(2; Description; Text[100])
        {
        }
        field(3; Comments; Text[200])
        {
        }
    }

    keys
    {
        key(Key1; "Group No")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }
}


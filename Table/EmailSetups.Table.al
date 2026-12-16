table 50031 "Email Setups"
{

    fields
    {
        field(1; "Sender Name"; Text[30])
        {
        }
        field(2; "Sender Address"; Text[100])
        {
        }
        field(3; "Payslip Message"; Text[100])
        {
        }
        field(4; "Path to Save Report"; Text[50])
        {
        }
        field(5; "Email Type"; Option)
        {
            OptionCaption = ' ,Payslip';
            OptionMembers = " ",Payslip;
        }
    }

    keys
    {
        key(Key1; "Email Type")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }
}


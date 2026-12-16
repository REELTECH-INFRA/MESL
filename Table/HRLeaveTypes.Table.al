table 50035 "HR Leave Types."
{
    Caption = 'HR Leave Types';
    // LookupPageID = 60044;
    fields
    {
        field(1; "Code"; Code[40])
        {
            NotBlank = true;
        }
        field(2; Description; Text[200])
        {
        }
        field(3; Days; Decimal)
        {
        }
        field(4; "Accrue Days"; Boolean)
        {
        }
        field(5; "Unlimited Days"; Boolean)
        {
        }
        field(6; Gender; Option)
        {
            OptionCaption = 'Both,Male,Female';
            OptionMembers = Both,Male,Female;
        }
        field(7; Balance; Option)
        {
            OptionCaption = 'Ignore,Carry Forward,Convert to Cash';
            OptionMembers = Ignore,"Carry Forward","Convert to Cash";
        }
        field(8; "Inclusive of Holidays"; Boolean)
        {
        }
        field(9; "Inclusive of Saturday"; Boolean)
        {
        }
        field(10; "Inclusive of Sunday"; Boolean)
        {
        }
        field(11; "Off/Holidays Days Leave"; Boolean)
        {
        }
        field(12; "Max Carry Forward Days"; Decimal)
        {
        }
        field(13; "Inclusive of Non Working Days"; Boolean)
        {
        }
        field(14; "Date Filter"; Date)
        {
            FieldClass = FlowFilter;
        }
        field(15; "Carry Forward Allowed"; Boolean)
        {
        }
        field(16; "Fixed Days"; Boolean)
        {
        }
        field(17; Other; Boolean)
        {
        }
        field(18; Type; Option)
        {
            Caption = 'Leave Payment Type';
            OptionMembers = " ","Paid Leave Annual","Paid Leave Others","Unpaid Leave";
        }
        field(19; "Leave Type"; Option)
        {
            OptionCaption = ' ,Annual,Compassionate,Maternity,Paternity,Sick,Study,Others,Leave of Absence';
            OptionMembers = " ",Annual,Compassionate,Maternity,Paternity,Sick,Study,Others,Absence;
        }
        field(20; "Deduct from Days Worked"; Boolean)
        {
        }
    }

    keys
    {
        key(Key1; "Code")
        {
            Clustered = true;
        }
        key(Key2; Type)
        {
        }
    }

    fieldgroups
    {
    }

    trigger OnDelete()
    begin
        CheckIFApplicationExists;
    end;


    procedure CheckIFApplicationExists()
    var
        Text001: Label 'You cannot delete the record because an employee has applied for this leave type.';
    begin
        // HRLeaveApplication.SETRANGE(HRLeaveApplication."Leave Type", Code);
        // if HRLeaveApplication.FINDFIRST then
        //     Error(Text001);
    end;
}


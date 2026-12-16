table 50011 "prEmployer Deductions"
{
    // DrillDownPageID = 39005532; -- page 39005532 
    // LookupPageID = 39005532; -- page 39005532 
    fields
    {
        field(1; "Employee Code"; Code[20])
        {
        }
        field(2; "Transaction Code"; Code[50])
        {
        }
        field(3; Amount; Decimal)
        {
        }
        field(4; "Period Month"; Integer)
        {
        }
        field(5; "Period Year"; Integer)
        {
        }
        field(6; "Payroll Period"; Date)
        {
            TableRelation = "prPayroll Periods"."Date Opened";
        }
        field(7; "Payroll Code"; Code[20])
        {
            TableRelation = "prPayroll Type";
        }
        field(8; "Payroll Classification"; Code[20])
        {
            CalcFormula = Lookup("HR-Employee"."Payroll Filter Group" WHERE("No." = FIELD("Employee Code")));
            FieldClass = FlowField;
        }
        field(10; Type; Option)
        {
            CalcFormula = Lookup("prTransaction Codes".Type WHERE("Transaction Code" = FIELD("Transaction Code")));
            Editable = false;
            FieldClass = FlowField;
            OptionMembers = " ",Allowance,Bonus,Other,"Social Security",Tax;
        }
    }

    keys
    {
        key(Key1; "Employee Code", "Transaction Code", "Period Month", "Period Year", "Payroll Period")
        {
            Clustered = true;
            SumIndexFields = Amount;
        }
    }

    fieldgroups
    {
    }
}


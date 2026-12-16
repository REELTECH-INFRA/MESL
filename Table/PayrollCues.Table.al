table 50029 "Payroll Cues"
{

    fields
    {
        field(1; No; Code[10])
        {
            DataClassification = ToBeClassified;
        }
        field(2; "No. Of Active Employees"; Integer)
        {
            CalcFormula = Count ("HR-Employee" WHERE (Status = CONST (Active)));
            FieldClass = FlowField;
        }
        field(3; "No. Of Inactive Employees"; Integer)
        {
            CalcFormula = Count ("HR-Employee" WHERE (Status = CONST (Inactive)));
            FieldClass = FlowField;
        }
        field(4; "Current Pay Period"; Date)
        {
            CalcFormula = Lookup ("prPayroll Periods"."Date Opened" WHERE (Closed = CONST (false)));
            FieldClass = FlowField;
        }
        field(5; "Current Month"; Code[20])
        {
            CalcFormula = Lookup ("prPayroll Periods"."Period Name" WHERE (Closed = CONST (false)));
            FieldClass = FlowField;
        }
        field(6; "Current Year"; Integer)
        {
            CalcFormula = Lookup ("prPayroll Periods"."Period Year" WHERE (Closed = CONST (false)));
            FieldClass = FlowField;
        }
        field(7; "No. Of Emp. In Abuja"; Integer)
        {
            CalcFormula = Count ("HR-Employee" WHERE ("Location/Division Code" = CONST ('ABUJA')));
            FieldClass = FlowField;
        }
        field(8; "No. Of Emp. In Kainji"; Integer)
        {
            CalcFormula = Count ("HR-Employee" WHERE ("Location/Division Code" = CONST ('KAINJI')));
            FieldClass = FlowField;
        }
        field(9; "No. Of Emp. In Jebba"; Integer)
        {
            CalcFormula = Count ("HR-Employee" WHERE ("Location/Division Code" = CONST ('JEBBA')));
            FieldClass = FlowField;
        }
    }

    keys
    {
        key(Key1; No)
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }
}


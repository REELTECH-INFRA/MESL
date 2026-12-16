table 50028 "Update Emp Transaction Lines"
{
    // DrillDownPageID = 60189; -- page 60189 
    // LookupPageID = 60189; -- page 60189 
    fields
    {
        field(1; "Line No."; Integer)
        {
            AutoIncrement = true;
        }
        field(2; "Document No."; Code[20])
        {
        }
        field(3; "Employee No."; Code[20])
        {
            Editable = true;
            TableRelation = "HR Employees"."No." WHERE(Status = CONST(Active));

            trigger OnValidate()
            begin
                HREmployees.Reset;
                if HREmployees.Get("Employee No.") then begin
                    Name := HREmployees."Full Name";
                    "Job Title" := HREmployees."Job ID";
                    "Job Description" := HREmployees."Job Title";
                end else begin
                    Name := '';
                    "Job Title" := '';
                    "Job Description" := '';
                end;
            end;
        }
        field(4; Name; Text[50])
        {
            Editable = false;
        }
        field(5; Objectives; Text[250])
        {
        }
        field(6; "Job Title"; Code[10])
        {
            Editable = false;
        }
        field(7; "Job Description"; Text[50])
        {
        }
        field(8; Notified; Boolean)
        {
        }
        field(9; Suggested; Boolean)
        {
            Editable = false;
        }
        field(10; Attended; Boolean)
        {
        }
    }

    keys
    {
        key(Key1; "Line No.", "Document No.")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }

    var
        HREmployees: Record "HR Employees";
}


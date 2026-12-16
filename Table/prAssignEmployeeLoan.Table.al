table 50025 prAssignEmployeeLoan
{

    fields
    {
        field(1; "Employee Code"; Code[50])
        {
            DataClassification = ToBeClassified;
            TableRelation = "HR Employees"."No.";

            trigger OnValidate()
            begin
                if HREmp.Get("Employee Code") then
                    "Employee Name" := HREmp."First Name" + ' ' + HREmp."Middle Name" + ' ' + HREmp."Last Name"
                else
                    "Employee Name" := '';
            end;
        }
        field(2; "Transaction Code"; Code[30])
        {
            DataClassification = ToBeClassified;
            TableRelation = "prTransaction Codes"."Transaction Code";

            trigger OnValidate()
            begin
                /*objPeriod.RESET;
                objPeriod.SETRANGE(objPeriod.Closed,FALSE);
                IF objPeriod.FIND('-') THEN
                BEGIN
                CurrentYr:=objPeriod."Period Year";
                CurrentMonth:=objPeriod."Period Month";
                END;
                */

                if TransCode.Get("Transaction Code") then begin
                    if TransCode."Leave Allowance" = true then begin
                        EmployeeTrans.Reset;
                        EmployeeTrans.SetRange(EmployeeTrans."Employee Code", "Employee Code");
                        EmployeeTrans.SetRange(EmployeeTrans."Transaction Code", "Transaction Code");
                        if EmployeeTrans.Find('-') then begin
                            repeat
                                if EmployeeTrans."Period Year" = CurrentYr then begin
                                    MonthName := Format(EmployeeTrans."Payroll Period", 0, '<Month Text>');
                                    //ERROR(MonthName);
                                    Error('Employee has already been paid leave allowance in the period of %1.- %2', EmployeeTrans."Payroll Period",
                                           EmployeeTrans."Employee Code");
                                end;
                            until EmployeeTrans.Next = 0;
                        end;
                    end;
                end;

            end;
        }
        field(3; "Transaction Name"; Text[100])
        {
            DataClassification = ToBeClassified;
        }
        field(4; Amount; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(5; Balance; Decimal)
        {
            DataClassification = ToBeClassified;

            trigger OnValidate()
            begin
                "#of Repayments" := 0;
                //IF (Balance > 0) AND ("#of Repayments" > 0) THEN
                //Amount:=Balance/"#of Repayments"
            end;
        }
        field(6; "Original Amount"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(7; "Period Month"; Integer)
        {
            DataClassification = ToBeClassified;
        }
        field(8; "Period Year"; Integer)
        {
            DataClassification = ToBeClassified;
        }
        field(9; "Payroll Period"; Date)
        {
            DataClassification = ToBeClassified;
            TableRelation = "prPayroll Periods"."Date Opened";

            trigger OnValidate()
            begin
                "Period Month" := Date2DMY("Payroll Period", 2);
                "Period Year" := Date2DMY("Payroll Period", 3);
            end;
        }
        field(10; "#of Repayments"; Integer)
        {
            DataClassification = ToBeClassified;

            trigger OnValidate()
            begin
                if (Balance > 0) and ("#of Repayments" > 0) then
                    Amount := Balance / "#of Repayments";
                "End Date" := "Start Date" + "#of Repayments";
            end;
        }
        field(11; Membership; Code[10])
        {
            DataClassification = ToBeClassified;
            TableRelation = "prInstitutional Membership"."Institution No";
        }
        field(12; "Reference No"; Text[100])
        {
            DataClassification = ToBeClassified;
        }
        field(13; integera; Integer)
        {
            DataClassification = ToBeClassified;
        }
        field(14; "Employer Amount"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(15; "Employer Balance"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(16; "Stop for Next Period"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(17; "Amortized Loan Total Repay Amt"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(18; "Start Date"; Date)
        {
            DataClassification = ToBeClassified;

            trigger OnValidate()
            begin
                /*"End Date":="Start Date"+"#of Repayments";
                "Start Date Month":=DATE2DMY("Start Date",2);
                IF "Start Date Month"= CurrentMonth THEN
                VALIDATE("Payroll Period",objPeriod."Date Opened");
                */

            end;
        }
        field(19; "End Date"; Date)
        {
            DataClassification = ToBeClassified;
        }
        field(20; "Loan Number"; Code[10])
        {
            DataClassification = ToBeClassified;
        }
        field(21; "Payroll Code"; Code[20])
        {
            DataClassification = ToBeClassified;
            TableRelation = "prPayroll Type";
        }
        field(22; "No of Units"; Decimal)
        {
            DataClassification = ToBeClassified;

            trigger OnValidate()
            begin
                if TransCode.Get("Transaction Code") then begin
                    if (TransCode."Transaction Category" = TransCode."Transaction Category"::Overtime) or
                       (TransCode."Transaction Category" = TransCode."Transaction Category"::Entertainment) then begin
                        Amount := 0;
                        TransCode.TestField(TransCode."Overtime Type");
                        if SalCard.Get("Employee Code") then begin
                            if SalaryNotches.Get(SalCard."Salary Grade", SalCard."Salary Notch") then begin
                                if TransCode."Overtime Type" = TransCode."Overtime Type"::"Double OT" then
                                    Amount := SalaryNotches."Hourly Rate" * 2 * "No of Units"
                                else
                                    if TransCode."Overtime Type" = TransCode."Overtime Type"::"Triple OT" then
                                        Amount := SalaryNotches."Hourly Rate" * 3 * "No of Units"
                                    else
                                        Amount := SalaryNotches."Hourly Rate" * 1.5 * "No of Units";

                            end;
                        end;
                    end;
                end;
            end;
        }
        field(23; Suspended; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(24; "Entry No"; Integer)
        {
            AutoIncrement = true;
            DataClassification = ToBeClassified;
        }
        field(38; "IsCoop/LnRep"; Boolean)
        {
            CalcFormula = Lookup("prTransaction Codes"."IsCoop/LnRep" WHERE("Transaction Code" = FIELD("Transaction Code")));
            Description = 'to be able to report the different coop contributions -Dennis';
            FieldClass = FlowField;
        }
        field(101; Status; Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = 'Pending,Pending Approval,Released,Processed,Cancelled';
            OptionMembers = Pending,"Pending Approval",Approved,Posted,Cancelled;
        }
        field(102; "Employee Name"; Text[100])
        {
            DataClassification = ToBeClassified;
        }
        field(103; "Start Date Month"; Integer)
        {
            DataClassification = ToBeClassified;
        }
        field(323; "Payroll Type"; Option)
        {
            CalcFormula = Lookup("HR-Employee"."Payroll Type" WHERE("No." = FIELD("Employee Code")));
            FieldClass = FlowField;
            OptionCaption = 'General,Directors';
            OptionMembers = General,Directors;
        }
        field(324; "Document No."; Code[30])
        {
            DataClassification = ToBeClassified;
        }
        field(325; "Interest Monthly Deduction"; Decimal)
        {
        }
        field(326; "Interest Amount"; Decimal)
        {
        }
        field(327; "Effective Interest Rate"; Decimal)
        {
        }
        field(328; "Nominal Interest Rate"; Decimal)
        {
        }
        field(329; "Responsibility Center"; Text[30])
        {

            // TableRelation = Table60108;
        }
    }

    keys
    {
        key(Key1; "Employee Code")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }

    var
        HREmp: Record "HR Employees";
        TransCode: Record "prTransaction Codes";
        EmployeeTrans: Record "prEmployee Transactions";
        CurrentYr: Integer;
        SalCard: Record "prSalary Card";
        SalaryNotches: Record "Salary Notch";
        MonthName: Text;
        CurrentMonth: Integer;
        ObjPeriod: Integer;
}


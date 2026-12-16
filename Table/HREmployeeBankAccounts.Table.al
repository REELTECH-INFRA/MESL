table 60143 "HR Employee Bank Accounts"
{
    // DrillDownPageID = 50087;
    // LookupPageID = 50087;
    fields
    {
        field(1; "Line No."; Integer)
        {
            AutoIncrement = true;
            Editable = false;
        }
        field(2; "Employee Code"; Code[20])
        {
            Caption = 'Employee No.';
            Editable = false;
            TableRelation = "HR Employees";
        }
        field(3; "Bank  Code"; Code[20])
        {

            trigger OnValidate()
            begin
                /*"Bank Name":='';
                "Branch Code":='';
                "Branch Name":='';
                
                prBankStructure.RESET;
                prBankStructure.SETRANGE(prBankStructure."Bank Code","Bank  Code");
                IF prBankStructure.FIND('-') THEN
                BEGIN
                    "Bank Name":=prBankStructure."Bank Name";
                END;
                
                //CompanyInfo.GET;
                
                */

            end;
        }
        field(4; "Bank Name"; Text[100])
        {
            Editable = false;
        }
        field(5; "Branch Code"; Code[10])
        {

            trigger OnValidate()
            begin
                /*
                prBankStructure.RESET;
                prBankStructure.SETRANGE(prBankStructure."Bank Name","Branch Code");
                IF prBankStructure.FIND('-') THEN
                BEGIN
                //    "Branch Name":=prBankStructure."Branch Name"
                END;
                */

            end;
        }
        field(6; "Branch Name"; Text[100])
        {
            Editable = false;
        }
        field(7; "A/C  Number"; Code[18])
        {
            Caption = 'Account No.';
        }
        field(8; "Percentage to Transfer"; Decimal)
        {

            trigger OnValidate()
            var
                currAmount: Decimal;
                Total: Decimal;
            begin
                /*
                HREmployeeBankAcc.reset;
                HREmployeeBankAcc.setrange(HREmployeeBankAcc."Employee Code","Employee Code");
                if HREmployeeBankAcc.find('-') then
                begin
                    Total:=0;
                    currAmount:=HREmployeeBankAcc."Percentage to Transfer";
                    repeat
                        Total += HREmployeeBankAcc."Percentage to Transfer";
                    until HREmployeeBankAcc.next = 0;
                    if total + curramount > 100 then error('Percentage of amount to tranfer exceed 100%');
                end;
                
                IF Rec."Percentage to Transfer" <> xRec."Percentage to Transfer" THEN
                 CheckPercentage;
                 *//*
                 CALCFIELDS("Total Percentage");
                IF "Total Percentage" > 100 THEN
                   ERROR('Total percentage to transfer must be equal to 100');
                */

            end;
        }
        field(9; "Employee Name"; Text[60])
        {
        }
        field(10; "Total Percentage"; Decimal)
        {
            CalcFormula = Sum("HR Employee Bank Accounts"."Percentage to Transfer" WHERE("Employee Code" = FIELD("Employee Code")));
            FieldClass = FlowField;
        }
        field(11; "Currency Code"; Code[10])
        {
            TableRelation = Currency;
        }
    }

    keys
    {
        key(Key1; "Line No.", "Employee Code")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }

    trigger OnInsert()
    begin
        IF emp.GET("Employee Code") THEN
            "Employee Name" := emp."Full Name";

        CompanyInfo.GET;
        "Bank  Code" := CompanyInfo.IBAN;
        "Bank Name" := CompanyInfo."Bank Name";


        CheckPercentage;
    end;

    var
        HREmployeeBankAcc: Record "HR Employee Bank Accounts";
        emp: Record "HR Employees";
        CompanyInfo: Record "Company Information";
        HREmployeeBankAccounts: Record "HR Employee Bank Accounts";


    procedure CheckPercentage()
    var
        TotalWeight: Decimal;
    begin
        HREmployeeBankAccounts.RESET;
        HREmployeeBankAccounts.SETRANGE(HREmployeeBankAccounts."Employee Code", "Employee Code");
        IF HREmployeeBankAccounts.FINDFIRST THEN BEGIN
            REPEAT
                TotalWeight += HREmployeeBankAccounts."Percentage to Transfer";
            UNTIL HREmployeeBankAccounts.NEXT = 0;

        END;
        IF TotalWeight > 100 THEN
            ERROR('Total percentage to transfer must be equal to 100');
    end;
}


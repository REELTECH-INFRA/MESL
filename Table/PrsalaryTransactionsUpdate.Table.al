table 50027 "Prsalary Transactions Update"
{
    // DrillDownPageID = 39005534; -- page 39005534 
    // LookupPageID = 39005534; -- page 39005534 
    fields
    {
        field(3; "Transaction Code"; Code[20])
        {

            // TableRelation = "Table39005507.Field1";

            trigger OnValidate()
            begin
                if Trans.Get("Transaction Code") then begin
                    "Transaction Name" := Trans."Transaction Name";
                    "Transaction Type" := Trans."Transaction Type";
                    Formula := Trans.Formula;
                end else begin
                    "Transaction Name" := '';
                    "Transaction Type" := 0;
                    Formula := '';
                end;
            end;
        }
        field(4; "Transaction Name"; Text[100])
        {
        }
        field(5; "Transaction Type"; Option)
        {
            OptionMembers = Income,Deduction;
        }
        field(6; Amount; Decimal)
        {

            trigger OnValidate()
            begin
                "Annual Amount" := Amount * 12;
            end;
        }
        field(7; "% of Basic Pay"; Decimal)
        {
        }
        field(8; Formula; Code[100])
        {
        }
        field(9; "Entry No"; Integer)
        {
            AutoIncrement = true;
        }
        field(10; "Annual Amount"; Decimal)
        {

            trigger OnValidate()
            begin
                if "Annual Amount" > 0 then
                    Amount := "Annual Amount" / 12;
            end;
        }
        field(11; Frequency; Option)
        {
            Description = 'Fixed,Varied,Quarterly,Annual';
            OptionMembers = "Fixed",Varied,Quarterly,Annual;
        }
        field(12; "Document No."; Code[25])
        {
        }
        field(13; "Date Updated"; Date)
        {
            Editable = false;
        }
        field(14; "Updated By"; Code[50])
        {
            Editable = false;
        }
        field(15; Updated; Boolean)
        {
            Editable = false;
        }
        field(16; "No Series"; Code[20])
        {
        }
        field(17; "Payroll Period"; Date)
        {

            // TableRelation = Table39005506;
        }
        field(18; "Update All"; Boolean)
        {
        }
    }

    keys
    {
        key(Key1; "Document No.")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }

    trigger OnInsert()
    begin
        // HRSetup.GET;
        // HRSetup.TESTFIELD(HRSetup."Transaction Update Nos.");
        // NoSeriesMgt.InitSeries(HRSetup."Transaction Update Nos.", xRec."No Series", 0D, "Document No.", "No Series");

        prPayrollPeriods.Reset;
        prPayrollPeriods.SetRange(prPayrollPeriods.Closed, false);
        if prPayrollPeriods.FindFirst then
            "Payroll Period" := prPayrollPeriods."Date Opened";
    end;

    var
        Trans: Record "prTransaction Codes";
        NoSeriesMgt: Codeunit "No. Series";
        prPayrollPeriods: Record "prPayroll Periods";
}


table 50030 eLoan
{

    fields
    {
        field(1; "Loan ID"; Code[30])
        {
        }
        field(2; "Staff No."; Code[20])
        {
            NotBlank = true;

            trigger OnValidate()
            begin
                /*
                StaffRec.GET("Staff No.");
                "Staff Name" := StaffRec.Name;
                "Acct. Type" := StaffRec."Acct. Type";
                "Acct. No." := StaffRec."Acct. No.";
                */

            end;
        }
        field(3; "Staff Name"; Text[40])
        {
            NotBlank = true;
        }
        field(4; "Loan Type"; Option)
        {
            OptionMembers = Advance,IOU,Loan,Car,Housing,Incidental,Personal,Rent;
        }
        field(5; Description; Text[30])
        {
            NotBlank = true;
        }
        field(6; "Acct. Type"; Option)
        {
            OptionMembers = Finance,Customer,Vendor,"Bank Account";
        }
        field(7; "Acct. No."; Code[20])
        {
            TableRelation = IF ("Acct. Type" = CONST(Finance)) "G/L Account"
            ELSE
            IF ("Acct. Type" = CONST(Customer)) Customer
            ELSE
            IF ("Acct. Type" = CONST(Vendor)) Vendor
            ELSE
            IF ("Acct. Type" = CONST("Bank Account")) "Bank Account";
        }
        field(8; "Counter Acct. Type"; Option)
        {
            OptionMembers = "G/L Account",Customer,Vendor,"Bank Account","Fixed Asset";
        }
        field(9; "Counter Acct. No."; Code[20])
        {
            TableRelation = IF ("Counter Acct. Type" = CONST("G/L Account")) "G/L Account"
            ELSE
            IF ("Counter Acct. Type" = CONST(Customer)) Customer
            ELSE
            IF ("Counter Acct. Type" = CONST(Vendor)) Vendor
            ELSE
            IF ("Counter Acct. Type" = CONST("Bank Account")) "Bank Account"
            ELSE
            IF ("Counter Acct. Type" = CONST("Fixed Asset")) "Fixed Asset";
        }
        field(10; "Loan Amount"; Decimal)
        {
            MinValue = 0;
        }
        field(11; "Start Period"; Code[10])
        {
        }
        field(12; "Number of Payments"; Integer)
        {
            MinValue = 0;

            trigger OnValidate()
            begin

                if "Number of Payments" <> 0 then
                    "Monthly Repayment" := Round("Loan Amount" / "Number of Payments", 0.01)
                else
                    Error('Number of payments cannot be zero!');
            end;
        }
        field(13; "Monthly Repayment"; Decimal)
        {

            trigger OnValidate()
            begin
                "Number of Payments" := Round("Loan Amount" / "Monthly Repayment", 1, '>');
            end;
        }
        field(14; "Open(Y/N)"; Boolean)
        {
        }
        field(15; "Suspended(Y/N)"; Boolean)
        {

            trigger OnValidate()
            begin

                if "Suspended(Y/N)" = true then
                    "Open(Y/N)" := false;
            end;
        }
        field(16; "Loan ED"; Code[10])
        {
        }
        field(17; "Remaining Amount"; Decimal)
        {
            Editable = false;
        }
        field(18; "Posting Date for Loan"; Date)
        {
        }
        field(19; "Voucher No. for Loan"; Code[20])
        {
        }
        field(20; "Date Filter"; Date)
        {
            FieldClass = FlowFilter;
        }
        field(28; "Repaid Amount"; Decimal)
        {
            Editable = false;
        }
        field(29; "Period Filter"; Code[10])
        {
            Editable = false;
            FieldClass = FlowFilter;
        }
        field(30; "Status Filter"; Option)
        {
            FieldClass = FlowFilter;
            OptionMembers = " ",Journal,Posted;
        }
        field(31; Posted; Boolean)
        {
        }
        field(32; "User ID"; Code[30])
        {
            Editable = false;
            TableRelation = User;
        }
        field(50014; "Created By"; Code[30])
        {
            TableRelation = User;
        }
        field(50015; "Last Modified By"; Code[30])
        {
            TableRelation = User;
        }
        field(50016; "Start Payroll period"; Date)
        {
            TableRelation = "prPayroll Periods"."Date Opened";
        }
    }

    keys
    {
        key(Key1; "Loan ID")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }

    trigger OnDelete()
    begin


        CalcFields("Remaining Amount");
        if "Remaining Amount" <> 0 then Error('Loan has not been fully repaid, cannot be deleted!');
    end;

    trigger OnInsert()
    begin
        /*
        IF "Loan ID" = '' THEN BEGIN
          ACSETREC.GET;
          ACSETREC.TESTFIELD(ACSETREC."Loan No. Series");
          NoSeriesMgt.InitSeries(ACSETREC."Loan No. Series",ACSETREC."Loan No. Series",0D,"Loan ID",ACSETREC."Loan No. Series");
        END;
         */
        /*IF "Loan ID" = '' THEN BEGIN
          Setup.GET;
          Setup.TESTFIELD("Loan ID");
          "Loan ID" := NoSeriesMgt.GetNextNo(Setup."Loan ID",TODAY,TRUE);
        END;
        
        "Created By" := USERID;
        */

    end;

    trigger OnModify()
    begin

        "Last Modified By" := UserId;

        TestField("Loan ID");
        TestField("Staff No.");
        //VALIDATE("Staff No.");
        TestField(Description);
        TestField("Acct. No.");
        TestField("Loan Amount");
        TestField("Start Period");
        TestField("Number of Payments");
        TestField("Monthly Repayment");
        TestField("Loan ED");
    end;

    var
        StaffRec: Record "HR-Employee";
        GlRec: Record "Gen. Journal Line";
        GlRec1: Record "Gen. Journal Line";
        StafRec: Record "HR-Employee";
        ACSETREC: Record "General Ledger Setup";
        NoSeriesMgt: Codeunit "No. Series";
        LoanRec: Record eLoan;
        Setup: Record "prVital Setup Info";


    procedure InserGlLine()
    begin

        //CALCFIELDS("Remaining Amount");
        if "Remaining Amount" > 0 then
            Error('The loan cannot be posted -\' +
                'Has been posted previously!');

        GlRec.Validate("Journal Template Name", 'GENERAL');
        GlRec.Validate("Journal Batch Name", 'LOAN');

        GlRec1.SetRange(GlRec1."Journal Template Name", GlRec."Journal Template Name");
        GlRec1.SetRange(GlRec1."Journal Batch Name", GlRec."Journal Batch Name");
        if GlRec1.Find('+') then
            GlRec."Line No." := GlRec1."Line No." + 10000
        else
            GlRec."Line No." := 10000;

        GlRec.Validate("Account Type", "Acct. Type");
        TestField("Loan ID");
        TestField("Staff No.");
        TestField("Acct. No.");
        TestField("Loan Amount");
        TestField("Loan ED");
        TestField("Posting Date for Loan");
        TestField("Voucher No. for Loan");
        GlRec.Validate("Account No.", "Acct. No.");

        GlRec.Validate("Posting Date", "Posting Date for Loan");
        GlRec.Validate("Document No.", "Voucher No. for Loan");
        GlRec.Description := 'Loan ' + "Loan ID" + '-' + Description;
        GlRec.Validate(GlRec.Amount, "Loan Amount");
        StafRec.Get("Staff No.");
        /*GlRec."Shortcut Dimension 7 Code" := StafRec."Process Group Code";
        GlRec."Shortcut Dimension 2 Code" := StafRec."Solution Code";*/
        //GlRec."Loan ID"     := "Loan ID";
        //GlRec."External Document No." := "Loan ID";

        // Counter account
        if "Counter Acct. Type" in [0, 3] then begin
            GlRec.Validate("Bal. Account Type", "Counter Acct. Type");
            GlRec.Validate("Bal. Account No.", "Counter Acct. No.");
        end else begin
            GlRec.Insert;
            GlRec."Account Type" := "Counter Acct. Type";
            GlRec."Account No." := "Counter Acct. No.";
            //GlRec.VALIDATE(Amount,- GlRec.Amount);
            GlRec.Validate(GlRec.Amount, -"Loan Amount");
            //GlRec."Loan ID" := '';
            if GlRec1.Find('+') then
                GlRec."Line No." := GlRec1."Line No." + 10000
            else
                GlRec."Line No." := 10000;
        end;
        GlRec.Insert;

    end;


    procedure AssistEdit(LRec: Record eLoan): Boolean
    begin
        /*
        WITH LoanRec DO BEGIN
          LoanRec := Rec;
          ACSETREC.GET;
          ACSETREC.TESTFIELD(ACSETREC."Loan No. Series");
          IF NoSeriesMgt.SelectSeries(ACSETREC."Loan No. Series",ACSETREC."Loan No. Series",ACSETREC."Loan No. Series")
            THEN BEGIN
            ACSETREC.GET;
            ACSETREC.TESTFIELD(ACSETREC."Loan No. Series");
            NoSeriesMgt.SetSeries("Loan ID");
            Rec := LoanRec;
            EXIT(TRUE);
          END;
        END;
         */

    end;
}


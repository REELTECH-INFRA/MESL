report 50027 "prPJournalTransfer perRBSv2"
{
    ProcessingOnly = true;

    dataset
    {
        dataitem("prSalary Card"; "prSalary Card")
        {
            RequestFilterFields = "Period Filter", "Employee Code", "Payroll Type";

            trigger OnPostDataItem()
            begin
                Message('Journals Created Successfully');
                WinDlg.Close;
            end;

            trigger OnPreDataItem()
            begin
                HREmp.Reset;
                HREmp.SetRange(HREmp.Status, HREmp.Status::Active);
                if HREmp.FindFirst then begin
                    repeat
                        if HREmp."Location/Division Code" = '' then
                            HREmp.FieldError(HREmp."Location/Division Code");

                    //IF HREmp."Department Code" = '' THEN
                    //HREmp.FIELDERROR(HREmp."Department Code");

                    until HREmp.Next = 0;
                end;

                LineNumber := 10000;

                /*
                //Create batch*****************************************************************************
                GenJnlBatch.RESET;
                GenJnlBatch.SETRANGE(GenJnlBatch."Journal Template Name",'GENERAL');
                GenJnlBatch.SETRANGE(GenJnlBatch.Name,'SALARIES');
                IF GenJnlBatch.FIND ('-')=FALSE THEN
                BEGIN
                 GenJnlBatch.INIT;
                 GenJnlBatch."Journal Template Name":='GENERAL';
                 GenJnlBatch.Name:='SALARIES';
                 GenJnlBatch.INSERT;
                END;
                // End Create Batch
                  */
                if UserSetup.Get(UserId) then begin
                    JTemplate := UserSetup."Journal Template Name";
                    JBatch := UserSetup."Journal Batch Name";
                end;

                //Update Pay element codes
                if TempPayElementCode.FindFirst then
                    TempPayElementCode.DeleteAll;
                PeriodTrans.Reset;
                PeriodTrans.SetRange(PeriodTrans."Payroll Period", SelectedPeriod);
                if PeriodTrans.FindFirst then
                    repeat
                        if not TempPayElementCode.Get(PeriodTrans."Transaction Code") then begin
                            TempPayElementCode.Init;
                            TempPayElementCode."Pay Element Code" := PeriodTrans."Transaction Code";
                            TempPayElementCode.Description := PeriodTrans."Transaction Name";
                            TempPayElementCode."G/L Code" := PeriodTrans."Journal Account Code";
                            TempPayElementCode.Insert;
                        end;
                    until PeriodTrans.Next = 0;
                Commit;
                //


                // Clear the journal Lines
                GeneraljnlLine.SetRange(GeneraljnlLine."Journal Batch Name", JBatch);
                if GeneraljnlLine.Find('-') then
                    GeneraljnlLine.DeleteAll;

                "Slip/Receipt No" := UpperCase(objPeriod."Period Name");

                //For use when posting Pension and NSSF

                //PostingGroup.GET('PERMANENT');
                //PostingGroup.GET('EXECUTIVE');
                /*//PKK
                PostingGroup.TESTFIELD("SSF Employer Account");
                PostingGroup.TESTFIELD("SSF Employee Account");
                PostingGroup.TESTFIELD("Pension Employer Acc");
                PostingGroup.TESTFIELD("Pension Employee Acc");
                *///PKK

                WinDlg.Open(Text0001);
                ObjDim.Reset;
                ObjDim.SetRange(ObjDim."Dimension Code", 'Division');
                if ObjDim.FindFirst then
                    repeat
                        GlobalDim1 := ObjDim.Code;
                        WinDlg.Update(1, ObjDim.Code);
                        PayrollPostingGroupHeader.Reset;
                        if PayrollPostingGroupHeader.FindFirst then begin
                            repeat
                                WinDlg.Update(2, PayrollPostingGroupHeader."Group Code");
                                //Get the staff details (header)
                                //TransCode.SETRANGE(TransCode."Transaction Code");
                                //IF TransCode.FIND('-') THEN
                                //BEGIN
                                // REPEAT
                                strEmpName := TransCode."Transaction Code";

                                //GlobalDim2:=objEmp."Department Code";    //objEmp.Office;
                                //PostingGroup.GET(objEmp."Posting Group");

                                LineNumber := LineNumber + 10;

                                //for Departments
                                //ObjDimDept.SETRANGE(ObjDimDept."Dimension Code",'Department');
                                //IF ObjDimDept.FINDFIRST THEN BEGIN
                                //REPEAT
                                // WinDlg.UPDATE(2,ObjDimDept.Code);
                                //  GlobalDim1:=ObjDim.Code;
                                //  GlobalDim2:='';    //objEmp.Office;
                                TempPayElementCode.Reset;
                                if TempPayElementCode.Find('-') then
                                    repeat
                                        WinDlg.Update(3, TempPayElementCode."Pay Element Code");
                                        TotalAmt := 0;
                                        AmountToDebit := 0;
                                        AmountToCredit := 0;
                                        Clear(PostGLCode);
                                        PeriodTrans.Reset;
                                        PeriodTrans.SetCurrentKey(PeriodTrans."Location/Division", PeriodTrans."Transaction Code", PeriodTrans.Department);
                                        PeriodTrans.SetRange(PeriodTrans."Location/Division", ObjDim.Code);
                                        PeriodTrans.SetFilter("Payroll Posting Group", PayrollPostingGroupHeader."Group Code");
                                        //PeriodTrans.SETRANGE(PeriodTrans.Department,ObjDimDept.Code);
                                        //PeriodTrans.SETRANGE(PeriodTrans."Payroll  Classification",JBatch);
                                        //PeriodTrans.SETFILTER(PeriodTrans."Transaction Code",'<>%1','NPAY');
                                        PeriodTrans.SetFilter(PeriodTrans."Transaction Code", '%1', TempPayElementCode."Pay Element Code");
                                        //PeriodTrans.SETFILTER(PeriodTrans."Post As",'%1',PeriodTrans."Post As"::Debit);////////////
                                        PeriodTrans.SetRange(PeriodTrans."Payroll Period", SelectedPeriod);
                                        if PeriodTrans.Find('-') then begin
                                            repeat
                                                //IF PeriodTrans."Journal Account Code" <> '' THEN BEGIN
                                                //AmountToDebit:=0;AmountToCredit:=0;

                                                if PeriodTrans."Post As" = PeriodTrans."Post As"::Debit then begin
                                                    AmountToDebit += PeriodTrans.Amount;
                                                    TotalAmt += PeriodTrans.Amount;
                                                end;

                                                if PeriodTrans."Post As" = PeriodTrans."Post As"::Credit then begin
                                                    AmountToCredit += PeriodTrans.Amount;
                                                    TotalAmt += PeriodTrans.Amount;
                                                end;


                                            /*   IF PeriodTrans."Journal Account Type" = 1 THEN
                                                  IntegerPostAs:=0;
                                               IF PeriodTrans."Journal Account Type" = 2 THEN
                                                  IntegerPostAs:=1;
                                                  */
                                            //END;
                                            until PeriodTrans.Next = 0;

                                            /* CreateJnlEntry(IntegerPostAs,PeriodTrans."Journal Account Code",
                                             GlobalDim1,GlobalDim2,PeriodTrans."Transaction Name"+'-'+ObjDim.Code+'-'+ObjDimDept.Code,AmountToDebit,AmountToCredit,
                                             PeriodTrans."Post As",PeriodTrans."Loan Number",SaccoTransactionType);  //PeriodTrans."Loan Number"
                                             */
                                            if TotalAmt <> 0 then begin
                                                if PayrollPostingGroupLine.Get(PayrollPostingGroupHeader."Group Code", TempPayElementCode."Pay Element Code") then begin
                                                    if PayrollPostingGroupLine."Debit Account No." <> '' then begin
                                                        if PayrollPostingGroupLine."Debit Account Type" = 0 then
                                                            IntegerPostAs := 0;
                                                        if PayrollPostingGroupLine."Debit Account Type" = 1 then
                                                            IntegerPostAs := 2;
                                                        if PayrollPostingGroupLine."Debit Account Type" = 2 then
                                                            IntegerPostAs := 1;
                                                        PostGLCode := PayrollPostingGroupLine."Debit Account No.";
                                                    end
                                                    else begin
                                                        if PayrollPostingGroupLine."Credit Account Type" = 0 then
                                                            IntegerPostAs := 0;
                                                        if PayrollPostingGroupLine."Credit Account Type" = 1 then
                                                            IntegerPostAs := 2;
                                                        if PayrollPostingGroupLine."Credit Account Type" = 2 then
                                                            IntegerPostAs := 1;
                                                        PostGLCode := PayrollPostingGroupLine."Credit Account No.";
                                                    end;
                                                end;
                                                CreateJnlEntry(IntegerPostAs, PostGLCode,
                                                GlobalDim1, GlobalDim2, PayrollPostingGroupHeader."Group Code" + ' ' + 'Salary ' + ' ' + TempPayElementCode."Pay Element Code", AmountToDebit, AmountToCredit,
                                                PeriodTrans."Post As", PeriodTrans."Loan Number", SaccoTransactionType);
                                            end;
                                            /* CreateJnlEntry(IntegerPostAs,PeriodTrans."Journal Account Code",
                                             GlobalDim1,GlobalDim2,ObjDim.Code+' ' + ObjDimDept.Code + ' ' + 'Salary',0,AmountToCredit,
                                             PeriodTrans."Post As"::Credit,PeriodTrans."Loan Number",SaccoTransactionType);  //PeriodTrans."Loan Number"
                                              */
                                            //PKK
                                            /* IF PeriodTrans."coop parameters"=PeriodTrans."coop parameters"::NSSF THEN BEGIN
                                                //Credit Payables
                                               //Credit Payables
                                                   CreateJnlEntry(0,PostingGroup."SSF Employee Account",
                                                   GlobalDim1,GlobalDim2,PeriodTrans."Transaction Name"+'-'+ObjDim.Code+'-'+ObjDimDept.Code,0,PeriodTrans.Amount,
                                                   PeriodTrans."Post As",'',SaccoTransactionType);

                                               //Debit Staff Expense
                                                   CreateJnlEntry(0,PostingGroup."SSF Employer Account",
                                                   GlobalDim1,GlobalDim2,PeriodTrans."Transaction Name"+'-'+ObjDim.Code+'-'+ObjDimDept.Code,PeriodTrans.Amount,0,1,'',
                                                   SaccoTransactionType);
                                             END;
                                             */

                                        end; //stop prtrans
                                    until TempPayElementCode.Next = 0;
                            //UNTIL ObjDimDept.NEXT = 0;
                            //END;
                            //UNTIL TransCode.NEXT = 0;
                            //END;
                            until PayrollPostingGroupHeader.Next = 0;
                        end;
                    until ObjDim.Next = 0;

            end;
        }
    }

    requestpage
    {

        layout
        {
        }

        actions
        {
        }
    }

    labels
    {
    }

    trigger OnPreReport()
    begin
        PeriodFilter := "prSalary Card".GetFilter("Period Filter");
        if PeriodFilter = '' then Error('You must specify the period filter');

        SelectedPeriod := "prSalary Card".GetRangeMin("Period Filter");
        objPeriod.Reset;
        if objPeriod.Get(SelectedPeriod) then PeriodName := objPeriod."Period Name";

        PostingDate := CalcDate('1M-1D', SelectedPeriod);
    end;

    var
        PeriodTrans: Record "prPeriod Transactions";
        objEmp: Record "HR-Employee";
        PeriodName: Text[30];
        PeriodFilter: Text[30];
        SelectedPeriod: Date;
        objPeriod: Record "prPayroll Periods";
        ControlInfo: Record "Control-Information";
        strEmpName: Text[150];
        GeneraljnlLine: Record "Gen. Journal Line";
        GenJnlBatch: Record "Gen. Journal Batch";
        "Slip/Receipt No": Code[50];
        LineNumber: Integer;
        "Salary Card": Record "prSalary Card";
        TaxableAmount: Decimal;
        PostingGroup: Record "prEmployee Posting Group";
        GlobalDim1: Code[20];
        GlobalDim2: Code[20];
        TransCode: Record "prTransaction Codes";
        PostingDate: Date;
        AmountToDebit: Decimal;
        AmountToCredit: Decimal;
        IntegerPostAs: Integer;
        SaccoTransactionType: Option " ","Registration Fee",Loan,Repayment,Withdrawal,"Interest Due","Interest Paid","Welfare Contribution","Deposit Contribution","Loan Penalty","Application Fee","Appraisal Fee",Investment,"Unallocated Funds","Shares Capital","Loan Adjustment",Dividend,"Withholding Tax","Administration Fee","Welfare Contribution 2";
        EmployerDed: Record "prEmployer Deductions";
        SalCard: Record "HR-Employee";
        ObjDim: Record "Dimension Value";
        ObjDimDept: Record "Dimension Value";
        UserSetup: Record "User Setup";
        JTemplate: Code[20];
        JBatch: Code[20];
        TotalAmt: Decimal;
        totalDedAmt: Decimal;
        HREmp: Record "HR-Employee";
        ERAmount: Decimal;
        ERAcctNo: Code[20];
        EmpDed: Decimal;
        Text0001: Label 'Processing for Division #1#####################\Processing for Group #2#####################\Processing Transaction Code #3#####################';
        WinDlg: Dialog;
        TempPayElementCode: Record "Temp Pay Element Code";
        PayrollPostingGroupHeader: Record "Payroll Posting Group Header";
        PayrollPostingGroupLine: Record "Payroll Posting Group Line";
        PostGLCode: Code[10];


    procedure CreateJnlEntry(AccountType: Option "G/L Account",Customer,Vendor,"Bank Account","Fixed Asset","IC Partner"; AccountNo: Code[20]; GlobalDime1: Code[20]; GlobalDime2: Code[20]; Description: Text[100]; DebitAmount: Decimal; CreditAmount: Decimal; PostAs: Option " ",Debit,Credit; LoanNo: Code[20]; TransType: Option " ","Registration Fee",Loan,Repayment,Withdrawal,"Interest Due","Interest Paid","Welfare Contribution","Deposit Contribution","Loan Penalty","Application Fee","Appraisal Fee",Investment,"Unallocated Funds","Shares Capital","Loan Adjustment",Dividend,"Withholding Tax","Administration Fee","Welfare Contribution 2")
    begin
        LineNumber := LineNumber + 100;
        GeneraljnlLine.Init;
        //GeneraljnlLine."Journal Template Name":=JTemplate;
        //GeneraljnlLine."Journal Batch Name":= JBatch;

        GeneraljnlLine.Validate("Journal Template Name", JTemplate);
        GeneraljnlLine.Validate("Journal Batch Name", JBatch);
        GeneraljnlLine."Line No." := LineNumber;
        GeneraljnlLine."Document No." := "Slip/Receipt No";
        //GeneraljnlLine."Loan No":=LoanNo;
        //GeneraljnlLine."Transaction Type":=TransType;
        GeneraljnlLine."Posting Date" := PostingDate;
        GeneraljnlLine."Account Type" := AccountType;
        GeneraljnlLine."Account No." := AccountNo;
        GeneraljnlLine.Validate(GeneraljnlLine."Account No.");
        GeneraljnlLine.Description := Description;
        /* IF PostAs = PostAs::Debit THEN BEGIN
         GeneraljnlLine."Debit Amount":=DebitAmount;
         GeneraljnlLine.VALIDATE("Debit Amount");
         END ELSE BEGIN
         GeneraljnlLine."Credit Amount":=CreditAmount;
         GeneraljnlLine.VALIDATE("Credit Amount");
         END;  */
        if DebitAmount <> 0 then
            GeneraljnlLine.Validate("Debit Amount", DebitAmount)
        else
            GeneraljnlLine.Validate("Credit Amount", CreditAmount);

        GeneraljnlLine."Shortcut Dimension 1 Code" := GlobalDime1;
        GeneraljnlLine.Validate(GeneraljnlLine."Shortcut Dimension 1 Code");
        GeneraljnlLine."Shortcut Dimension 2 Code" := GlobalDime2;
        GeneraljnlLine.Validate(GeneraljnlLine."Shortcut Dimension 2 Code");
        //IF GeneraljnlLine.Amount<>0 THEN
        GeneraljnlLine.Insert;

    end;
}


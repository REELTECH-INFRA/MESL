report 50000 "prPJournalTransfer per"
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
            end;

            trigger OnPreDataItem()
            begin

                LineNumber := 10000;
                /*IF UserSetup.GET(USERID) THEN BEGIN
                 JTemplate:=UserSetup."Journal Template Name";
                 JBatch:=UserSetup."Journal Batch Name";
                END;
                */

                /*// Clear the journal Lines
                GeneraljnlLine.SETRANGE(GeneraljnlLine."Journal Batch Name",JBatch);
                IF GeneraljnlLine.FIND('-') THEN
                GeneraljnlLine.DELETEALL;
                
                "Slip/Receipt No":=UPPERCASE(objPeriod."Period Name");
                
                //For use when posting Pension and NSSF
                
                //PostingGroup.GET('PERMANENT');
                //PostingGroup.GET('EXECUTIVE');
                {//PKK
                PostingGroup.TESTFIELD("SSF Employer Account");
                PostingGroup.TESTFIELD("SSF Employee Account");
                PostingGroup.TESTFIELD("Pension Employer Acc");
                PostingGroup.TESTFIELD("Pension Employee Acc");
                }//PKK
                */


                LineNumber := 10000;

                //Create batch*****************************************************************************
                GenJnlBatch.Reset;
                GenJnlBatch.SetRange(GenJnlBatch."Journal Template Name", 'GENERAL');
                GenJnlBatch.SetRange(GenJnlBatch.Name, 'SALARIES');
                if GenJnlBatch.Find('-') = false then begin
                    GenJnlBatch.Init;
                    GenJnlBatch."Journal Template Name" := 'GENERAL';
                    GenJnlBatch.Name := 'SALARIES';
                    GenJnlBatch.Insert;
                end;
                // End Create Batch

                // Clear the journal Lines
                GeneraljnlLine.SetRange(GeneraljnlLine."Journal Batch Name", 'SALARIES');
                if GeneraljnlLine.Find('-') then
                    GeneraljnlLine.DeleteAll;

                "Slip/Receipt No" := UpperCase(objPeriod."Period Name");


                ObjDim.SetRange(ObjDim."Dimension Code", 'DEPARTMENT');
                if ObjDim.FindFirst then begin
                    repeat
                        strEmpName := TransCode."Transaction Code";
                        LineNumber := LineNumber + 10;

                        //for Departments
                        ObjDimDept.SetRange(ObjDimDept."Dimension Code", 'PROJECT');
                        if ObjDimDept.FindFirst then begin
                            repeat

                                GlobalDim1 := ObjDim.Code;
                                GlobalDim2 := ObjDimDept.Code;    //objEmp.Office;

                                TransCode.Reset;
                                TransCode.SetRange(TransCode."Transaction Code");
                                if TransCode.FindFirst then begin
                                    repeat
                                        PeriodTrans.Reset;
                                        PeriodTrans.SetCurrentKey(PeriodTrans."Location/Division", PeriodTrans."Transaction Code", PeriodTrans.Department);
                                        PeriodTrans.SetRange(PeriodTrans."Location/Division", ObjDim.Code);
                                        PeriodTrans.SetRange(PeriodTrans.Department, ObjDimDept.Code);
                                        PeriodTrans.SetRange(PeriodTrans."Transaction Code", TransCode."Transaction Code");
                                        PeriodTrans.SetRange(PeriodTrans."Payroll Period", SelectedPeriod);
                                        if PeriodTrans.Find('-') then begin
                                            repeat
                                                if PeriodTrans."Journal Account Code" <> '' then begin
                                                    //AmountToDebit:=0;AmountToCredit:=0;

                                                    if PeriodTrans."Post As" = PeriodTrans."Post As"::Debit then
                                                        AmountToDebit += PeriodTrans.Amount;

                                                    if PeriodTrans."Post As" = PeriodTrans."Post As"::Credit then
                                                        AmountToCredit += PeriodTrans.Amount;

                                                    if PeriodTrans."Journal Account Type" = 1 then
                                                        IntegerPostAs := 0;
                                                    if PeriodTrans."Journal Account Type" = 2 then
                                                        IntegerPostAs := 1;

                                                end;
                                            until PeriodTrans.Next = 0;
                                            CreateJnlEntry(IntegerPostAs, PeriodTrans."Journal Account Code",
                                            GlobalDim1, GlobalDim2, ObjDim.Code + ' ' + ObjDimDept.Code + ' ' + PeriodTrans."Transaction Code", AmountToDebit, AmountToCredit,
                                            PeriodTrans."Post As", PeriodTrans."Loan Number", SaccoTransactionType);  //PeriodTrans."Loan Number"
                                            AmountToDebit := 0;
                                            AmountToCredit := 0
                                        end;
                                    until TransCode.Next = 0;
                                    //CreateJnlEntry(IntegerPostAs,PeriodTrans."Journal Account Code",
                                    //GlobalDim1,GlobalDim2,ObjDim.Code+' ' + ObjDimDept.Code + ' ' + PeriodTrans."Transaction Code",AmountToDebit,AmountToCredit,
                                    //PeriodTrans."Post As",PeriodTrans."Loan Number",SaccoTransactionType);  //PeriodTrans."Loan Number"

                                end;

                            //AmountToDebit:=0;AmountToCredit:=0;TotalAmt:=0; DIV -001.3.1
                            //END; //stop prtrans
                            until ObjDimDept.Next = 0;
                        end;
                    //UNTIL TransCode.NEXT = 0;
                    //END;
                    until ObjDim.Next = 0;
                end;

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


    procedure CreateJnlEntry(AccountType: Option "G/L Account",Customer,Vendor,"Bank Account","Fixed Asset","IC Partner"; AccountNo: Code[20]; GlobalDime1: Code[20]; GlobalDime2: Code[20]; Description: Text[50]; DebitAmount: Decimal; CreditAmount: Decimal; PostAs: Option " ",Debit,Credit; LoanNo: Code[20]; TransType: Option " ","Registration Fee",Loan,Repayment,Withdrawal,"Interest Due","Interest Paid","Welfare Contribution","Deposit Contribution","Loan Penalty","Application Fee","Appraisal Fee",Investment,"Unallocated Funds","Shares Capital","Loan Adjustment",Dividend,"Withholding Tax","Administration Fee","Welfare Contribution 2")
    begin

        LineNumber := LineNumber + 100;
        GeneraljnlLine.Init;
        GeneraljnlLine."Journal Template Name" := 'GENERAL';
        GeneraljnlLine."Journal Batch Name" := 'SALARIES';
        GeneraljnlLine."Line No." := LineNumber;
        GeneraljnlLine."Document No." := "Slip/Receipt No";
        //GeneraljnlLine."Loan No":=LoanNo;
        //GeneraljnlLine."Transaction Type":=TransType;
        GeneraljnlLine."Posting Date" := PostingDate;
        GeneraljnlLine."Account Type" := AccountType;
        GeneraljnlLine."Account No." := AccountNo;
        GeneraljnlLine.Validate(GeneraljnlLine."Account No.");
        GeneraljnlLine.Description := Description;
        if PostAs = PostAs::Debit then begin
            GeneraljnlLine."Debit Amount" := DebitAmount;
            GeneraljnlLine.Validate("Debit Amount");
        end else
            if PostAs = PostAs::Credit then begin
                GeneraljnlLine."Credit Amount" := CreditAmount;
                GeneraljnlLine.Validate("Credit Amount");
            end;
        GeneraljnlLine."Shortcut Dimension 1 Code" := GlobalDime1;
        GeneraljnlLine.Validate(GeneraljnlLine."Shortcut Dimension 1 Code");
        GeneraljnlLine."Shortcut Dimension 2 Code" := GlobalDime2;
        GeneraljnlLine.Validate(GeneraljnlLine."Shortcut Dimension 2 Code");
        if GeneraljnlLine.Amount <> 0 then
            GeneraljnlLine.Insert;
    end;
}


page 50004 "prList Transactions"
{
    Editable = true;
    PageType = List;
    SourceTable = "prEmployee Transactions";
    ApplicationArea = All;

    layout
    {
        area(content)
        {
            repeater(Control1102755000)
            {
                ShowCaption = false;
                field("Transaction Code"; Rec."Transaction Code")
                {

                    trigger OnValidate()
                    begin
                        blnIsLoan := false;
                        if objTransCodes.Get(Rec."Transaction Code") then
                            Rec."Transaction Name" := objTransCodes."Transaction Name";
                        Rec."Payroll Period" := SelectedPeriod;
                        Rec."Period Month" := PeriodMonth;
                        Rec."Period Year" := PeriodYear;
                        if objTransCodes."Special Transactions" = 8 then blnIsLoan := true;

                        /*IF objTransCodes."Is Formula"=TRUE THEN
                        BEGIN
                         empCode:="Employee Code";
                         CLEAR(objOcx);
                         curTransAmount:=objOcx.fnDisplayFrmlValues(empCode,PeriodMonth,PeriodYear,objTransCodes.Formula);
                         Amount:=curTransAmount;
                        END;
                        */
                        //*************ENTER IF EMPLOYER DEDUCTION IS SET UP
                        curTransAmount := 0;
                        /*
                        IF objTransCodes."Include Employer Deduction"=TRUE THEN
                        BEGIN
                          curTransAmount:=objOcx.fnDisplayFrmlValues(empCode,PeriodMonth,PeriodYear,objTransCodes."Is Formula for employer");
                          "Employer Amount":=curTransAmount;
                        END;
                        */

                    end;
                }
                field("Transaction Name"; Rec."Transaction Name")
                {
                    Editable = false;
                }
                field("No of Units"; Rec."No of Units")
                {
                }
                field(Amount; Rec.Amount)
                {

                    trigger OnValidate()
                    begin
                        if (blnIsLoan = true) and (Rec.Balance > 0) and (Rec.Amount > 0) then begin
                            Rec."#of Repayments" := Round(Rec.Balance / Rec.Amount, 1, '>');
                            Rec."#of Repayments" := Round(Rec."#of Repayments", 1, '>');
                        end;
                    end;
                }
                field(Balance; Rec.Balance)
                {

                    trigger OnValidate()
                    begin
                        if (blnIsLoan = true) and (Rec.Balance > 0) and (Rec.Amount > 0) then begin
                            Rec."#of Repayments" := Round(Rec.Balance / Rec.Amount, 1, '>');
                            Rec."#of Repayments" := Round(Rec."#of Repayments", 1, '>');
                        end;
                    end;
                }
                field("#of Repayments"; Rec."#of Repayments")
                {
                    Editable = true;
                    Visible = true;

                    trigger OnValidate()
                    begin
                        if blnIsLoan = true then begin
                            Rec."#of Repayments" := Round(Rec.Balance / Rec.Amount, 1, '>');
                            Rec."#of Repayments" := Round(Rec."#of Repayments", 1, '>');
                        end;
                    end;
                }
                field("Amortized Loan Total Repay Amt"; Rec."Amortized Loan Total Repay Amt")
                {
                    Visible = false;
                }
                field("Payroll Period"; Rec."Payroll Period")
                {
                    Editable = true;
                }
                field(Membership; Rec.Membership)
                {
                }
                field("Loan Number"; Rec."Loan Number")
                {
                }
                field("Reference No"; Rec."Reference No")
                {
                }
                field("Start Date"; Rec."Start Date")
                {
                }
                field("End Date"; Rec."End Date")
                {
                }
                field(Suspended; Rec.Suspended)
                {
                }
                field("Stop for Next Period"; Rec."Stop for Next Period")
                {
                }
                field("Employer Amount"; Rec."Employer Amount")
                {
                }
                field("Employer Balance"; Rec."Employer Balance")
                {
                }
                field("Employee Code"; Rec."Employee Code")
                {
                }
                field("Original Amount"; Rec."Original Amount")
                {
                }
                field("Period Month"; Rec."Period Month")
                {
                }
                field("Period Year"; Rec."Period Year")
                {
                }
                field(integera; Rec.integera)
                {
                }
                field("Payroll Code"; Rec."Payroll Code")
                {
                }
                field("Entry No"; Rec."Entry No")
                {
                }
            }
        }
    }

    actions
    {
        area(processing)
        {
            action("Generate Arrears")
            {
                Caption = 'Generate Arrears';
                Image = CalculateRegenerativePlan;
                Promoted = true;
                PromotedCategory = Process;
                Visible = false;

                trigger OnAction()
                begin
                    VitalSetUp.Get();
                    VitalSetUp.TestField(VitalSetUp."Payroll Cut Off Day");
                    ArreasAmount := 0;
                    TotalEarnings := 0;

                    Employee.Reset;
                    Employee.SetRange(Employee."No.", Rec."Employee Code");
                    if Employee.Find('-') then begin
                        Employee.TestField(Employee."Date Of Join");

                        //message('%1',SelectedPeriod);
                        if Date2DMY(CalcDate('-1M', SelectedPeriod), 2) <> Date2DMY(Employee."Date Of Join", 2) then
                            Error('Date of employment must be last month.');

                        if Date2DMY(Employee."Date Of Join", 1) < VitalSetUp."Payroll Cut Off Day" then
                            Error('Date of employment must be after the cut of date.');

                        if SalaryCard.Get(Rec."Employee Code") then begin
                            TotalEarnings := SalaryCard."Basic Pay";
                            SalaryCard.CalcFields("Cumm PAYE");
                            PayeAmount := SalaryCard."Cumm PAYE";

                            //IF DedEmp.GET("Employee Code",SelectedPeriod) THEN BEGIN
                            PeriodTrans.SetRange(PeriodTrans."Employee Code", Rec."Employee Code");
                            PeriodTrans.SetRange(PeriodTrans."Transaction Code", 'NHF');
                            if PeriodTrans.FindFirst then
                                NHFAmt := PeriodTrans.Amount;
                            //PayeAmount:=DedEmp.PAYE;
                            //END;
                            /*
                            EmpTrans.RESET;
                            EmpTrans.SETRANGE(EmpTrans."Employee Code","Employee Code");
                            EmpTrans.SETRANGE(EmpTrans."Payroll Period",SelectedPeriod);
                            IF EmpTrans.FIND('-') THEN BEGIN
                            REPEAT
                            IF objTransCodes.GET(EmpTrans."Transaction Code") THEN BEGIN
                            IF (objTransCodes.Frequency = objTransCodes.Frequency::Fixed) AND
                               (objTransCodes."Transaction Type"= objTransCodes."Transaction Type"::Income) THEN BEGIN
                            TotalEarnings:=TotalEarnings+EmpTrans.Amount;

                            END;
                            END;
                            UNTIL EmpTrans.NEXT = 0;
                            END; */

                            //to look at deductions and income
                            EmpTra.Reset;
                            EmpTra.SetRange(EmpTra."Employee Code", Rec."Employee Code");
                            EmpTra.SetRange(EmpTra."Payroll Period", SelectedPeriod);
                            if EmpTra.Find('-') then begin
                                repeat
                                    if objTransCodes.Get(EmpTra."Transaction Code") then begin
                                        if objTransCodes."Transaction Type" = objTransCodes."Transaction Type"::Income then
                                            IncAmount += EmpTra.Amount
                                        else
                                            if objTransCodes."Transaction Type" = objTransCodes."Transaction Type"::Deduction then
                                                DedAmt += EmpTra.Amount;

                                        if objTransCodes.Pension then
                                            PenArrears := EmpTra.Amount;
                                    end;

                                until EmpTra.Next = 0;
                                IncAmount := IncAmount + TotalEarnings;
                                if SalaryCard."Pays NHF" then
                                    DedAmt := DedAmt + PayeAmount + NHFAmt
                                else
                                    DedAmt := DedAmt + PayeAmount;
                                //MESSAGE('%1..%2',IncAmount,DedAmt);PenArrears
                                TEarning := IncAmount - DedAmt;
                                TotalEarnings := TEarning;
                                //MESSAGE('%1..%2',TotalEarnings);
                            end;
                        end;
                    end;


                    if TotalEarnings > 0 then begin

                        RemainingDays := (CalcDate('-1D', CalcDate('1M', DMY2Date(1, Date2DMY(Employee."Date Of Join", 2), Date2DMY(Employee."Date Of Join", 3))))
                                                      - Employee."Date Of Join");
                        TDate := Employee."Date Of Join";

                        repeat
                            i := i + 1;
                            if (Date2DWY(TDate, 1) <> 6) and (Date2DWY(TDate, 1) <> 7) then   //exclude weekend
                                ArrearsDays := ArrearsDays + 1;

                            TDate := CalcDate('1D', TDate);

                        until i = RemainingDays + 1;

                        //get total working days from period mgt
                        objPeriod.Reset;
                        objPeriod.SetCurrentKey(objPeriod."Date Opened");
                        objPeriod.SetRange(objPeriod.Closed, true);
                        if objPeriod.FindLast then begin
                            NoOfMonthDays := objPeriod."Total Working Days";
                        end;

                        /*//working days in the selected period
                        Jmonth:=CALCDATE('CM',SelectedPeriod);
                        Jmonth:=CALCDATE('-1M',Jmonth);
                        MESSAGE('%1',Jmonth);
                        cnt:=DATE2DMY(Jmonth,1);
                        MonthStart:=DMY2DATE(1,DATE2DMY(Jmonth,2),DATE2DMY(Jmonth,3));
                        REPEAT
                          IF (DATE2DWY(MonthStart,1) <> 6) AND (DATE2DWY(MonthStart,1) <> 7)  THEN   //exclude week
                              NoOfMonthDays:=NoOfMonthDays+1;
                          j+=1;
                          MonthStart:=CALCDATE('1D',MonthStart);
                        UNTIL j=cnt;

                          MESSAGE('%1..ArrearsDays',ArrearsDays);
                          MESSAGE('%1....Working Days',NoOfMonthDays);
                          //MESSAGE('%1....TotalEarnings',TotalEarnings);
                         */

                        //NoOfMonthDays:=VitalSetUp."Working Days";
                        //message('%1',NoOfMonthDays);


                        ArreasAmount := Round(TotalEarnings * (ArrearsDays / NoOfMonthDays), 0.01);
                        PenArrears := Round(PenArrears * (ArrearsDays / NoOfMonthDays), 0.01);
                    end;

                    //create arrears transaction
                    EmpTrans.Init;
                    EmpTrans."Employee Code" := Rec."Employee Code";
                    EmpTrans."Period Month" := PeriodMonth;
                    EmpTrans."Period Year" := PeriodYear;
                    EmpTrans."Payroll Period" := SelectedPeriod;
                    TransCode.SetRange(TransCode.Arrear, true);
                    if TransCode.FindFirst then begin
                        EmpTrans."Transaction Code" := TransCode."Transaction Code";
                        EmpTrans."Transaction Name" := TransCode."Transaction Name";
                        EmpTrans.Validate(EmpTrans."Transaction Code");
                    end;

                    EmpTrans.Amount := ArreasAmount;
                    EmpTrans.Insert;

                    //insert pen arrears for pensure

                    EmpTrans.Reset;
                    EmpTrans.Init;
                    EmpTrans."Employee Code" := Rec."Employee Code";
                    EmpTrans."Period Month" := PeriodMonth;
                    EmpTrans."Period Year" := PeriodYear;
                    EmpTrans."Payroll Period" := SelectedPeriod;
                    TransCode.Reset;
                    TransCode.SetRange(TransCode."Pensure Arrears", true);
                    if TransCode.FindFirst then begin
                        EmpTrans."Transaction Code" := TransCode."Transaction Code";
                        EmpTrans."Transaction Name" := TransCode."Transaction Name";
                        EmpTrans.Validate(EmpTrans."Transaction Code");
                    end;

                    EmpTrans.Amount := PenArrears;
                    EmpTrans.Insert;

                end;
            }
            action("Arrears Summary")
            {
                Image = "Report";
                Promoted = true;
                PromotedCategory = "Report";
                PromotedIsBig = true;
                Visible = false;

                trigger OnAction()
                begin
                    //HREmp.GET("Employee Code");
                    //RESET;
                    HREmp.SetFilter(HREmp."No.", Rec."Employee Code");
                    REPORT.Run(39003929, true, true, HREmp);
                    //RESET;
                end;
            }
        }
    }

    trigger OnAfterGetRecord()
    begin
        Rec.SetFilter(Rec."Payroll Period", Format(objPeriod."Date Opened"));
    end;

    trigger OnInit()
    begin

        objPeriod.Reset;
        objPeriod.SetRange(objPeriod.Closed, false);
        if objPeriod.Find('-') then begin
            SelectedPeriod := objPeriod."Date Opened";
            PeriodName := objPeriod."Period Name";
            PeriodMonth := objPeriod."Period Month";
            PeriodYear := objPeriod."Period Year";
            //objEmpTrans.RESET;
            //objEmpTrans.SETRANGE("Payroll Period",SelectedPeriod);
        end;

        //Filter per period  - Dennis
        //SETFILTER("Payroll Period",FORMAT(objPeriod."Date Opened"));
    end;

    trigger OnOpenPage()
    begin
        Rec.SetFilter(Rec."Payroll Period", Format(objPeriod."Date Opened"));
    end;

    var
        objTransCodes: Record "prTransaction Codes";
        SelectedPeriod: Date;
        objPeriod: Record "prPayroll Periods";
        PeriodName: Text[30];
        PeriodTrans: Record "prPeriod Transactions";
        PeriodMonth: Integer;
        PeriodYear: Integer;
        blnIsLoan: Boolean;
        objEmpTrans: Record "prEmployee Transactions";
        transType: Text[30];
        objOcx: Codeunit prPayrollProcessing;
        strExtractedFrml: Text[30];
        curTransAmount: Decimal;
        empCode: Text[30];
        Employee: Record "HR-Employee";
        EmpTrans: Record "prEmployee Transactions";
        VitalSetUp: Record "prVital Setup Info";
        SalaryCard: Record "prSalary Card";
        TotalEarnings: Decimal;
        ArreasAmount: Decimal;
        ArrearsDays: Integer;
        NoOfMonthDays: Integer;
        i: Integer;
        RemainingDays: Integer;
        TDate: Date;
        TransCode: Record "prTransaction Codes";
        j: Integer;
        JarrDays: Integer;
        Jmonth: Date;
        cnt: Integer;
        MonthStart: Date;
        HREmp: Record "HR-Employee";
        EmpTra: Record "prEmployee Transactions";
        IncAmount: Decimal;
        DedAmt: Decimal;
        PayeAmount: Decimal;
        TEarning: Decimal;
        NHFAmt: Decimal;
        DedEmp: Record "prEmployee P9 Info";
        PenArrears: Decimal;
}


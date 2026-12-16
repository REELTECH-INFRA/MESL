report 50002 "prPaye Schedule"
{
    DefaultLayout = RDLC;
    RDLCLayout = './Report/prPayeSchedule.rdlc';

    dataset
    {
        dataitem("prSalary Card"; "prSalary Card")
        {
            RequestFilterFields = "Period Filter", Branch, Department, "Cost Centre", "Salary Grade", "Salary Notch", "Rent Relief", "Days Worked";
            column(GETFILTERS; GetFilters)
            {
            }
            column(USERID; UserId)
            {
            }
            column(COMPANYNAME; CompanyName)
            {
            }
            column(CurrReport_PAGENO; CurrReport.PageNo)
            {
            }
            column(FORMAT_TODAY_0_4_; Format(Today, 0, 4))
            {
            }
            column(prSalary_Card__prSalary_Card___Employee_Code_; "prSalary Card"."Employee Code")
            {
            }
            column(EmployeeName; EmployeeName)
            {
            }
            column(PayeAmount; PayeAmount)
            {
            }
            column(TaxablePay; TaxablePay)
            {
            }
            column(TotTaxablePay; TotTaxablePay)
            {
            }
            column(TotPayeAmounts; TotPayeAmount)
            {
            }
            column(RCount; RCount)
            {
            }
            column(CurrReport_PAGENOCaption; CurrReport_PAGENOCaptionLbl)
            {
            }
            column(P_A_Y_E_ScheduleCaption; P_A_Y_E_ScheduleCaptionLbl)
            {
            }
            column(No_Caption; No_CaptionLbl)
            {
            }
            column(Employee_NameCaption; Employee_NameCaptionLbl)
            {
            }
            column(Paye_AmountCaption; Paye_AmountCaptionLbl)
            {
            }
            column(Taxable_PayCaption; Taxable_PayCaptionLbl)
            {
            }
            column(Totals_Caption; Totals_CaptionLbl)
            {
            }
            column(GPAYS; GPAYS)
            {
            }

            trigger OnAfterGetRecord()
            begin

                objEmp.Reset;
                objEmp.SetRange(objEmp."No.", "Employee Code");
                if objEmp.Find('-') then
                    EmployeeName := objEmp."First Name" + ' ' + objEmp."Middle Name" + ' ' + objEmp."Last Name";

                PinNumber := objEmp."PIN No.";

                PeriodTrans.Reset;
                PeriodTrans.SetRange(PeriodTrans."Employee Code", "Employee Code");
                //PeriodTrans.SETRANGE(PeriodTrans."Payroll Period",SelectedPeriod);
                PeriodTrans.SetRange(PeriodTrans."Payroll Period", PeriodBegin, PeriodEnd);
                //PeriodTrans.SETFILTER(PeriodTrans."Group Order",'=6|=7'); //Taxable Pay
                //PeriodTrans.SETFILTER(PeriodTrans."Sub Group Order",'=5|=3'); //Paye Amount

                TaxablePay := 0;
                PayeAmount := 0;
                GPAYS := 0;

                if PeriodTrans.Find('-') then
                    repeat
                        /* //TXBP Taxable Pay -  BY DENNIS
                         IF (PeriodTrans."Transaction Code"='TXBP') THEN
                         BEGIN
                            TaxablePay:=PeriodTrans.Amount;
                         END;
                           */

                        if (PeriodTrans."Transaction Code" = 'GPAY') then begin

                            GPAYS += PeriodTrans.Amount;
                        end;

                        //GrpOrder 7, SubGrpOrder 3 = Taxable Pay
                        if (PeriodTrans."Group Order" = 7) and (PeriodTrans."Sub Group Order" = 3) or (PeriodTrans."Transaction Code" = 'PAYE-EXP') then begin
                            PayeAmount += PeriodTrans.Amount;
                        end;
                    until PeriodTrans.Next = 0;

                if PayeAmount <= 0 then
                    CurrReport.Skip;
                TotTaxablePay := TotTaxablePay + TaxablePay;
                TotPayeAmount := TotPayeAmount + PayeAmount;
                /*
                IF (PeriodTrans."Transaction Code"='GPAY') THEN
                 BEGIN
                   GPAYS+:=PeriodTrans.Amount;
                 END;
                
                */
                RCount := RCount + 1;

            end;

            trigger OnPreDataItem()
            begin
                PeriodBegin := "prSalary Card".GetRangeMin("Period Filter");
                PeriodEnd := "prSalary Card".GetRangeMax("Period Filter");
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


        if companyinfo.Get() then
            companyinfo.CalcFields(companyinfo.Picture);
    end;

    var
        PeriodTrans: Record "prPeriod Transactions";
        PayeAmount: Decimal;
        TotPayeAmount: Decimal;
        TaxablePay: Decimal;
        TotTaxablePay: Decimal;
        EmployeeName: Text[200];
        PinNumber: Text[30];
        objPeriod: Record "prPayroll Periods";
        objEmp: Record "HR-Employee";
        SelectedPeriod: Date;
        PeriodName: Text[30];
        PeriodFilter: Text[30];
        companyinfo: Record "Company Information";
        RCount: Integer;
        CurrReport_PAGENOCaptionLbl: Label 'Page';
        P_A_Y_E_ScheduleCaptionLbl: Label 'P.A.Y.E Schedule';
        No_CaptionLbl: Label 'No.';
        Employee_NameCaptionLbl: Label 'Employee Name';
        Paye_AmountCaptionLbl: Label 'Paye Amount';
        Taxable_PayCaptionLbl: Label 'Taxable Pay';
        Totals_CaptionLbl: Label 'Totals:';
        GPAYS: Decimal;
        PeriodBegin: Date;
        PeriodEnd: Date;
}


report 50022 "Net Pay M"
{
    DefaultLayout = RDLC;
    RDLCLayout = './Report/NetPayM.rdlc';

    dataset
    {
        dataitem("prPeriod Transactions"; "prPeriod Transactions")
        {
            DataItemTableView = WHERE ("Transaction Code" = FILTER ('NPAY'));
            RequestFilterFields = "Payroll Period", "Employee Code", "Period Month";
            column(PayrollPeriod_prPeriodTransactionsR2; "prPeriod Transactions"."Payroll Period")
            {
            }
            column(EmployeeCode_prPeriodTransactionsR2; "prPeriod Transactions"."Employee Code")
            {
            }
            column(Amount_prPeriodTransactionsR2; "prPeriod Transactions".Amount)
            {
            }
            column(PeriodMonth_prPeriodTransactionsR2; "prPeriod Transactions"."Period Month")
            {
            }
            column(PeriodYear_prPeriodTransactionsR2; "prPeriod Transactions"."Period Year")
            {
            }
            column(ComPicture; CompanyInfo.Picture)
            {
            }
            column(CompanName; CompanyInfo.Name)
            {
            }
            column(EmployeeFullName; EmployeeFullName)
            {
            }
            column(Filters; "prPeriod Transactions".GetFilters)
            {
            }
            column(MonthName; MonthName)
            {
            }

            trigger OnAfterGetRecord()
            begin
                CompanyInfo.Get;
                CompanyInfo.CalcFields(Picture);

                if HrRec.Get("Employee Code") then begin
                    EmployeeFullName := HrRec."First Name" + ' ' + HrRec."Middle Name" + ' ' + HrRec."Last Name";
                end;


                MonthName := Format("prPeriod Transactions"."Payroll Period", 0, '<Month Text>');
                if MonthName = MonthName2 then begin
                    DateMonth := MonthName;
                    DateMonth := MonthName2;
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

    var
        HrRec: Record "HR-Employee";
        CompanyInfo: Record "Company Information";
        EmployeeFullName: Text;
        MonthName: Text;
        MonthName2: Text;
        DateMonth: Text;
}


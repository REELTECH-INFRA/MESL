report 50021 "Pension Schedule M"
{
    DefaultLayout = RDLC;
    RDLCLayout = './Report/PensionScheduleM.rdlc';

    dataset
    {
        dataitem("prPeriod Transactions"; "prPeriod Transactions")
        {
            DataItemTableView = WHERE ("Transaction Code" = FILTER ('PENSION' | 'PENSIONCON'));
            RequestFilterFields = "Employee Code", "Payroll Period";
            column(Amount_prPeriodTransactionsR2; "prPeriod Transactions".Amount)
            {
            }
            column(PayrollPeriod_prPeriodTransactionsR2; "prPeriod Transactions"."Payroll Period")
            {
            }
            column(EmployeeCode_prPeriodTransactionsR2; "prPeriod Transactions"."Employee Code")
            {
            }
            column(CompanyPicture; CompanyInfo.Picture)
            {
            }
            column(Name; CompanyInfo.Name)
            {
            }
            column(EmployerCode; CompanyInfo."Giro No.")
            {
            }
            column(EmployerContribution; EmployerContribution)
            {
            }
            column(EmployeeFullName; EmployeeFullName)
            {
            }
            column(EmployeePin; EmployeePin)
            {
            }
            column(Total; Total)
            {
            }
            column(PeriodRange; PeriodRange)
            {
            }
            column(PeriodYear_prPeriodTransactionsR2; "prPeriod Transactions"."Period Year")
            {
            }
            dataitem("HR-Employee"; "HR-Employee")
            {
                DataItemLink = "No." = FIELD ("Employee Code");
                column(PINNo_HREmployeeR2; "HR-Employee"."PIN No.")
                {
                }
                column(PensionHouse_HREmployeeR2; "HR-Employee"."Pension House")
                {
                }
                column(PfaAcctNo; PfaAcctNo)
                {
                }
                column(PfaAcctName; PfaAcctName)
                {
                }
                column(PfaRecievingBank; PfaRecievingBank)
                {
                }
                column(PensionHouseFilter; PensionHouseFilter)
                {
                }
                dataitem("prInstitutional Membership"; "prInstitutional Membership")
                {
                    DataItemLink = "Institution No" = FIELD ("Pension House");
                    DataItemTableView = WHERE ("Group No" = FILTER ('PENSION'));
                    RequestFilterFields = "Institution No";
                    column(PFABankAccountName_prInstitutionalMembershipR2; "prInstitutional Membership"."PFA Bank Account Name")
                    {
                    }
                    column(RecievingBank_prInstitutionalMembershipR2; "prInstitutional Membership"."Receiving Bank")
                    {
                    }
                    column(PFAAccountNo_prInstitutionalMembershipR2; "prInstitutional Membership"."PFA Account No.")
                    {
                    }
                    column(pfacode_prInstitutionalMembershipR2; "prInstitutional Membership"."pfa code")
                    {
                    }
                    column(InstitutionNo_prInstitutionalMembershipR2; "prInstitutional Membership"."Institution No")
                    {
                    }
                }

                trigger OnAfterGetRecord()
                begin
                    //PensionHouse.RESET;
                    //PensionHouse.SETRANGE(PensionHouse."Institution No","HR-Employee R2"."Pension House");
                    //IF PensionHouse.FIND('-') THEN BEGIN
                    //IF PensionHouse.GET("HR-Employee R2"."Pension House") THEN BEGIN
                    //"HR-Employee R2".SETRANGE("HR-Employee R2"."Pension House",PensionHouse."Institution No");
                    //PensionHouse.SETRANGE(PensionHouse."Institution No","HR-Employee R2"."Pension House");
                    //IF PensionHouse.FIND('-') THEN BEGIN

                    /*PensionHouseFilter := "HR-Employee R2".GETFILTER("HR-Employee R2"."Pension House");
                    PensionHouse.SETRANGE(PensionHouse."Institution No",PensionHouseFilter);
                    IF PensionHouse.FIND('-') THEN BEGIN
                    PfaAcctNo := PensionHouse."PFA Account No.";
                    PfaAcctName := PensionHouse."PFA Bank Account Name";
                    PfaRecievingBank := PensionHouse."Recieving Bank";
                    END;
                    //END;
                       */

                end;

                trigger OnPreDataItem()
                begin
                    /*PensionHouseFilter := "HR-Employee R2".GETFILTER("HR-Employee R2"."Pension House");
                    PensionHouse.SETRANGE(PensionHouse."Institution No",PensionHouseFilter);
                    IF PensionHouse.FIND('-') THEN BEGIN
                    PfaAcctNo := PensionHouse."PFA Account No.";
                    PfaAcctName := PensionHouse."PFA Bank Account Name";
                    PfaRecievingBank := PensionHouse."Recieving Bank";
                    END;
                    //END;
                     */

                end;
            }

            trigger OnAfterGetRecord()
            begin
                CompanyInfo.Get;
                CompanyInfo.CalcFields(Picture);

                if HrRec.Get("Employee Code") then begin
                    EmployeeFullName := HrRec."First Name" + ' ' + HrRec."Middle Name" + ' ' + HrRec."Last Name";
                end;

                EmployerDeduction.Reset;
                EmployerDeduction.SetRange(EmployerDeduction."Employee Code", "Employee Code");
                EmployerDeduction.SetRange(EmployerDeduction."Payroll Period", "Payroll Period");
                EmployerDeduction.SetRange(EmployerDeduction."Transaction Code", 'PENSION', 'PENSIONCON');
                if EmployerDeduction.Find('-') then begin
                    EmployerContribution := EmployerDeduction.Amount;
                end;


                /*HrRec.RESET;
                HrRec.SETRANGE(HrRec."No.","Employee Code");
                IF HrRec.FIND('-') THEN BEGIN
                EmployeePin := HrRec."PIN No.";
                END;
                 */

                Total := EmployerContribution + "prPeriod Transactions".Amount;
                PeriodRange := "prPeriod Transactions".GetFilter("Payroll Period");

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
        CompanyInfo: Record "Company Information";
        HrRec: Record "HR-Employee";
        EmployeeFullName: Text;
        EmployerDeduction: Record "prEmployer Deductions";
        PensionHouse: Record "prInstitutional Membership";
        EmployerContribution: Decimal;
        EmployeePin: Code[30];
        PfaAcctNo: Code[11];
        PfaAcctName: Text;
        Total: Decimal;
        PfaRecievingBank: Text;
        PeriodRange: Text;
        PensionHouseFilter: Code[20];
}


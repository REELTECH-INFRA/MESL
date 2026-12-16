report 50023 "Update eloan M"
{
    Caption = 'Update Loan';
    ProcessingOnly = true;

    dataset
    {
        dataitem(eLoan; eLoan)
        {

            trigger OnAfterGetRecord()
            begin
                eLoan.Reset;
                eLoan.SetRange(eLoan."Open(Y/N)", true);
                eLoan.SetRange(eLoan."Suspended(Y/N)", false);
                if eLoan.Find('-') then begin
                    repeat
                        PayrollPeriod.Reset;
                        PayrollPeriod.SetRange(PayrollPeriod.Closed, false);
                        //PayrollPeriod.SETRANGE(PayrollPeriod."Date Opened","eLoan."."Start Payroll period");
                        if PayrollPeriod.Find('-') then begin

                            if eLoan."Start Payroll period" >= PayrollPeriod."Date Opened" then begin



                                EmployeeTrans.Reset;
                                EmployeeTrans.SetCurrentKey(EmployeeTrans."Employee Code", EmployeeTrans."Transaction Code");
                                EmployeeTrans.SetRange(EmployeeTrans."Employee Code", eLoan."Staff No.");
                                EmployeeTrans.SetRange(EmployeeTrans."Transaction Code", 'LOAN');
                                EmployeeTrans.SetRange(EmployeeTrans."Payroll Period", PayrollPeriod."Date Opened");
                                if EmployeeTrans.Find('-') then begin
                                    EmployeeTrans.Amount := eLoan."Monthly Repayment";
                                    EmployeeTrans.Modify;
                                end
                                else
                                    if not EmployeeTrans.Find('-') then begin

                                        EmployeeTrans.Init;
                                        EmployeeTrans."Employee Code" := eLoan."Staff No.";
                                        EmployeeTrans."Transaction Code" := 'LOAN';
                                        EmployeeTrans."Period Month" := PayrollPeriod."Period Month";
                                        EmployeeTrans."Period Year" := PayrollPeriod."Period Year";
                                        EmployeeTrans."Transaction Name" := 'LOAN';
                                        EmployeeTrans.Amount := eLoan."Monthly Repayment";
                                        EmployeeTrans."Loan Number" := eLoan."Loan ID";
                                        EmployeeTrans."Payroll Period" := PayrollPeriod."Date Opened";
                                        EmployeeTrans.Insert;
                                    end
                            end
                        end
                    until eLoan.Next = 0;
                    //END;
                    //END;
                end;
            end;

            trigger OnPostDataItem()
            begin
                Message('Update Completed');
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
        PayrollPeriod: Record "prPayroll Periods";
        EmployeeTrans: Record "prEmployee Transactions";
}


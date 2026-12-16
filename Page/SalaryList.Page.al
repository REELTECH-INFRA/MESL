page 50023 "Salary List"
{
    CardPageID = "prHeader Salary Card";
    PageType = List;
    PromotedActionCategories = 'New,Process,Reports,Approval,Budgetary Control,Cancellation,Navigate,Category8_caption,Category9_caption,Category10_caption';
    SourceTable = "HR-Employee";
    SourceTableView = WHERE(Status = FILTER(Active),
                            "Payroll Type" = CONST(General));
    ApplicationArea = All;

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("No."; Rec."No.")
                {
                }
                field("First Name"; Rec."First Name")
                {
                }
                field("Middle Name"; Rec."Middle Name")
                {
                }
                field("Last Name"; Rec."Last Name")
                {
                }
                field("Job Title"; Rec."Job Title")
                {
                }
                field("Date Of Join"; Rec."Date Of Join")
                {
                }
                field("Basic Pay"; Rec."Basic Pay")
                {
                }
                field("Net Pay"; Rec."Net Pay")
                {
                }
            }
        }
    }

    actions
    {
        area(reporting)
        {
            action("Email Payslips")
            {
                Caption = 'Email Payslips';
                Image = "Report";
                RunObject = Report "Email Payslips PDF";
                Visible = false;
            }
            action("Employee List")
            {
                Caption = 'Employee List';
                Image = "Report";
                Visible = false;
            }
            action("Payroll Summary")
            {
                Image = "Report";
                Promoted = true;
                PromotedCategory = "Report";
                RunObject = Report "prPayrollSummary List";
            }
            action("Transactions - Summary")
            {
                Caption = 'Transactions - Summary';
                Image = "Report";
                RunObject = Report "Transactions Summary";
            }
            action("Transactions - Detailed")
            {
                Caption = 'Transactions - Detailed';
                Image = "Report";
                RunObject = Report "Transactions - Detailed";
            }
            action("Employee Earnings Summary")
            {
                Caption = 'Employee Earnings Summary';
                Image = "Report";
                Visible = false;
            }
            action("Pension Advice Summary")
            {
                Caption = 'Pension Advice Summary';
                Image = "Report";
                RunObject = Report "Pension Advice Summary";
            }
            action("NISTF Schedule")
            {
                Caption = 'NISTF Schedule';
                Image = "Report";
                RunObject = Report "NISTF Schedule";
            }
            action("NHF Schedule")
            {
                Caption = 'NHF Schedule';
                Image = "Report";
                RunObject = Report "NHF Schedule";
            }
            action("PAYE Schedule")
            {
                Caption = 'PAYE Schedule';
                Image = "Report";
                RunObject = Report "prPaye Schedule";
            }
            action("Bank Advise Summary")
            {
                Caption = 'Bank Advise Summary';
                Image = "Report";
                RunObject = Report "Bank Advise Summary";
                Visible = false;
            }
            action("Deductions to Organizations")
            {
                Caption = 'Deductions to Organizations';
                Image = "Report";
                RunObject = Report "Deductions to Organizations";
            }
            action("Pension Schedule")
            {
                Caption = 'Pension Schedule';
                Image = "Report";
                Promoted = true;
                PromotedCategory = "Report";
                RunObject = Report "Pension Schedule M";
            }
            action("Net Pay Report")
            {
                Caption = 'Net Pay';
                Image = "Report";
                //The property 'PromotedCategory' can only be set if the property 'Promoted' is set to 'true'
                //PromotedCategory = "Report";
                RunObject = Report "Net Pay M";
            }
            action("Annual GPay with PAYE")
            {
                Caption = 'Annual GPay with PAYE';
                Image = "Report";
                //The property 'PromotedCategory' can only be set if the property 'Promoted' is set to 'true'
                //PromotedCategory = "Report";
                RunObject = Report "Annual Gpay and PAYE M";
            }
            action("Journal Transfer")
            {
                Caption = 'Journal Transfer';
                Image = TransferToGeneralJournal;
                RunObject = Report "prPJournalTransfer per";
            }
        }
        area(navigation)
        {
            group("Other Info")
            {
                Caption = 'Other Info';
                Visible = false;
                action("Cost Centers")
                {
                    Caption = 'Cost Centers';
                    Image = Dimensions;
                    // RunPageLink = Field1 = FIELD ("No.");
                    Visible = false;
                }
                separator(Action1000000017)
                {
                }
                action("Banking Details")
                {
                    Caption = 'Banking Details';
                    Image = BankAccount;
                    // RunPageLink = Field1 = FIELD ("No.");
                    Visible = false;
                }
                separator(Action1000000015)
                {
                }
                action("Pension Details")
                {
                    Caption = 'Pension Details';
                    Image = PlanningWorksheet;
                    // RunPageLink = Field1 = FIELD ("No.");
                }
            }
            group(Transactions)
            {
                Caption = 'Transactions';
                action("Payroll Transactions")
                {
                    Caption = 'Payroll Transactions';
                    Image = Trace;
                    Promoted = true;
                    PromotedCategory = Category7;
                    RunObject = Page "prList Transactions";
                    RunPageLink = "Employee Code" = FIELD("No.");
                }
                separator(Action1000000011)
                {
                }
                separator(Action1000000009)
                {
                }
                separator(Action1000000007)
                {
                }
                separator(Action1000000005)
                {
                }
            }
        }
        area(processing)
        {
            action("View Payslip")
            {
                Caption = 'View Payslip';
                Image = Payment;
                Promoted = true;
                PromotedCategory = Process;

                trigger OnAction()
                begin
                    objPeriod.Reset;
                    objPeriod.SetRange(objPeriod.Closed, false);
                    if objPeriod.Find('-') then  //semicolon removed by deji 25/02/2022
                        SelectedPeriod := objPeriod."Date Opened";

                    HrEmployee.Reset;
                    HrEmployee.SetRange(HrEmployee."No.", Rec."No.");
                    HrEmployee.SetRange(HrEmployee."Current Month Filter", SelectedPeriod);
                    REPORT.Run(50019, true, false, HrEmployee);
                end;
            }
            action("View Payslip Non Taxable")
            {
                Caption = 'View Payslip Non Taxable';
                Image = Payment;
                Promoted = true;
                PromotedCategory = Process;
                Visible = false;

                trigger OnAction()
                begin

                    objPeriod.Reset;
                    objPeriod.SetRange(objPeriod.Closed, false);
                    if objPeriod.Find('-') then //semicolon removed by deji 25/02/2022
                        SelectedPeriod := objPeriod."Date Opened";

                    //CLEAR(objOcx);
                    //objOcx.fnMandatoryProcesses;

                    //Display payslip report
                    /*
                    SalCard.SETRANGE("Employee Code","No.");
                    SalCard.SETRANGE(SalCard."Period Filter",SelectedPeriod);
                    REPORT.RUN(39005514,TRUE,FALSE,SalCard);
                    */
                    HrEmployee.Reset;
                    HrEmployee.SetRange(HrEmployee."No.", Rec."No.");
                    HrEmployee.SetRange(HrEmployee."Current Month Filter", SelectedPeriod);
                    REPORT.Run(50018, true, false, HrEmployee);

                end;
            }
            action("Process Current")
            {
                Caption = 'Process Current';
                Image = CalculatePlan;
                Promoted = true;
                PromotedCategory = Process;
                Visible = true;

                trigger OnAction()
                begin
                    ContrInfo.Get;
                    VitalInfo.Get('');

                    objPeriod.Reset;
                    objPeriod.SetRange(objPeriod.Closed, false);
                    if objPeriod.Find('-') then;
                    SelectedPeriod := objPeriod."Date Opened";

                    SalCard.Get(Rec."No.");

                    //For Multiple Payroll
                    if ContrInfo."Multiple Payroll" then begin
                        PayrollDefined := '';
                        PayrollType.Reset;
                        PayrollType.SetCurrentKey(EntryNo);
                        if PayrollType.FindFirst then begin
                            NoofRecords := PayrollType.Count;
                            i := 0;
                            repeat
                                i += 1;
                                PayrollDefined := PayrollDefined + '&' + PayrollType."Payroll Code";
                                if i < NoofRecords then
                                    PayrollDefined := PayrollDefined + ','
                            until PayrollType.Next = 0;
                        end;


                        Selection := StrMenu(PayrollDefined, NoofRecords);
                        PayrollType.Reset;
                        PayrollType.SetRange(PayrollType.EntryNo, Selection);
                        if PayrollType.Find('-') then begin
                            PayrollCode := PayrollType."Payroll Code";
                        end;
                    end;
                    //End Multiple Payroll

                    //Delete all Records from the prPeriod Transactions for Reprocessing
                    prPeriodTransactions.Reset;
                    prPeriodTransactions.SetRange(prPeriodTransactions."Employee Code", Rec."No."); //PKK
                    if ContrInfo."Multiple Payroll" then begin
                        //prPeriodTransactions.SETRANGE(prPeriodTransactions."Payroll Code",PayrollCode);
                        //prPeriodTransactions.SETRANGE(prPeriodTransactions."Payroll  Classification",
                        prPeriodTransactions.SetRange(prPeriodTransactions."Payroll Period", SelectedPeriod);
                        if prPeriodTransactions.Find('-') then
                            prPeriodTransactions.DeleteAll;
                    end;
                    //Delete all Records from prEmployer Deductions
                    prEmployerDeductions.Reset;
                    prEmployerDeductions.SetRange(prEmployerDeductions."Employee Code", Rec."No."); //PKK
                    if ContrInfo."Multiple Payroll" then
                        prEmployerDeductions.SetRange(prEmployerDeductions."Payroll Code", PayrollCode);

                    prEmployerDeductions.SetRange(prEmployerDeductions."Payroll Period", SelectedPeriod);
                    if prEmployerDeductions.Find('-') then
                        prEmployerDeductions.DeleteAll;

                    //Use CODEUNIT
                    HrEmployee.Reset;
                    HrEmployee.SetRange(HrEmployee.Status, HrEmployee.Status::Active);
                    //PKK - PROCESS CURRENT ONLY
                    HrEmployee.SetRange(HrEmployee."No.", Rec."No.");
                    //PKK - PROCESS CURRENT ONLY
                    if ContrInfo."Multiple Payroll" then
                        //HrEmployee.SETRANGE(HrEmployee."Payroll Code",PayrollCode);
                        //HrEmployee.SETRANGE(HrEmployee."No.",'CSS0005');
                     if HrEmployee.Find('-') then begin
                            //Progress Window
                            ProgressWindow.Open('Processing Salary for Employee No. #1#######');
                            repeat
                                //Progress Window
                                Sleep(100);
                                //Progress Window
                                //Suspended
                                if not SalCard."Suspend Pay" then begin
                                    ProgressWindow.Update(1, HrEmployee."No." + ':' + HrEmployee."First Name" + ' ' + HrEmployee."Middle Name" + ' ' + HrEmployee."Last Name");
                                    if SalCard.Get(HrEmployee."No.") then
                                        HrEmployee.TestField(HrEmployee."Date Of Join");
                                    //PKK Check NHF Age
                                    if (HrEmployee."Date Of Birth" <> 0D) then begin
                                        if CalcDate(VitalInfo."NHF - Maximum Age", HrEmployee."Date Of Birth") <> HrEmployee."Date Of Birth" then begin
                                            if CalcDate(VitalInfo."NHF - Maximum Age", HrEmployee."Date Of Birth") < Today then
                                                SalCard."Pays NHF" := false;
                                        end;
                                    end;
                                    //PKK Check NHF Age
                                    HrEmployee.TestField(HrEmployee."Date Of Join");
                                    if HrEmployee."Date Of Join" <= SelectedPeriod then
                                        ProcessPayroll.fnProcesspayroll(HrEmployee."No.", HrEmployee."Date Of Join", SalCard."Basic Pay", SalCard."Pays PAYE"
                                            , SalCard."Pays NSSF", SalCard."Pays NHF", SelectedPeriod, SelectedPeriod, '', '',
                                            HrEmployee."Date Of Leaving", true, HrEmployee."Department Code", PayrollCode);
                                end;
                            until HrEmployee.Next = 0;
                            ////Progress Window
                            ProgressWindow.Close;
                        end;
                    //CODEUNIT

                    Commit;

                    /*
                    SalCard.RESET;
                    SalCard.SETRANGE("Employee Code","No.");
                    SalCard.SETRANGE(SalCard."Period Filter",SelectedPeriod);
                    REPORT.RUN(39005514,TRUE,FALSE,SalCard);
                    */
                    HrEmployee.Reset;
                    HrEmployee.SetRange(HrEmployee."No.", Rec."No.");
                    //HrEmployee.SETFILTER(HrEmployee."Payroll Filter Group",CurGroup);  //
                    HrEmployee.SetRange(HrEmployee."Current Month Filter", SelectedPeriod);
                    REPORT.Run(50019, true, false, HrEmployee);

                end;
            }
            action("Process Payroll")
            {
                Caption = 'Process Payroll';
                Image = CalculateCalendar;
                Promoted = true;
                PromotedCategory = Process;
                Visible = true;

                trigger OnAction()
                begin
                    ContrInfo.Get;

                    //Message('Filters used ' + CurGroup);

                    objPeriod.Reset;
                    objPeriod.SetRange(objPeriod.Closed, false);
                    if objPeriod.Find('-') then;
                    SelectedPeriod := objPeriod."Date Opened";

                    //SalCard.GET("No.");

                    //For Multiple Payroll
                    if ContrInfo."Multiple Payroll" then begin
                        PayrollDefined := '';
                        PayrollType.Reset;
                        PayrollType.SetCurrentKey(EntryNo);
                        if PayrollType.FindFirst then begin
                            NoofRecords := PayrollType.Count;
                            i := 0;
                            repeat
                                i += 1;
                                PayrollDefined := PayrollDefined + '&' + PayrollType."Payroll Code";
                                if i < NoofRecords then
                                    PayrollDefined := PayrollDefined + ','
                            until PayrollType.Next = 0;
                        end;


                        Selection := StrMenu(PayrollDefined, NoofRecords);
                        PayrollType.Reset;
                        PayrollType.SetRange(PayrollType.EntryNo, Selection);
                        if PayrollType.Find('-') then begin
                            PayrollCode := PayrollType."Payroll Code";
                        end;
                    end;
                    //End Multiple Payroll

                    //Delete all Records from the prPeriod Transactions for Reprocessing
                    prPeriodTransactions.Reset;
                    if ContrInfo."Multiple Payroll" then
                        //prPeriodTransactions.SETRANGE(prPeriodTransactions."Payroll Code",PayrollCode);
                        prPeriodTransactions.SetRange(prPeriodTransactions."Payroll  Classification", CurGroup);
                    prPeriodTransactions.SetRange(prPeriodTransactions."Payroll Period", SelectedPeriod);
                    if prPeriodTransactions.Find('-') then
                        prPeriodTransactions.DeleteAll;

                    //Delete all Records from prEmployer Deductions
                    prEmployerDeductions.Reset;
                    if ContrInfo."Multiple Payroll" then
                        prEmployerDeductions.SetRange(prEmployerDeductions."Payroll Code", PayrollCode);
                    prEmployerDeductions.SetRange(prEmployerDeductions."Payroll Period", SelectedPeriod);
                    prEmployerDeductions.CalcFields("Payroll Classification");
                    prEmployerDeductions.SetRange(prEmployerDeductions."Payroll Classification", CurGroup);
                    if prEmployerDeductions.Find('-') then
                        prEmployerDeductions.DeleteAll;

                    //UserSetup.GET(USERID); RBS Lateef 12022026
                    //Use CODEUNIT
                    HrEmployee.Reset;
                    HrEmployee.SetRange(HrEmployee.Status, HrEmployee.Status::Active);
                    //HrEmployee.SETFILTER(HrEmployee."Posting Group",CurGroup);  //UserSetup."PayRoll Resp. Cent Filter");
                    HrEmployee.SetFilter(HrEmployee."Payroll Filter Group", CurGroup);
                    //HrEmployee.SETFILTER( HrEmployee."Date Of Join",'<=%1',SelectedPeriod);
                    if ContrInfo."Multiple Payroll" then
                        HrEmployee.SetRange(HrEmployee."Payroll Code", PayrollCode);
                    if HrEmployee.Find('-') then begin
                        //Progress Window
                        ProgressWindow.Open('Processing Salary for Employee No. #1#######');
                        repeat
                            //Progress Window
                            Sleep(100);
                            //Progress Window
                            //Suspended
                            if SalCard.Get(HrEmployee."No.") then begin
                                if not SalCard."Suspend Pay" then begin
                                    HrEmployee.TestField(HrEmployee."Date Of Join");
                                    //PKK Check NHF Age
                                    if (HrEmployee."Date Of Birth" <> 0D) then begin
                                        if CalcDate(VitalInfo."NHF - Maximum Age", HrEmployee."Date Of Birth") <> HrEmployee."Date Of Birth" then begin
                                            if CalcDate(VitalInfo."NHF - Maximum Age", HrEmployee."Date Of Birth") < Today then
                                                SalCard."Pays NHF" := false;
                                        end;
                                    end;
                                    //PKK Check NHF Age
                                    //PKProgressWindow.UPDATE(1,HrEmployee."No."+':'+HrEmployee."First Name"+' '+HrEmployee."Middle Name"+' '+HrEmployee."Last Name");

                                    if SalCard.Get(HrEmployee."No.") then begin
                                        HrEmployee.TestField(HrEmployee."Date Of Join");
                                        ProcessPayroll.fnProcesspayroll(HrEmployee."No.", HrEmployee."Date Of Join", SalCard."Basic Pay", SalCard."Pays PAYE"
                                            , SalCard."Pays NSSF", SalCard."Pays NHF", SelectedPeriod, SelectedPeriod, '', '',
                                            HrEmployee."Date Of Leaving", true, HrEmployee."Department Code", PayrollCode);
                                    end;
                                end;
                            end;

                            ProgressWindow.Update(1, HrEmployee."No." + ':' + HrEmployee."First Name" + ' ' + HrEmployee."Middle Name" + ' ' + HrEmployee."Last Name");

                        until HrEmployee.Next = 0;
                        ////Progress Window
                        ProgressWindow.Close;
                    end;
                    //CODEUNIT

                    Message('Payroll processing completed successfully.');

                    /*
                    SalCard.RESET;
                    SalCard.SETRANGE("Employee Code","No.");
                    SalCard.SETRANGE(SalCard."Period Filter",SelectedPeriod);
                    REPORT.RUN(39005514,TRUE,FALSE,SalCard);
                    */

                end;
            }
            action("Rates & Ceilings")
            {
                Caption = 'Rates & Ceilings';
                Image = "Action";
                Promoted = true;
                PromotedCategory = Process;
                RunObject = Page "prRates & Ceilings";
            }
            action("Email payslip")
            {
                Caption = 'Email payslip';
                Image = Email;
                Promoted = true;
                PromotedCategory = Process;
                RunObject = Report "Send Payslip Emails1";
            }
            action("Email Setup")
            {
                RunObject = Page "Email Setup";
            }
            action("Transfer to Journal")
            {
                Image = Journal;
                Promoted = true;
                PromotedCategory = Process;
                RunObject = Report "prPJournalTransfer perRBSv2";
            }
        }
    }

    trigger OnOpenPage()
    begin
        GetPay;
    end;

    var
        objEmp: Record "HR-Employee";
        SalCard: Record "prSalary Card";
        objPeriod: Record "prPayroll Periods";
        SelectedPeriod: Date;
        PeriodName: Text[30];
        PeriodMonth: Integer;
        PeriodYear: Integer;
        ProcessPayroll: Codeunit prPayrollProcessing;
        HrEmployee: Record "HR-Employee";
        Employee: Record "HR-Employee";
        ProgressWindow: Dialog;
        prPeriodTransactions: Record "prPeriod Transactions";
        prEmployerDeductions: Record "prEmployer Deductions";
        PayrollType: Record "prPayroll Type";
        Selection: Integer;
        PayrollDefined: Text[30];
        PayrollCode: Code[10];
        NoofRecords: Integer;
        i: Integer;
        DepName: Text[200];
        DValues: Record "Dimension Value";
        VitalInfo: Record "prVital Setup Info";
        UserSetupMgt: Codeunit "User Setup Management";
        UserSetup: Record "User Setup";
        Emp: Record "HR-Employee";
        CurGroup: Text[100];
        ContrInfo: Record "Control-Information";

    local procedure FilterPage()
    var
        UserSet: Record "User Setup";
    begin
        /*IF UserSetup."Payroll Substitute" <> '' THEN BEGIN
            IF PayrollUserMgt.GetPayrollFilter <> '' THEN BEGIN
              FILTERGROUP(2);
              SETRANGE("Payroll Filter Group",PayrollUserMgt.GetPayrollFilter,PayrollUserMgt.GetPayrollSubFilter(UserSetup."Payroll Substitute"));
              CurGroup:=GETFILTER("Payroll Filter Group");
              FILTERGROUP(0);
            END;
          END;
        */

    end;

    local procedure FilterPage2()
    var
        UserSet: Record "User Setup";
    begin
        /*IF PayrollUserMgt.GetPayrollFilter <> '' THEN BEGIN
              FILTERGROUP(2);
              SETRANGE("Payroll Filter Group",PayrollUserMgt.GetPayrollFilter);
              CurGroup:=GETFILTER("Payroll Filter Group");
              FILTERGROUP(0);
         END;
         */

    end;

    local procedure SecurityPageFilter()
    begin
        /*Emp.RESET;
        Emp.SETRANGE(Emp."User ID",USERID);
        IF Emp.FINDFIRST THEN BEGIN
         IF Emp.Available= FALSE THEN
            SETFILTER("Payroll Filter Group",'AA')
          ELSE BEGIN
            IF UserSetup.GET(USERID) THEN BEGIN
            Emp.SETRANGE(Emp."User ID",UserSetup."Payroll Substitute");
             IF Emp.FINDFIRST THEN BEGIN
               IF Emp.Available = TRUE THEN
                  FilterPage2
                ELSE
                 FilterPage;
               END;
               END;
            END;
          END;
          */

    end;

    local procedure GetPay()
    begin
        objPeriod.SetRange(Closed, false);
        if objPeriod.FindFirst then
            Rec.SetFilter(Rec."Current Month Filter", Format(objPeriod."Date Opened"));
    end;

    local procedure CalcDaysAbs()
    var
        prPayrollPeriods: Record "prPayroll Periods";
        HREmp: Record "HR-Employee";
        SalCard: Record "prSalary Card";
        TransCode: Record "prTransaction Codes";
        payPeriod: Date;
        prEmployeeTransactions: Record "prEmployee Transactions";
        AbsDays: Decimal;
    begin
        /*prPayrollPeriods.RESET;
        prPayrollPeriods.SETRANGE(prPayrollPeriods.Closed,FALSE);
        IF prPayrollPeriods.FINDFIRST THEN
          payPeriod:=prPayrollPeriods."Date Opened";
        
        IF FORMAT(payPeriod) = '' THEN
          ERROR('No open payroll period');
        
        HREmp.RESET;
        HREmp.SETRANGE(HREmp.Status,HREmp.Status::Active);
        IF HREmp.FINDFIRST THEN BEGIN
         REPEAT
          prEmployeeTransactions.RESET;
          prEmployeeTransactions.SETRANGE(prEmployeeTransactions."Employee Code",HREmp."No.");
          prEmployeeTransactions.SETRANGE(prEmployeeTransactions."Transaction Code",'ABS');
          prEmployeeTransactions.SETRANGE(prEmployeeTransactions."Payroll Period",payPeriod);
          prEmployeeTransactions.DELETEALL;
        
         AbsDays:=0;
         Leaveledger.RESET;
         Leaveledger.SETRANGE("Staff No.",HREmp."No.");
         Leaveledger.SETFILTER("Leave Return Date",'%1..%2',payPeriod,CALCDATE('CM',payPeriod));
         IF Leaveledger.FINDFIRST THEN BEGIN
          REPEAT
           Leaveledger.CALCFIELDS(Leaveledger."Deduct from Days Worked");
           IF Leaveledger."Deduct from Days Worked" THEN
             AbsDays+=Leaveledger."No. of days";
           UNTIL Leaveledger.NEXT = 0;
          END;
        
         IF AbsDays <> 0  THEN BEGIN
          WITH prEmployeeTransactions DO BEGIN
              INIT;
              "Employee Code":= HREmp."No.";
              "Transaction Code":= 'ABS';
              "Transaction Name":= 'absentism';
              "Period Month":= DATE2DMY(payPeriod,2);
              "Period Year":= DATE2DMY(payPeriod,3);
              "Payroll Period":= payPeriod;
              "No of Units":=ABS(AbsDays);
               INSERT;
             END;
          END;
        
        UNTIL HREmp.NEXT = 0;
        MESSAGE('Process completed.');
        END;
        
        */




    end;
}


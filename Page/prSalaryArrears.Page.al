page 50020 "pr Salary Arrears"
{
    PageType = Document;
    SourceTable = "HR-Employee";
    ApplicationArea = All;

    layout
    {
        area(content)
        {
            group(General)
            {
                Caption = 'General';
                field("No."; Rec."No.")
                {
                }
                field("""First Name""+' '+""Middle Name""+' '+""Last Name"""; Rec."First Name" + ' ' + Rec."Middle Name" + ' ' + Rec."Last Name")
                {
                    Caption = 'Name';
                }
                field(StartDate; StartDate)
                {
                    Caption = 'Start Date';

                    // TableRelation = "Table39005506.Field4";
                }
                field(EndDate; EndDate)
                {
                    Caption = 'End Date';

                    // TableRelation = "Table39005506.Field4";
                }
                field(ProcessAll; ProcessAll)
                {
                    Caption = 'All Employees';
                }
            }
            
            // part(Control1; 39005529)
            // {
            // SubPageLink = Field1 = FIELD ("No.");
            // }
        }
    }

    actions
    {
        area(navigation)
        {
            group("Function")
            {
                Caption = 'Function';
                action("Process Arrears")
                {
                    Caption = 'Process Arrears';
                    Image = CalculatePlanChange;
                    Promoted = true;
                    PromotedCategory = Process;

                    trigger OnAction()
                    begin
                        //Get the Salary Arrears code
                        TransCode.SetRange(TransCode."Special Transactions", 6);
                        if TransCode.Find('-') then
                            strTransCode := TransCode."Transaction Code";

                        //Get the open/current period
                        PayPeriod.SetRange(PayPeriod.Closed, false);
                        if PayPeriod.Find('-') then begin
                            PeriodMonth := PayPeriod."Period Month";
                            PeriodYear := PayPeriod."Period Year";
                        end;

                        if ProcessAll then begin
                            HrEmployee.Reset;
                            HrEmployee.SetRange(HrEmployee.Status, HrEmployee.Status::Active);
                            if HrEmployee.Find('-') then begin
                                repeat
                                    //Get the staff current salary
                                    if SalCard.Get(HrEmployee."No.") then begin
                                        CurrBasic := SalCard."Basic Pay";
                                    end;
                                    objOcx.fnSalaryArrears(HrEmployee."No.", strTransCode, CurrBasic, StartDate, EndDate, PayPeriod."Date Opened",
                                    HrEmployee."Date Of Join", HrEmployee."Date Of Leaving");
                                until HrEmployee.Next = 0;
                            end;
                        end else begin
                            //Get the staff current salary
                            if SalCard.Get(Rec."No.") then begin
                                CurrBasic := SalCard."Basic Pay";
                            end;

                            objOcx.fnSalaryArrears(Rec."No.", strTransCode, CurrBasic, StartDate, EndDate, PayPeriod."Date Opened",
                            Rec."Date Of Join", Rec."Date Of Leaving");

                        end;
                    end;
                }
            }
        }
    }

    var
        StartDate: Date;
        EndDate: Date;
        ProcessAll: Boolean;
        HrEmployee: Record "HR-Employee";
        objOcx: Codeunit prPayrollProcessing;
        SalCard: Record "prSalary Card";
        PayPeriod: Record "prPayroll Periods";
        PeriodMonth: Integer;
        PeriodYear: Integer;
        TransCode: Record "prTransaction Codes";
        strTransCode: Text[30];
        strEmpCode: Text[30];
        SalArr: Record "prSalary Arrears";
        strEmpName: Text[50];
        objEmp: Record "HR-Employee";
        CurrBasic: Decimal;
}


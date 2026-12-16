page 50011 "prSalary Info"
{
    PageType = ListPart;
    SourceTable = "prSalary Card";
    ApplicationArea = All;

    layout
    {
        area(content)
        {
            repeater("Payment Info")
            {
                field("Basic Pay"; Rec."Basic Pay")
                {
                }
                field("Pays PAYE"; Rec."Pays PAYE")
                {
                }
                field("Pays NHF"; Rec."Pays NHF")
                {
                }
                field("Rent Relief"; Rec."Rent Relief")
                {
                }
                field("Payment Mode"; Rec."Payment Mode")
                {
                    Visible = false;
                }
                field("Days Worked"; Rec."Days Worked")
                {
                }
                field("Bank Account Number"; Rec."Bank Account Number")
                {
                    Visible = false;
                }
                field("Bank Branch"; Rec."Bank Branch")
                {
                    Visible = false;
                }
                field("Employee's Bank"; Rec."Employee's Bank")
                {
                    Visible = false;
                }
                field("Posting Group"; Rec."Posting Group")
                {
                }
            }
            group("Payment History")
            {
                Visible = true;
                field("Cumm BasicPay"; Rec."Cumm BasicPay")
                {
                }
                field("Cumm GrossPay"; Rec."Cumm GrossPay")
                {
                }
                field("Cumm Allowances"; Rec."Cumm Allowances")
                {
                }
                field("Cumm PAYE"; Rec."Cumm PAYE")
                {
                }
                field("Cumm Deductions"; Rec."Cumm Deductions")
                {
                }
                field("Cumm NetPay"; Rec."Cumm NetPay")
                {
                }
            }
            group("Suspension Of Payment")
            {
                Visible = true;
                field("Suspend Pay"; Rec."Suspend Pay")
                {
                }
                field("Suspension Date"; Rec."Suspension Date")
                {
                }
                field("Suspension Reasons"; Rec."Suspension Reasons")
                {
                }
                field("Suspension End Date"; Rec."Suspension End Date")
                {
                }
            }
        }
    }

    actions
    {
    }

    trigger OnInit()
    begin
        //Get the open period
        objPeriod.Reset;
        objPeriod.SetRange(objPeriod.Closed, false);
        if objPeriod.Find('-') then begin
            CurrentMonth := objPeriod."Date Opened";
            PeriodName := objPeriod."Period Name";
        end;
    end;

    trigger OnOpenPage()
    begin
        Rec."Days Worked" := Salarydays."Working Days"
    end;

    var
        BasicSalary: Decimal;
        Question: Text[200];
        Answer: Boolean;
        objPeriod: Record "prPayroll Periods";
        CurrentMonth: Date;
        PeriodName: Text[30];
        PeriodTrans: Record "prPeriod Transactions";
        Salarydays: Record "prVital Setup Info";
}


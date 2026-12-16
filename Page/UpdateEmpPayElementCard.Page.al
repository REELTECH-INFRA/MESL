page 50001 "Update Emp Pay Element Card"
{
    Caption = 'Update Transaction Element';
    PageType = Card;
    SourceTable = "Prsalary Transactions Update";
    ApplicationArea = All;

    layout
    {
        area(content)
        {
            group(General)
            {
                field("Document No."; Rec."Document No.")
                {
                }
                field("Update All"; Rec."Update All")
                {

                    trigger OnValidate()
                    begin
                        CurrPage.Update;
                    end;
                }
                field("Transaction Code"; Rec."Transaction Code")
                {
                }
                field("Transaction Name"; Rec."Transaction Name")
                {
                    Editable = false;
                }
                field("Transaction Type"; Rec."Transaction Type")
                {
                    Editable = false;
                }
                field(Amount; Rec.Amount)
                {
                }
                field(Formula; Rec.Formula)
                {
                }
                field("Payroll Period"; Rec."Payroll Period")
                {
                    Editable = false;
                }
            }
            part(Control16; "Employee Transactions Lines")
            {
                SubPageLink = "Document No." = FIELD ("Document No.");
                Visible = upAll;
            }
            group(Control12)
            {
                ShowCaption = false;
                field(Updated; Rec.Updated)
                {
                }
                field("Updated By"; Rec."Updated By")
                {
                }
                field("Date Updated"; Rec."Date Updated")
                {
                }
            }
        }
    }

    actions
    {
        area(processing)
        {
            action("Update Transactions")
            {
                Image = UpdateUnitCost;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;

                trigger OnAction()
                begin
                    if Confirm(Text001, false) = false then
                        exit;

                    if Rec."Update All" then begin
                        Employee.SetRange(Employee.Status, Employee.Status::Active);
                        if Employee.FindFirst then begin
                            ProgressWindow.Open('Updating transaction for Employee No. #1#######');
                            Sleep(1000);
                            repeat
                                NotchTrans.Reset;
                                NotchTrans.SetRange(NotchTrans."Salary Grade", Employee."Salary Grade");
                                NotchTrans.SetRange(NotchTrans."Salary Step/Notch", Employee."Salary Notch/Step");
                                NotchTrans.SetRange(NotchTrans."Transaction Code", Rec."Transaction Code");
                                if not NotchTrans.FindFirst then begin
                                    NotchTrans.Init;
                                    NotchTrans."Salary Grade" := Employee."Salary Grade";
                                    NotchTrans."Salary Step/Notch" := Employee."Salary Notch/Step";
                                    NotchTrans."Entry No" := 0;
                                    NotchTrans."Transaction Code" := Rec."Transaction Code";
                                    NotchTrans."Transaction Name" := Rec."Transaction Name";
                                    NotchTrans."Transaction Type" := Rec."Transaction Type";
                                    NotchTrans.Amount := Rec.Amount;
                                    NotchTrans.Formula := Rec.Formula;

                                    NotchTrans.Insert;
                                end;
                                EmpTransactions.Init;
                                EmpTransactions."Payroll Period" := Rec."Payroll Period";
                                EmpTransactions."Employee Code" := Employee."No.";
                                EmpTransactions."Period Month" := Date2DMY(Rec."Payroll Period", 2);
                                EmpTransactions."Period Year" := Date2DMY(Rec."Payroll Period", 3);
                                EmpTransactions.Validate(EmpTransactions."Transaction Code", Rec."Transaction Code");
                                EmpTransactions."Transaction Name" := Rec."Transaction Name";
                                EmpTransactions.Amount := Rec.Amount;
                                EmpTransactions.Insert;

                                ProgressWindow.Update(1, Employee."No." + ':' + Employee."First Name" + ' ' + Employee."Middle Name" + ' ' + Employee."Last Name");

                            until Employee.Next = 0;
                            ////Progress Window
                            ProgressWindow.Close;
                        end;
                    end else
                        if not Rec."Update All" then begin
                            UpdateEmpLines.Reset;
                            UpdateEmpLines.SetRange(UpdateEmpLines."Document No.", Rec."Document No.");
                            if UpdateEmpLines.FindFirst then begin
                                ProgressWindow.Open('Updating transaction for Employee No. #1#######');
                                Sleep(1000);
                                repeat
                                    //ProgressWindow.OPEN('Updating transaction for Employee No. #1#######');
                                    //SLEEP(1000);
                                    if Employee.Get(UpdateEmpLines."Employee No.") then begin
                                        NotchTrans.Reset;
                                        NotchTrans.SetRange(NotchTrans."Salary Grade", Employee."Salary Grade");
                                        NotchTrans.SetRange(NotchTrans."Salary Step/Notch", Employee."Salary Notch/Step");
                                        NotchTrans.SetRange(NotchTrans."Transaction Code", Rec."Transaction Code");
                                        if not NotchTrans.FindFirst then begin
                                            NotchTrans.Init;
                                            NotchTrans."Salary Grade" := Employee."Salary Grade";
                                            NotchTrans."Salary Step/Notch" := Employee."Salary Notch/Step";
                                            NotchTrans."Entry No" := 0;
                                            NotchTrans."Transaction Code" := Rec."Transaction Code";
                                            NotchTrans."Transaction Name" := Rec."Transaction Name";
                                            NotchTrans."Transaction Type" := Rec."Transaction Type";
                                            NotchTrans.Amount := Rec.Amount;
                                            NotchTrans.Formula := Rec.Formula;
                                            NotchTrans.Insert;
                                        end;
                                        EmpTransactions.Init;
                                        EmpTransactions."Payroll Period" := Rec."Payroll Period";
                                        EmpTransactions."Employee Code" := UpdateEmpLines."Employee No.";
                                        EmpTransactions."Period Month" := Date2DMY(Rec."Payroll Period", 2);
                                        EmpTransactions."Period Year" := Date2DMY(Rec."Payroll Period", 3);
                                        EmpTransactions.Validate(EmpTransactions."Transaction Code", Rec."Transaction Code");
                                        EmpTransactions."Transaction Name" := Rec."Transaction Name";
                                        EmpTransactions.Amount := Rec.Amount;
                                        EmpTransactions.Insert;
                                    end;
                                    ProgressWindow.Update(1, Employee."No." + ':' + Employee."First Name" + ' ' + Employee."Middle Name" + ' ' + Employee."Last Name");
                                until UpdateEmpLines.Next = 0;
                                ////Progress Window
                                ProgressWindow.Close;
                            end;
                        end;
                    Rec.Updated := true;
                    Rec."Updated By" := UserId;
                    Rec."Date Updated" := Today;
                    CurrPage.Close;
                    Message('Update completed successfully.');
                end;
            }
        }
    }

    trigger OnAfterGetRecord()
    begin
        if Rec."Update All" then
            upAll := false
        else
            upAll := true;

        if Rec.Updated then
            CurrPage.Editable := false
        else
            CurrPage.Editable := true;
    end;

    trigger OnOpenPage()
    begin
        if Rec."Update All" then
            upAll := false
        else
            upAll := true;

        if Rec.Updated then
            CurrPage.Editable := false
        else
            CurrPage.Editable := true;
    end;

    var
        NotchTransactions: Record "Salary Step/Notch Transactions";
        EmpTransactions: Record "prEmployee Transactions";
        Employee: Record "HR-Employee";
        ProgressWindow: Dialog;
        NotchTrans: Record "Salary Step/Notch Transactions";
        EmpTrans: Record "prEmployee Transactions";
        upAll: Boolean;
        UpdateEmpLines: Record "Update Emp Transaction Lines";
        Text001: Label 'Are you sure you want to update staff payroll transaction element?';
}


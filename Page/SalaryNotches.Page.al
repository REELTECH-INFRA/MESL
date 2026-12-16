page 50021 "Salary Notches"
{
    PageType = List;
    SourceTable = "Salary Notch";
    ApplicationArea = All;

    layout
    {
        area(content)
        {
            repeater(Control1102755000)
            {
                ShowCaption = false;
                field("Salary Notch"; Rec."Salary Notch")
                {
                }
                field(Description; Rec.Description)
                {
                }
                field("Basic  Pay"; Rec."Basic  Pay")
                {
                }
                field("Hourly Rate"; Rec."Hourly Rate")
                {
                }
                field("Salary Grade"; Rec."Salary Grade")
                {
                }
                field("Annual Salary Amount"; Rec."Annual Salary Amount")
                {
                }
            }
        }
    }

    actions
    {
        area(navigation)
        {
            group(Notch)
            {
                Caption = 'Notch';
                action(Transactions)
                {
                    Caption = 'Transactions';
                    Image = Trace;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;
                    RunObject = Page "Salary Step/Notch Transactions";
                    RunPageLink = "Salary Grade" = FIELD ("Salary Grade"),
                                  "Salary Step/Notch" = FIELD ("Salary Notch");
                }
                separator(Action1102755015)
                {
                }
                action("Update All Employees Transactions")
                {
                    Caption = 'Update All Employees Transactions';
                    Image = UpdateDescription;
                    Promoted = true;
                    PromotedCategory = Process;

                    trigger OnAction()
                    begin
                        //IF CONFIRM('Are you sure you want to update all employees in this salary step/notch with the changes?',FALSE) = FALSE THEN
                        //EXIT;

                        Employee.Reset;
                        Employee.SetRange("Salary Grade1", Rec."Salary Grade");
                        //Employee.SETRANGE(Employee."Salary Notch/Step","Salary Notch");
                        if Employee.Find('-') then begin

                            repeat

                                Employee.Validate(Employee."Salary Notch/Step");
                                Employee.Modify;

                            until Employee.Next = 0;
                            Message('Update completed successfully.');
                        end;
                    end;
                }
            }
        }
    }

    var
        Employee: Record "HR-Employee";
}


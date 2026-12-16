page 50003 "Update Payroll Trans Card"
{
    PageType = Card;
    SourceTable = "Update Payroll Trans";
    ApplicationArea = All;

    layout
    {
        area(content)
        {
            group(General)
            {
                field("No."; Rec."No.")
                {
                }
                field("All Employees"; Rec."All Employees")
                {

                    trigger OnValidate()
                    begin
                        if Rec."All Employees" then
                            Visible := false
                        //ELSE
                        //Visible := TRUE;
                    end;
                }
                field("Job ID"; Rec."Job ID")
                {
                    Visible = Visible;
                }
                field("Job Decription"; Rec."Job Decription")
                {
                    Visible = Visible;
                }
                field(Approved; Rec.Approved)
                {
                }
                field("Transaction ID"; Rec."Transaction ID")
                {
                }
                field("Transaction Name"; Rec."Transaction Name")
                {
                }
                field("Employees Updated"; Rec."Employees Updated")
                {
                }
            }
        }
    }

    actions
    {
    }

    trigger OnOpenPage()
    begin
        Visible := true;
    end;

    var
        Visible: Boolean;
}


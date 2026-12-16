page 50034 "Employee List Inactive"
{
    Caption = 'HR Employee List';
    CardPageID = "Employee Card.";
    DeleteAllowed = false;
    PageType = List;
    PromotedActionCategories = 'New,Process,Report,Employee';
    SourceTable = "HR-Employee";
    SourceTableView = WHERE (Status = CONST (Inactive));
    ApplicationArea = All;

    layout
    {
        area(content)
        {
            repeater(Control1102755000)
            {
                Editable = false;
                ShowCaption = false;
                field("No."; Rec."No.")
                {
                    StyleExpr = TRUE;
                }
                field(FullName; Rec.FullName)
                {
                    Caption = 'Full Name';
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
                    Enabled = false;
                }
                field("Location/Division Code"; Rec."Location/Division Code")
                {
                }
                field("Department Code"; Rec."Department Code")
                {
                }
                field("Department Name"; Rec."Department Name")
                {
                    Visible = false;
                }
                field("Date Of Join"; Rec."Date Of Join")
                {
                }
                field(DService; DService)
                {
                    Caption = 'Length of Service';
                }
                field("Residential Address"; Rec."Residential Address")
                {
                    Importance = Additional;
                    Visible = false;
                }
                field(City; Rec.City)
                {
                    Importance = Additional;
                    Visible = false;
                }
                field("Post Code"; Rec."Post Code")
                {
                    Importance = Additional;
                    Visible = false;
                }
                field(County; Rec.County)
                {
                    Importance = Additional;
                    Visible = false;
                }
                field("Home Phone Number"; Rec."Home Phone Number")
                {
                    Importance = Additional;
                    Visible = false;
                }
                field("Cellular Phone Number"; Rec."Cellular Phone Number")
                {
                    Importance = Additional;
                    Visible = false;
                }
                field("Work Phone Number"; Rec."Work Phone Number")
                {
                    Importance = Additional;
                    Visible = false;
                }
                field("Salary Grade"; Rec."Salary Grade")
                {
                }
                field("Salary Notch/Step"; Rec."Salary Notch/Step")
                {
                }
                field("Ext."; Rec."Ext.")
                {
                    Importance = Additional;
                    Visible = false;
                }
                field("E-Mail"; Rec."E-Mail")
                {
                    Importance = Additional;
                    Visible = false;
                }
                field(Picture; Rec.Picture)
                {
                    Importance = Additional;
                    Visible = false;
                }
                field("ID Number"; Rec."ID Number")
                {
                    Importance = Additional;
                    Visible = false;
                }
                field("Union Code"; Rec."Union Code")
                {
                    Importance = Additional;
                    Visible = false;
                }
                field("UIF Number"; Rec."UIF Number")
                {
                    Importance = Additional;
                    Visible = false;
                }
                field(Gender; Rec.Gender)
                {
                    Importance = Additional;
                    Visible = false;
                }
            }
        }
        area(factboxes)
        {
            part(Control1102755002; "HR Employees Factbox.")
            {
                SubPageLink = "No." = FIELD ("No.");
            }
            systempart(Control9; Links)
            {
                Visible = true;
            }
            systempart(Control7; Notes)
            {
                Visible = true;
            }
            systempart(Control1102755003; Outlook)
            {
            }
        }
    }

    actions
    {
        area(creation)
        {
            action("Reactivate Employee")
            {
                Caption = 'Reactivate Employee';
                Image = Employee;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;

                trigger OnAction()
                begin

                    if UserSetup.Get(UserId) then
                        UserSetup.TestField(UserSetup."Reactivate Employee", true);

                    if not Confirm('Are you sure that you want to Reactivate this employee?', false) then
                        exit;

                    HREmp.Get(Rec."No.");
                    HREmp.Validate(Status, HREmp.Status::Active);
                    HREmp.Modify;
                end;
            }
        }
    }

    trigger OnAfterGetRecord()
    begin
        /*DService:='';
        //Recalculate Important Dates
          IF ("Date Of Leaving the Company" = 0D) THEN BEGIN
            IF  ("Date Of Joining the Company" <> 0D) THEN
            DService:= Dates.DetermineAge("Date Of Joining the Company",TODAY);
            //MODIFY;
          END ELSE BEGIN
        
            IF  ("Date Of Joining the Company" <> 0D) THEN
            DService:= Dates.DetermineAge("Date Of Joining the Company","Date Of Leaving the Company");
          END;
        */

    end;

    var
        HREmp: Record "HR-Employee";
        EmployeeFullName: Text;
        DService: Text[100];
        Dates: Codeunit "HR Dates.";
        UserSetup: Record "User Setup";
}


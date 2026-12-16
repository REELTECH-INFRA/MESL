page 50027 "HR Employees Factbox."
{
    PageType = CardPart;
    SourceTable = "HR-Employee";
    ApplicationArea = All;

    layout
    {
        area(content)
        {
            group("General Details")
            {
                field("No."; Rec."No.")
                {
                }
                field("First Name"; Rec."First Name")
                {
                }
                field("Last Name"; Rec."Last Name")
                {
                }
                field("Department Name"; Rec."Department Name")
                {
                }
                field("Branch Name"; Rec."Branch Name")
                {
                }
            }
            group("Communication Details")
            {
                field("Company E-Mail"; Rec."Company E-Mail")
                {
                    ExtendedDatatype = EMail;
                }
                field("Work Phone Number"; Rec."Work Phone Number")
                {
                }
            }
        }
    }

    actions
    {
    }

    trigger OnAfterGetRecord()
    begin
        /*IF "No." <> '' THEN BEGIN
          CALCFIELDS("Allocated Leave Days");
        CALCFIELDS("Total Leave Taken");
        "Total (Leave Days)" := "Allocated Leave Days";
        //SUM UP LEAVE LEDGER ENTRIES
        "Leave Balance" := "Total (Leave Days)" - "Total Leave Taken";
        //TotalDaysVal := Rec."Total Leave Taken";
        
        END;
        */

    end;

    trigger OnOpenPage()
    begin
        /*IF "No." <> '' THEN BEGIN
          CALCFIELDS("Allocated Leave Days");
        CALCFIELDS("Total Leave Taken");
        "Total (Leave Days)" := "Allocated Leave Days"+"Brought Forward";
        //SUM UP LEAVE LEDGER ENTRIES
        "Leave Balance" := "Total (Leave Days)" - "Total Leave Taken";
        //TotalDaysVal := Rec."Total Leave Taken";
        
        END;
        */

    end;

    var
        PersonalDetails: Label 'Personal Details';
        BankDetails: Label 'Bank Details';
        JobDetails: Label 'Job Details';
        LeaveDetails: Label 'Leave Details';
}


page 50019 "Salary Grades List"
{
    CardPageID = "Salary Grades";
    Editable = false;
    PageType = List;
    SourceTable = "Salary Grades";
    ApplicationArea = All;

    layout
    {
        area(content)
        {
            repeater(Control1102756000)
            {
                ShowCaption = false;
                field("Salary Grade"; Rec."Salary Grade")
                {
                }
                field(Description; Rec.Description)
                {
                }
                field("Salary Amount"; Rec."Salary Amount")
                {
                    Visible = false;
                }
            }
        }
    }

    actions
    {
    }

    trigger OnOpenPage()
    begin
        FilterPage2;
    end;

    var
        UserSetupMgt: Codeunit "User Setup Management";
        UserSetup: Record "User Setup";
        CurGroup: Text[100];

    local procedure FilterPage2()
    var
        UserSet: Record "User Setup";
    begin
    end;
}


page 50030 "Employee Card."
{
    // DOL001: 17/12/15 Add TermsOfEmployment field relation from HR lookup values
    // DOL002: 27/12/15 add IsBonded, Bond end date fields
    DeleteAllowed = false;
    PageType = Card;
    PromotedActionCategories = 'New,Process,Report,Print,Functions,Employee,Attachments';
    SourceTable = "HR-Employee";
    ApplicationArea = All;

    layout
    {
        area(content)
        {
            group("General Details")
            {
                Caption = 'General Details';
                field("No."; Rec."No.")
                {
                    AssistEdit = true;
                    Editable = true;
                    Importance = Promoted;
                    trigger OnAssistEdit()
                    begin
                        // IF AssistEdit() THEN
                        CurrPage.Update;
                    end;
                }
                field(Title; Rec.Title)
                {
                }
                field("First Name"; Rec."First Name")
                {
                    Importance = Promoted;
                }
                field("Middle Name"; Rec."Middle Name")
                {
                    Importance = Promoted;
                }
                field("Last Name"; Rec."Last Name")
                {
                    Importance = Promoted;
                }
                field("ID Number"; Rec."ID Number")
                {
                    Importance = Promoted;
                }
                field(Citizenship; Rec.Citizenship)
                {
                }
                field("Citizenship Text"; "Citizenship Text")
                {
                    Caption = 'Country / Region Code';
                    Editable = false;
                    Visible = false;
                }
                field("Residential Address"; Rec."Residential Address")
                {
                    Caption = 'Residential Address (Street No.)';
                }
                field(City; Rec.City)
                {
                    Caption = 'Residential Address (District)';
                }
                field("Country Code"; Rec."Country Code")
                {
                    Caption = 'Country';
                }
                field("Postal Address"; Rec."Postal Address")
                {
                }
                field("Location/Division Code"; Rec."Location/Division Code")
                {
                }
                field("Department Code"; Rec."Department Code")
                {
                    Caption = 'Department';
                    ShowCaption = true;
                    Visible = true;
                }
                field(Picture; Rec.Picture)
                {
                }
                field("Last Date Modified"; Rec."Last Date Modified")
                {
                }
                field("User ID"; Rec."User ID")
                {
                    Importance = Promoted;
                    trigger OnValidate()
                    begin
                        SupervisorNames := GetSupervisor(Rec."User ID");
                    end;
                }
                field(Status; Rec.Status)
                {
                    Caption = 'Employee Status';
                    Importance = Promoted;
                    Style = Attention;
                    StyleExpr = TRUE;
                }
                field("Reactivated Date"; Rec."Reactivated Date")
                {
                }
                field("Reactivated Time"; Rec."Reactivated Time")
                {
                }
                field("Reactivated By"; Rec."Reactivated By")
                {
                }
                field("Deactivated Date"; Rec."Deactivated Date")
                {
                }
                field("Deactivated Time"; Rec."Deactivated Time")
                {
                }
                field("Deativated By"; Rec."Deativated By")
                {
                }
            }
            group("Communication Details")
            {
                Caption = 'Communication Details';
                field("Cellular Phone Number"; Rec."Cellular Phone Number")
                {
                    ExtendedDatatype = PhoneNo;
                    Importance = Promoted;
                }
                field("Home Phone Number"; Rec."Home Phone Number")
                {
                    ExtendedDatatype = PhoneNo;
                    Importance = Promoted;
                }
                field("Fax Number"; Rec."Fax Number")
                {
                    ExtendedDatatype = PhoneNo;
                    Importance = Promoted;
                    Visible = false;
                }
                field("Work Phone Number"; Rec."Work Phone Number")
                {
                    ExtendedDatatype = PhoneNo;
                }
                field("Ext."; Rec."Ext.")
                {
                    ExtendedDatatype = PhoneNo;
                    Visible = false;
                }
                field("Company E-Mail"; Rec."Company E-Mail")
                {
                    ExtendedDatatype = EMail;
                    Importance = Promoted;
                }
                field("E-Mail"; Rec."E-Mail")
                {
                    Caption = 'Private E-Mail';
                    ExtendedDatatype = EMail;
                }
            }
            group("Personal Details")
            {
                Caption = 'Personal Details';
                field(Gender; Rec.Gender)
                {
                    Importance = Promoted;
                }
                field("Marital Status"; Rec."Marital Status")
                {
                    Importance = Promoted;
                }
                field(Religion; Rec.Religion)
                {
                    Importance = Promoted;
                }
                field(Disabled; Rec.Disabled)
                {
                }
                field("Health Assesment Date"; Rec."Health Assesment Date")
                {
                }
                field("Medical Scheme No."; Rec."Medical Scheme No.")
                {
                    Editable = false;
                }
                field("Medical Scheme Name"; Rec."Medical Scheme Name")
                {
                }
                field("Number Of Dependants"; Rec."Number Of Dependants")
                {
                    Caption = 'No. of Dependants';
                    Editable = false;
                }
                field("Wedding Anniversary"; Rec."Wedding Anniversary")
                {
                    Visible = false;
                }
            }
            group("Important Dates")
            {
                Caption = 'Important Dates';
                field("Date Of Birth"; Rec."Date Of Birth")
                {
                    Caption = 'Date of Birth';
                    Importance = Promoted;
                    trigger OnValidate()
                    begin
                        if Rec."Date Of Birth" >= Today then begin
                            Error('Invalid Entry');
                        end;
                        DAge := Dates.DetermineAge(Rec."Date Of Birth", Today);
                    end;
                }
                field(DAge; DAge)
                {
                    Caption = 'Age';
                    Editable = false;
                    Enabled = false;
                    Importance = Promoted;
                }
                field("Date Of Join"; Rec."Date Of Join")
                {
                    Caption = 'Date of Joining the Company';
                    Importance = Promoted;
                    Visible = true;
                    trigger OnValidate()
                    begin
                        if Rec."Date Of Join" > Today then
                            DService := ''
                        else
                            DService := Dates.DetermineAge(Rec."Date Of Join", Today);
                    end;
                }
                field("End Of Probation Date"; Rec."End Of Probation Date")
                {
                    Caption = 'End of Probation Date';
                }
                field(DService; DService)
                {
                    Caption = 'Length of Service';
                    Editable = false;
                    Enabled = false;
                }
                field("Retirement date"; Rec."Retirement date")
                {
                    trigger OnValidate()
                    begin
                        //      Dretire:=Dates.DetermineAge("Retirement date",TODAY);
                    end;
                }
                field(Dretire; Dretire)
                {
                    Caption = 'Days to Retire';
                    Editable = false;
                }
                field(DMedical; DMedical)
                {
                    Caption = 'Time On Medical Scheme';
                    Editable = false;
                    Enabled = false;
                    Visible = true;
                }
            }
            group("Job Details")
            {
                Caption = 'Job Details';
                field("Job Title"; Rec."Job Title")
                {
                    Editable = false;
                    Importance = Promoted;
                }
                field("Salary Grade"; Rec."Salary Grade")
                {
                    DrillDown = false;
                    Importance = Promoted;
                    Lookup = false;
                }
                field("Salary Grade1"; Rec."Salary Grade1")
                {
                    Caption = 'Location';
                }
                field("Salary Notch/Step"; Rec."Salary Notch/Step")
                {
                }
                field("Shortcut Dimension 4 Code"; Rec."Shortcut Dimension 4 Code")
                {
                    Visible = false;
                }
                field("Posting Group"; Rec."Posting Group")
                {
                    Visible = true;
                }
            }
            group("Contract Details")
            {
                Caption = 'Contract Details';
                field("Contract Type"; Rec."Contract Type")
                {
                    Caption = 'Contract Type';
                }
                field("Contract End Date"; Rec."Contract End Date")
                {
                    Editable = true;
                    Importance = Promoted;
                }
                field("Notice Period"; Rec."Notice Period")
                {
                }
                field("Full / Part Time"; Rec."Full / Part Time")
                {
                    Importance = Promoted;
                }
                field("New Payroll Posting Group"; Rec."New Payroll Posting Group")
                {
                }
            }
            group("Social Security Details")
            {
                Caption = 'Social Security Details';
                field("Pension House"; Rec."Pension House")
                {
                }
                field("PIN No."; Rec."PIN No.")
                {
                    Caption = 'Pension No.';
                    Importance = Promoted;
                }
                field("NSSF No."; Rec."NSSF No.")
                {
                    Caption = 'Social Security No.';
                    Importance = Promoted;
                }
                field("Tax ID No."; Rec."Tax ID No.")
                {
                }
                field("NHIF No."; Rec."NHIF No.")
                {
                    Caption = 'Health Insurance No.';
                    Importance = Promoted;
                }
            }
        }
        area(factboxes)
        {
            part(Control35; "HR Employees Factbox.")
            {
                SubPageLink = "No." = FIELD("No.");
            }
        }
    }

    actions
    {
        area(navigation)
        {
            group("&Print")
            {
                Caption = '&Print';
                Visible = false;
                action("Personal Information File")
                {
                    Caption = 'Personal Information File';
                    Image = PrintReport;
                    Promoted = true;
                    PromotedCategory = Category4;
                    trigger OnAction()
                    begin
                        HREmp.Reset;
                        HREmp.SetRange(HREmp."No.", Rec."No.");
                        if HREmp.Find('-') then
                            REPORT.Run(50013, true, true, HREmp);
                    end;
                }
                action("Misc. Article Info")
                {
                    Caption = 'Misc. Article Info';
                    Image = PrintReport;
                    Promoted = false;
                    //The property 'PromotedCategory' can only be set if the property 'Promoted' is set to 'true'
                    //PromotedCategory = Category4;
                    Visible = false;
                    trigger OnAction()
                    begin
                        Misc.Reset;
                        Misc.SetRange(Misc."Employee No.", Rec."No.");
                        if Misc.Find('-') then
                            REPORT.Run(5202, true, true, Misc);
                    end;
                }
                action("Confidential Info")
                {
                    Caption = 'Confidential Info';
                    Image = PrintReport;
                    Promoted = false;
                    //The property 'PromotedCategory' can only be set if the property 'Promoted' is set to 'true'
                    //PromotedCategory = Category4;
                    Visible = false;
                    trigger OnAction()
                    begin
                        Conf.Reset;
                        Conf.SetRange(Conf."Employee No.", Rec."No.");
                        if Conf.Find('-') then
                            REPORT.Run(5203, true, true, Conf);
                    end;
                }
                action(Label)
                {
                    Caption = 'Label';
                    Image = PrintReport;
                    Promoted = false;
                    //The property 'PromotedCategory' can only be set if the property 'Promoted' is set to 'true'
                    //PromotedCategory = Category4;
                    Visible = false;
                    trigger OnAction()
                    begin
                        HREmp.Reset;
                        HREmp.SetRange(HREmp."No.", Rec."No.");
                        if HREmp.Find('-') then
                            REPORT.Run(5200, true, true, HREmp);
                    end;
                }
                action(Addresses)
                {
                    Caption = 'Addresses';
                    Image = PrintReport;
                    Promoted = false;
                    //The property 'PromotedCategory' can only be set if the property 'Promoted' is set to 'true'
                    //PromotedCategory = Category4;
                    Visible = false;
                    trigger OnAction()
                    begin
                        HREmp.Reset;
                        HREmp.SetRange(HREmp."No.", Rec."No.");
                        if HREmp.Find('-') then
                            REPORT.Run(5207, true, true, HREmp);
                    end;
                }
                action("Alt. Addresses")
                {
                    Caption = 'Alt. Addresses';
                    Image = PrintReport;
                    Promoted = false;
                    //The property 'PromotedCategory' can only be set if the property 'Promoted' is set to 'true'
                    //PromotedCategory = Category4;
                    Visible = false;
                    trigger OnAction()
                    begin
                        HREmp.Reset;
                        HREmp.SetRange(HREmp."No.", Rec."No.");
                        if HREmp.Find('-') then
                            REPORT.Run(5213, true, true, HREmp);
                    end;
                }
                action("Phone Nos")
                {
                    Caption = 'Phone Nos';
                    Image = PrintReport;
                    Promoted = false;
                    //The property 'PromotedCategory' can only be set if the property 'Promoted' is set to 'true'
                    //PromotedCategory = Category4;
                    Visible = false;
                    trigger OnAction()
                    begin
                        HREmp.Reset;
                        HREmp.SetRange(HREmp."No.", Rec."No.");
                        if HREmp.Find('-') then
                            REPORT.Run(5210, true, true, HREmp);
                    end;
                }
            }
            group("&Employee")
            {
                Caption = '&Employee';
                action("Co&mments")
                {
                    Caption = 'Co&mments';
                    Image = ViewComments;
                    Promoted = false;
                    //The property 'PromotedCategory' can only be set if the property 'Promoted' is set to 'true'
                    //PromotedCategory = Category6;
                    RunObject = Page "Human Resource Comment Sheet";
                    RunPageLink = "Table Name" = CONST(Employee),
                                  "No." = FIELD("No.");
                    Visible = false;
                }
                action(Qualifications)
                {
                    Caption = 'Qualifications';
                    Image = QualificationOverview;
                    Promoted = true;
                    PromotedCategory = Category6;
                }
                action("Alternative Addresses")
                {
                    Caption = 'Alternative Addresses';
                    Image = AlternativeAddress;
                    Promoted = false;
                    //The property 'PromotedCategory' can only be set if the property 'Promoted' is set to 'true'
                    //PromotedCategory = Category6;
                    RunObject = Page "Alternative Address Card";
                    RunPageLink = "Employee No." = FIELD("No.");
                    Visible = false;
                }
                action("&Confidential Information")
                {
                    Caption = '&Confidential Information';
                    Image = SNInfo;
                    Promoted = false;
                    //The property 'PromotedCategory' can only be set if the property 'Promoted' is set to 'true'
                    //PromotedCategory = Category6;
                    RunObject = Page "Confidential Information";
                    RunPageLink = "Employee No." = FIELD("No.");
                    Visible = false;
                }
                action("Co&nfidential Info. Overview")
                {
                    Caption = 'Co&nfidential Info. Overview';
                    //The property 'PromotedCategory' can only be set if the property 'Promoted' is set to 'true'
                    //PromotedCategory = Category6;
                    RunObject = Page "Confidential Info. Overview";
                    Visible = false;
                }
                action("A&bsences")
                {
                    Caption = 'A&bsences';
                    Image = AbsenceCalendar;
                    Promoted = false;
                    //The property 'PromotedCategory' can only be set if the property 'Promoted' is set to 'true'
                    //PromotedCategory = Category6;
                    RunObject = Page "Employee Absences";
                    RunPageLink = "Employee No." = FIELD("No.");
                    Visible = false;
                }
                action(Dimensions)
                {
                    Caption = 'Dimensions';
                    Image = Dimensions;
                    Promoted = false;
                    //The property 'PromotedCategory' can only be set if the property 'Promoted' is set to 'true'
                    //PromotedCategory = Category6;
                    RunObject = Page "Default Dimensions";
                    RunPageLink = "Table ID" = FILTER(5200),
                                  "No." = FIELD("No.");
                    Visible = false;
                }
            }
        }
    }

    trigger OnAfterGetRecord()
    begin
        //fnMultipleBankAC;
        /*
        IF "No." <> '' THEN BEGIN
          CALCFIELDS("Allocated Leave Days");
        CALCFIELDS("Total Leave Taken");
        "Total (Leave Days)" := "Allocated Leave Days" + "Brought Forward";
        //SUM UP LEAVE LEDGER ENTRIES
        "Leave Balance" := "Total (Leave Days)" - "Total Leave Taken";
        //TotalDaysVal := Rec."Total Leave Taken";
        END;
        */
        if Rec.Status = Rec.Status::Inactive then
            CurrPage.Editable := false;
        //ELSE IF Status = Status::Active THEN
        // CurrPage.EDITABLE := TRUE;
        DAge := '';
        DService := '';
        DPension := '';
        DMedical := '';
        Dretire := '';
        //Recalculate Important Dates
        if (Rec."Date Of Leaving" = 0D) then begin
            if (Rec."Date Of Birth" <> 0D) then
                DAge := Dates.DetermineAge(Rec."Date Of Birth", Today);
            if (Rec."Date Of Join" <> 0D) then
                DService := Dates.DetermineAge(Rec."Date Of Join", Today);
            // IF  (PensionJoin <> 0D) THEN
            // DPension:= Dates.DetermineAge("Pension Scheme Join Date",TODAY);
            // IF  ("Medical Scheme Join Date" <> 0D) THEN
            // DMedical:= Dates.DetermineAge("Medical Scheme Join Date",TODAY);
            //MODIFY;
        end else begin
            if (Rec."Date Of Birth" <> 0D) then
                DAge := Dates.DetermineAge(Rec."Date Of Birth", Rec."Date Of Leaving");
            if (Rec."Date Of Join" <> 0D) then
                DService := Dates.DetermineAge(Rec."Date Of Join", Rec."Date Of Leaving");
            // IF  ("Pension Scheme Join Date" <> 0D) THEN
            // DPension:= Dates.DetermineAge("Pension Scheme Join Date","Date Of Leaving the Company");
            // IF  ("Medical Scheme Join Date" <> 0D) THEN
            // DMedical:= Dates.DetermineAge("Medical Scheme Join Date","Date Of Leaving the Company");
            //MODIFY;
        end;
        //Recalculate Leave Days
        //VALIDATE("Allocated Leave Days");
        SupervisorNames := GetSupervisor(Rec."User ID");
        if Rec."Retirement date" <> 0D then
            Dretire := Dates.DetermineAge(Today, Rec."Retirement date")
    end;

    trigger OnNewRecord(BelowxRec: Boolean)
    begin
        if Confirm('Are you sure that you want to create a new employee?', false) then
            exit
        else
            CurrPage.Close;
    end;

    trigger OnOpenPage()
    begin
        //fnMultipleBankAC;
        if Rec.Status = Rec.Status::Inactive then
            CurrPage.Editable := false;
        //ELSE IF Status = Status::Active THEN
        //CurrPage.EDITABLE := TRUE;
        Rec.SetFilter(Rec."Date Filter", '..%1', Today);
    end;

    trigger OnQueryClosePage(CloseAction: Action): Boolean
    begin
        /*IF "No." <> '' THEN BEGIN
        TESTFIELD ("First Name");
        TESTFIELD ("Last Name");
        TESTFIELD ("ID Number");
        TESTFIELD (Citizenship);
        TESTFIELD ("Global Dimension 1 Code");
        TESTFIELD ("Global Dimension 2 Code");
        TESTFIELD ("Line Maganer ID");
        TESTFIELD ("User ID");
        TESTFIELD (Gender);
        TESTFIELD ("Date Of Birth");
        TESTFIELD ("Date Of Joining the Company");
        TESTFIELD ("Job ID");
        TESTFIELD ("Job Title");
        TESTFIELD ("Notice Period");
        //TESTFIELD ("Notification Period (Days)");
        TESTFIELD(Title);
        TESTFIELD("Employee Classification");
        TESTFIELD("Residential Add (District)");
        TESTFIELD("End Of Probation Date");
        TESTFIELD("Contract Type");
        END;
        */
    end;

    var
        PictureExists: Boolean;
        Text001: Label 'Do you want to replace the existing picture of %1 %2?';
        Text002: Label 'Do you want to delete the picture of %1 %2?';
        Dates: Codeunit "HR Dates.";
        DAge: Text[100];
        DService: Text[100];
        DPension: Text[100];
        DMedical: Text[100];
        D: Date;
        "Filter": Boolean;
        prEmployees: Record "HR-Employee";
        EmailMessage: Codeunit "Email Message";
        HREmp: Record "HR-Employee";
        SupervisorNames: Text[60];
        Misc: Record "Misc. Article Information";
        Conf: Record "Confidential Information";
        objDimVal: Record "Dimension Value";
        "Citizenship Text": Text[200];
        BankEditable: Boolean;
        Dretire: Text[100];


    procedure GetSupervisor(var sUserID: Code[50]) SupervisorName: Text[200]
    var
        UserSetup: Record "User Setup";
    begin
        if sUserID <> '' then begin
            UserSetup.Reset;
            if UserSetup.Get(sUserID) then begin
                SupervisorName := UserSetup."Approver ID";
                if SupervisorName <> '' then begin
                    HREmp.SetRange(HREmp."User ID", SupervisorName);
                    if HREmp.Find('-') then
                        SupervisorName := HREmp.FullName;
                end else begin
                    SupervisorName := '';
                end;
            end else begin
                Error('User' + ' ' + sUserID + ' ' + 'does not exist in the user setup table');
                SupervisorName := '';
            end;
        end;
    end;


    procedure GetSupervisorID(var EmpUserID: Code[50]) SID: Text[200]
    var
        UserSetup: Record "User Setup";
        SupervisorID: Code[20];
    begin
        if EmpUserID <> '' then begin
            SupervisorID := '';
            UserSetup.Reset;
            if UserSetup.Get(EmpUserID) then begin
                SupervisorID := UserSetup."Approver ID";
                if SupervisorID <> '' then begin
                    SID := SupervisorID;
                end else begin
                    SID := '';
                end;
            end else begin
                Error('User' + ' ' + EmpUserID + ' ' + 'does not exist in the user setup table');
            end;
        end;
    end;

    local procedure fnMultipleBankAC()
    begin
        /*IF "Mutliple Bank A/Cs" THEN
        BEGIN
            "Main Bank":='';
            "Branch Bank":='';
            "Bank Account Number":='';
            BankEditable:=FALSE;
        END ELSE
        BEGIN
            BankEditable:=TRUE;
        END;
        */
    end;
}
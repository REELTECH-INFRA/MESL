page 50026 "HR Employee Card."
{
    // DOL001: 17/12/15 Add TermsOfEmployment field relation from HR lookup values
    // DOL002: 27/12/15 add IsBonded, Bond end date fields

    DeleteAllowed = false;
    PageType = Card;
    PromotedActionCategories = 'New,Process,Report,Print,Functions,Employee,Attachments';
    SourceTable = "HR Employees";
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
                    ShowMandatory = true;

                    trigger OnAssistEdit()
                    begin
                        // IF AssistEdit() THEN
                        CurrPage.Update;
                    end;
                }
                field(Title; Rec.Title)
                {
                    ShowMandatory = true;
                }
                field("First Name"; Rec."First Name")
                {
                    Importance = Promoted;
                    ShowMandatory = true;
                }
                field("Middle Name"; Rec."Middle Name")
                {
                    Importance = Promoted;
                    ShowMandatory = false;
                }
                field("Last Name"; Rec."Last Name")
                {
                    Importance = Promoted;
                    ShowMandatory = true;
                }
                field("ID Number"; Rec."ID Number")
                {
                    Importance = Promoted;
                    ShowMandatory = true;
                }
                field("Type of ID"; Rec."Type of ID")
                {
                }
                field(Citizenship; Rec.Citizenship)
                {
                    ShowMandatory = true;
                }
                field("Citizenship Text"; "Citizenship Text")
                {
                    Caption = 'Country / Region Code';
                    Editable = false;
                    Visible = false;
                }
                field("Residential Add (Street No)"; Rec."Residential Add (Street No)")
                {
                    Caption = 'Residential Address (Street No.)';
                }
                field("Residential Add (District)"; Rec."Residential Add (District)")
                {
                    Caption = 'Residential Address (District)';
                    ShowMandatory = true;
                }
                field("Residential Add (City)"; Rec."Residential Add (City)")
                {
                    Caption = 'Residential Address (City)';
                }
                field("Country Code"; Rec."Country Code")
                {
                    Caption = 'Country';
                }
                field("Postal Address"; Rec."Postal Address")
                {
                }
                field("Global Dimension 1 Code"; Rec."Global Dimension 1 Code")
                {
                    Caption = 'Branch';
                    ShowCaption = true;
                    ShowMandatory = true;
                    Visible = true;
                }
                field("Branch Name"; Rec."Branch Name")
                {
                    Editable = false;
                    Visible = true;
                }
                field("Global Dimension 2 Code"; Rec."Global Dimension 2 Code")
                {
                    Caption = 'Department';
                    ShowMandatory = true;
                    Visible = true;
                }
                field("Department Name"; Rec."Department Name")
                {
                    Caption = 'Department Name';
                    Editable = false;
                }
                field("Responsibility Center"; Rec."Responsibility Center")
                {
                    Visible = false;
                }
                field("Line Maganer ID"; Rec."Line Maganer ID")
                {
                    ShowMandatory = true;
                }
                field("Line Manager Name"; Rec."Line Manager Name")
                {
                    Editable = false;
                }
                field(Picture; Rec.Picture)
                {
                }
                field("Last Date Modified"; Rec."Last Date Modified")
                {
                    ShowMandatory = true;
                }
                field("User ID"; Rec."User ID")
                {
                    Importance = Promoted;
                    ShowMandatory = true;

                    trigger OnValidate()
                    begin
                        SupervisorNames := GetSupervisor(Rec."User ID");
                    end;
                }
                field(Status; Rec.Status)
                {
                    Caption = 'Employee Status';
                    Importance = Promoted;
                    ShowMandatory = true;
                    Style = Attention;
                    StyleExpr = TRUE;
                }
            }
            group("Communication Details")
            {
                Caption = 'Communication Details';
                field("Cell Phone Number"; Rec."Cell Phone Number")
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
                    ShowMandatory = true;
                }
                field("Marital Status"; Rec."Marital Status")
                {
                    Importance = Promoted;
                }
                field(Religion; Rec.Religion)
                {
                    Importance = Promoted;
                }
                field("Communicate Birthday"; Rec."Communicate Birthday")
                {
                }
                field(Disabled; Rec.Disabled)
                {
                }
                field("Health Assesment"; Rec."Health Assesment")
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
                field("Medical Scheme Name 2"; Rec."Medical Scheme Name 2")
                {
                    Editable = false;
                }
                field("Medical Sch. Hospital Code"; Rec."Medical Sch. Hospital Code")
                {
                    Editable = false;
                }
                field("Number Of Dependants"; Rec."Number Of Dependants")
                {
                    Caption = 'No. of Dependants';
                    Editable = false;
                }
                field("Hospital Address"; Rec."Hospital Address")
                {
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
                    ShowMandatory = true;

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
                    ShowMandatory = true;
                }
                field("Date Of Joining the Company"; Rec."Date Of Joining the Company")
                {
                    Caption = 'Date of Joining the Company';
                    Importance = Promoted;
                    ShowMandatory = true;
                    Visible = true;

                    trigger OnValidate()
                    begin
                        if Rec."Date Of Joining the Company" > Today then
                            DService := ''
                        else
                            DService := Dates.DetermineAge(Rec."Date Of Joining the Company", Today);
                    end;
                }
                field("End Of Probation Date"; Rec."End Of Probation Date")
                {
                    Caption = 'End of Probation Date';
                    ShowMandatory = true;
                }
                field(DService; DService)
                {
                    Caption = 'Length of Service';
                    Editable = false;
                    Enabled = false;
                    ShowMandatory = true;
                }
                field("Retirement date"; Rec."Retirement date")
                {

                    trigger OnValidate()
                    begin
                        Dretire := Dates.DetermineAge(Rec."Retirement date", Today);
                    end;
                }
                field(Dretire; Dretire)
                {
                    Caption = 'Days to Retire';
                    Editable = false;
                }
                field("Pension Scheme Join Date"; Rec."Pension Scheme Join Date")
                {
                    Visible = true;

                    trigger OnValidate()
                    begin
                        DPension := Dates.DetermineAge(Rec."Pension Scheme Join Date", Today);
                    end;
                }
                field("Medical Scheme Join Date"; Rec."Medical Scheme Join Date")
                {
                    Visible = true;

                    trigger OnValidate()
                    begin
                        DMedical := Dates.DetermineAge(Rec."Medical Scheme Join Date", Today);
                    end;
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
                field("Job ID"; Rec."Job ID")
                {
                    Importance = Promoted;
                    ShowMandatory = true;
                }
                field("Job Title"; Rec."Job Title")
                {
                    Editable = false;
                    Importance = Promoted;
                    ShowMandatory = true;
                }
                field("Salary Grade"; Rec."Salary Grade")
                {
                    DrillDown = false;
                    Editable = false;
                    Importance = Promoted;
                    Lookup = false;
                }
                field("Salary Notch/Step"; Rec."Salary Notch/Step")
                {
                    Editable = false;
                }
                field("Employee Classification"; Rec."Employee Classification")
                {
                    ShowMandatory = true;
                }
                field("Posting Group"; Rec."Posting Group")
                {
                    Visible = false;
                }
            }
            group("Contract Details")
            {
                Caption = 'Contract Details';
                field("Contract Type"; Rec."Contract Type")
                {
                    Caption = 'Contract Type';
                    ShowMandatory = true;
                }
                field("Contract End Date"; Rec."Contract End Date")
                {
                    Editable = true;
                    Importance = Promoted;
                }
                field("Notification Period (Days)"; Rec."Notification Period (Days)")
                {
                    ShowMandatory = false;
                }
                field("Notice Period"; Rec."Notice Period")
                {
                    ShowMandatory = true;
                }
                field("Full / Part Time"; Rec."Full / Part Time")
                {
                    Importance = Promoted;
                }
                field(IsBonded; Rec.IsBonded)
                {
                    Caption = 'Employee is Bonded';
                    Editable = true;
                }
                field("Bond End Date"; Rec."Bond End Date")
                {
                }
            }
            group("Social Security Details")
            {
                Caption = 'Social Security Details';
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
            group("Leave Details")
            {
                Caption = 'Leave Details';
                field("Total (Leave Days)"; Rec."Total (Leave Days)")
                {
                }
                field("Total Leave Taken"; Rec."Total Leave Taken")
                {
                    Editable = false;
                    Importance = Promoted;
                }
                field("Leave Balance"; Rec."Leave Balance")
                {
                    Enabled = true;
                    Importance = Promoted;
                }
                field("Reimbursed Leave Days"; Rec."Reimbursed Leave Days")
                {
                    Importance = Promoted;
                }
                field("Sick Leave Acc."; Rec."Sick Leave Acc.")
                {
                }
                field("Maternity Leave Acc."; Rec."Maternity Leave Acc.")
                {
                }
                field("Paternity Leave Acc."; Rec."Paternity Leave Acc.")
                {
                }
                field("Study Leave Acc"; Rec."Study Leave Acc")
                {
                }
                field("Compassionate Leave Acc."; Rec."Compassionate Leave Acc.")
                {
                }
            }
            group("Training Details")
            {
                Caption = 'Training Details';
                field("No. of Trainings Invited"; Rec."No. of Trainings Invited")
                {
                }
                field("Training attended"; Rec."Training attended")
                {
                }
            }
            group("Performance Management Details")
            {
                Caption = 'Performance Management Details';
                field("Performance Appraisal"; Rec."Performance Appraisal")
                {
                }
            }
            group("Promotion and Transfer Details")
            {
                Caption = 'Promotion and Transfer Details';
                field("No. of Promotions and Transfer"; Rec."No. of Promotions and Transfer")
                {
                }
                field("No. of Location Transfers"; Rec."No. of Location Transfers")
                {
                }
                field("No. of Department Transfers"; Rec."No. of Department Transfers")
                {
                }
            }
            group("Succession Details")
            {
                Caption = 'Succession Details';
                field("No. of Successions Planned"; Rec."No. of Successions Planned")
                {
                }
                field("Individual Development Plan"; Rec."Individual Development Plan")
                {
                }
            }
            group("Disciplinary Details")
            {
                Caption = 'Disciplinary Details';
                field("No. of Disciplinary Cases"; Rec."No. of Disciplinary Cases")
                {
                }
            }
            group("Job Application Details")
            {
                Caption = 'Job Application Details';
                field("Successful Job Application"; Rec."Successful Job Application")
                {
                }
            }
            group(SeparationDetailsGrp)
            {
                Caption = 'Separation Details';
                Editable = false;
                field("Date Of Leaving the Company"; Rec."Date Of Leaving the Company")
                {
                }
                field("Termination Grounds"; Rec."Termination Grounds")
                {
                }
                field("Reason for Leaving the Company"; Rec."Reason for Leaving the Company")
                {
                }
                field("Exit Interview Date"; Rec."Exit Interview Date")
                {
                }
                field("Exit Interview Done by"; Rec."Exit Interview Done by")
                {
                }
                field("No. of Exits"; Rec."No. of Exits")
                {
                }
            }
            group("Statutory details")
            {
                Caption = 'Statutory details';
                Visible = false;
                field("Secondment Institution"; Rec."Secondment Institution")
                {
                    Caption = 'Seondment';
                }
                field("Send Alert to"; Rec."Send Alert to")
                {
                }
                field("Payroll Code"; Rec."Payroll Code")
                {
                }
                field("No. Of Bank A/Cs"; Rec."No. Of Bank A/Cs")
                {
                    Editable = false;
                }
                field("Items allocated"; Rec."Items allocated")
                {
                }
                field("Next of kin"; Rec."Next of kin")
                {
                }
                field(Beneficiary; Rec.Beneficiary)
                {
                }
                field("Separation details"; Rec."Separation details")
                {
                }
                field("Disciplinary cases"; Rec."Disciplinary cases")
                {
                    Editable = false;
                }
            }
        }
        area(factboxes)
        {
            // part(Control35; 60035)
            // {
            // SubPageLink = Field1 = FIELD("No.");
            // }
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
                    // RunObject = Page Page60032;
                    // RunPageLink = Field1 = FIELD("No.");
                }
                action("Employment History")
                {
                    Caption = 'Employment History';
                    Image = History;
                    Promoted = true;
                    PromotedCategory = Category6;
                    // RunObject = Page Page60232;
                    // RunPageLink = Field1 = FIELD("No.");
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
                    RunPageLink = "Table ID" = CONST(5200),
                                  "No." = FIELD("No.");
                    Visible = false;
                }
                action("Bank Accounts")
                {
                    Caption = 'Bank Accounts';
                    Image = BankAccount;
                    Promoted = true;
                    PromotedCategory = Category6;
                    // RunObject = Page Page50087;
                    // RunPageLink = Field2 = FIELD("No.");
                    RunPageMode = Edit;
                }
                action("<Page Employee Competence>")
                {
                    Caption = 'Employee Competencies';
                    Image = Job;
                    Promoted = true;
                    PromotedCategory = Category6;
                    // RunObject = Page Page50095;
                    // RunPageLink = Field2 = FIELD("No.");
                }
                action(Beneficiaries)
                {
                    Caption = 'Beneficiaries';
                    Image = Relationship;
                    Promoted = true;
                    PromotedCategory = Category5;
                    // RunObject = Page Page60026;
                    // RunPageLink = Field1 = FIELD("No.");
                }
                action("Document Checklist")
                {
                    Caption = 'Document Checklist';
                    Image = Documents;
                    Promoted = true;
                    PromotedCategory = Category5;

                    trigger OnAction()
                    begin
                        // EmployeeDocument.RESET;
                        // EmployeeDocument.SETRANGE(EmployeeDocument."Employee No.", "No.");
                        // if not EmployeeDocument.FINDFIRST then begin
                        //     if HRDocuments.FINDFIRST then
                        //         repeat
                        //             EmployeeDocument.RESET;
                        //             EmployeeDocument.INIT;
                        //             EmployeeDocument."Line No." := 0;
                        //             EmployeeDocument."Employee No." := "No.";
                        //             EmployeeDocument.Document := HRDocuments.Document;
                        //             EmployeeDocument.INSERT;
                        //         until HRDocuments.NEXT = 0;
                        //     PAGE.Run(60154, EmployeeDocument);
                        // end else
                        //     PAGE.Run(60154, EmployeeDocument);
                        Error('Document Checklist is unavailable until the HR document tables are imported.');
                    end;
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
        if (Rec."Date Of Leaving the Company" = 0D) then begin
            if (Rec."Date Of Birth" <> 0D) then
                DAge := Dates.DetermineAge(Rec."Date Of Birth", Today);
            if (Rec."Date Of Joining the Company" <> 0D) then
                DService := Dates.DetermineAge(Rec."Date Of Joining the Company", Today);
            if (Rec."Pension Scheme Join Date" <> 0D) then
                DPension := Dates.DetermineAge(Rec."Pension Scheme Join Date", Today);
            if (Rec."Medical Scheme Join Date" <> 0D) then
                DMedical := Dates.DetermineAge(Rec."Medical Scheme Join Date", Today);
            //MODIFY;
        end else begin
            if (Rec."Date Of Birth" <> 0D) then
                DAge := Dates.DetermineAge(Rec."Date Of Birth", Rec."Date Of Leaving the Company");
            if (Rec."Date Of Joining the Company" <> 0D) then
                DService := Dates.DetermineAge(Rec."Date Of Joining the Company", Rec."Date Of Leaving the Company");
            if (Rec."Pension Scheme Join Date" <> 0D) then
                DPension := Dates.DetermineAge(Rec."Pension Scheme Join Date", Rec."Date Of Leaving the Company");
            if (Rec."Medical Scheme Join Date" <> 0D) then
                DMedical := Dates.DetermineAge(Rec."Medical Scheme Join Date", Rec."Date Of Leaving the Company");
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
        Dates: Codeunit "HR Dates.";  // was Codeunit60002 in NAV; same codeunit, imported here as 50007
        DAge: Text[100];
        DService: Text[100];
        DPension: Text[100];
        DMedical: Text[100];
        D: Date;
        "Filter": Boolean;
        prEmployees: Record "HR Employees";
        Mail: Codeunit Mail;
        HREmp: Record "HR Employees";
        SupervisorNames: Text[60];
        Misc: Record "Misc. Article Information";
        Conf: Record "Confidential Information";
        EmailMessage: Codeunit "Email Message";
        CompInfo: Record "Company Information";
        Body: Text[1024];
        Filename: Text;
        Recordlink: Record "Record Link";
        NL: Char;
        LF: Char;
        objDimVal: Record "Dimension Value";
        "Citizenship Text": Text[200];
        BankEditable: Boolean;
        HRBankAccounts: Record "HR Employee Bank Accounts";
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


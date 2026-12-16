table 60008 "HR Employees"
{
    // DOL001: 17/12/15 1.calculate Retirement Date based on BOB
    //                  2. Add TermsOfEmployment field relation from HR lookup values
    //                  3. Calc Contract end based on terms of employment and date of join
    // DOL002: 27/12/15 add IsBonded, Bond end date fields

    Caption = 'HR Employees';
    DataCaptionFields = "No.", "Full Name", "Job Title";
    // DrillDownPageID = 60024;
    // LookupPageID = 60024;
    fields
    {
        field(1; "No."; Code[20])
        {
            Caption = 'Employee No.';
            NotBlank = false;

            trigger OnValidate()
            begin
                // if "No." <> xRec."No." then begin
                // HrSetup.GET;
                // NoSeriesMgt.TestManual(HrSetup."Employee Nos.");
                // "No. Series" := '';
                // end;
            end;
        }
        field(2; "First Name"; Text[80])
        {

            trigger OnValidate()
            begin

                fn_FullName;
            end;
        }
        field(3; "Middle Name"; Text[50])
        {

            trigger OnValidate()
            begin
                fn_FullName;
            end;
        }
        field(4; "Last Name"; Text[50])
        {

            trigger OnValidate()
            var
                Reason: Text[30];
            begin
                fn_FullName;
            end;
        }
        field(5; Initials; Text[15])
        {
        }
        field(7; "Full Name"; Text[100])
        {
            Caption = 'Employee Name';
        }
        field(8; "Postal Address"; Text[150])
        {
        }
        field(9; "Residential Add (Street No)"; Text[70])
        {
        }
        field(10; City; Text[30])
        {
        }
        field(11; "Post Code"; Code[20])
        {
            TableRelation = "Post Code";
            //This property is currently not supported
            //TestTableRelation = false;
            ValidateTableRelation = false;

            trigger OnValidate()
            begin
                PostCode.Reset;
                PostCode.SetRange(PostCode.Code, "Post Code");
                if PostCode.Find('-') then begin
                    City := PostCode.City;
                end;
            end;
        }
        field(12; County; Text[30])
        {
        }
        field(13; "Home Phone Number"; Text[25])
        {
        }
        field(14; "Cellular Phone Number"; Text[25])
        {
        }
        field(15; "Work Phone Number"; Text[25])
        {
        }
        field(16; "Ext."; Text[7])
        {
        }
        field(17; "E-Mail"; Text[80])
        {
            ExtendedDatatype = EMail;

            trigger OnValidate()
            begin
                if "E-Mail" <> '' then begin
                    Pos := 0;
                    Pos := StrPos("E-Mail", '@');
                    if Pos = 0 then
                        Error('Email address not valid');

                    Pos := 0;
                    Pos := StrPos("E-Mail", '.');
                    if Pos = 0 then
                        Error('Email address not valid');

                end;
            end;
        }
        field(19; Picture; BLOB)
        {
            SubType = Bitmap;
        }
        field(21; "ID Number"; Text[30])
        {
        }
        field(22; "Union Code"; Code[10])
        {
            TableRelation = Union;
        }
        field(23; "UIF Number"; Text[30])
        {
            Enabled = false;
        }
        field(24; Gender; Option)
        {
            OptionMembers = " ",Male,Female;
        }
        field(25; "Country Code"; Code[30])
        {
            TableRelation = "Country/Region".Name;
            ValidateTableRelation = false;
        }
        field(28; "Statistics Group Code"; Code[10])
        {
            Enabled = false;
            TableRelation = "Employee Statistics Group";
        }
        field(31; Status; Option)
        {
            OptionCaption = 'Active,Inactive';
            OptionMembers = Active,Inactive;

            trigger OnValidate()
            begin
                "Status Change Date" := Today;
            end;
        }
        field(35; "Location/Division Code"; Code[20])
        {
            Enabled = false;
            TableRelation = "Dimension Value".Code WHERE("Global Dimension No." = CONST(4));

            trigger OnValidate()
            begin
                /*IF SalCard.GET("No.") THEN BEGIN
                SalCard.Branch:="Location/Division Code";
                SalCard.MODIFY;
                END;
                */

            end;
        }
        field(36; "Department Code"; Code[20])
        {
            Caption = 'Department Code';
            Enabled = false;

            trigger OnValidate()
            begin
                /*IF SalCard.GET("No.") THEN BEGIN
                SalCard."Mobile Number":="Department Code";
                SalCard.MODIFY;
                END;
                */

            end;
        }
        field(37; Office; Code[20])
        {
            Description = 'Dimension 2';
            Enabled = false;
            TableRelation = "Dimension Value".Code WHERE("Global Dimension No." = CONST(2),
                                                          "Dimension Value Type" = CONST(Standard));
        }
        field(38; "Resource No."; Code[20])
        {
            Enabled = false;
            TableRelation = Resource;
        }
        field(39; Comment; Boolean)
        {
            Editable = false;
        }
        field(40; "Last Date Modified"; Date)
        {
            Editable = false;
        }
        field(41; "Date Filter"; Date)
        {
            FieldClass = FlowFilter;
        }
        field(42; "Department Filter 1"; Code[20])
        {
            FieldClass = FlowFilter;
            TableRelation = "Dimension Value".Code WHERE("Global Dimension No." = CONST(3));
        }
        field(43; "Office Filter"; Code[20])
        {
            Enabled = false;
            FieldClass = FlowFilter;
            TableRelation = "Dimension Value".Code WHERE("Global Dimension No." = CONST(2));
        }
        field(47; "Employee No. Filter"; Code[20])
        {
            FieldClass = FlowFilter;
            TableRelation = Employee;
        }
        field(49; "Fax Number"; Text[30])
        {
        }
        field(50; "Company E-Mail"; Text[80])
        {

            trigger OnValidate()
            begin
                if "Company E-Mail" <> '' then begin
                    Pos := 0;
                    Pos := StrPos("Company E-Mail", '@');
                    if Pos = 0 then
                        Error('Email address not valid');

                    Pos := 0;
                    Pos := StrPos("Company E-Mail", '.');
                    if Pos = 0 then
                        Error('Email address not valid');

                end;
            end;
        }
        field(51; Title; Option)
        {
            OptionCaption = ' ,Mr.,Mrs.,Ms.,Dr.,Prof.';
            OptionMembers = " ","Mr.","Mrs.","Ms.","Dr.","Prof.";
        }
        field(52; "Salespers./Purch. Code"; Code[10])
        {
            Enabled = false;
        }
        field(53; "No. Series"; Code[10])
        {
            Editable = false;
            TableRelation = "No. Series";
        }
        field(54; "Known As"; Text[30])
        {
            Enabled = false;
        }
        field(55; Position; Text[30])
        {
            Enabled = false;

            trigger OnValidate()
            begin
                /*
                    IF ((Position <> xRec.Position) AND (xRec.Position <> '')) THEN BEGIN
                      Jobs.RESET;
                      Jobs.SETRANGE(Jobs."Job ID",Position);
                      IF Jobs.FIND('-') THEN BEGIN
                          Payroll.RESET;
                          Payroll.SETRANGE(Payroll.Code,"No.");
                          IF Payroll.FIND('-') THEN BEGIN
                              Payroll."Salary Scheme Category":=Jobs.Category;
                              Payroll."Salary Steps":=Jobs.Grade;
                              Payroll.VALIDATE(Payroll."Salary Steps");
                              Payroll.MODIFY;
                          END
                      END



                        {
                      CareerEvent.SetMessage('Job Title Changed');
                     CareerEvent.RUNMODAL;
                     OK:= CareerEvent.ReturnResult;
                      IF OK THEN BEGIN
                         CareerHistory.INIT;
                         IF NOT CareerHistory.FIND('-') THEN
                          CareerHistory."Line No.":=1
                        ELSE BEGIN
                          CareerHistory.FIND('+');
                          CareerHistory."Line No.":=CareerHistory."Line No."+1;
                        END;

                         CareerHistory."Employee No.":= "No.";
                         CareerHistory."Date Of Event":= WORKDATE;
                         CareerHistory."Career Event":= 'Job Title Changed';
                         CareerHistory."Job Title":= "Position Title";
                         CareerHistory."Employee First Name":= "Known As";
                         CareerHistory."Employee Last Name":= "Last Name";
                         CareerHistory.INSERT;
                      END;
                      }

                  END;
               */

            end;
        }
        field(57; "Full / Part Time"; Option)
        {
            OptionMembers = " ","Full Time","Part Time";
        }
        field(58; "Contract Type2"; Option)
        {
            OptionCaption = ' ,Contract,Deployed,Deployed Security,Intern,Casuals';
            OptionMembers = " ",Contract,Deployed,"Deployed Security",Intern,Casuals;
        }
        field(59; "Contract End Date"; Date)
        {
        }
        field(60; "Notice Period"; DateFormula)
        {
        }
        field(61; "Union Member"; Boolean)
        {
            Enabled = false;
        }
        field(62; "Shift Worker"; Boolean)
        {
            Enabled = false;
        }
        field(63; "Contracted Hours"; Decimal)
        {
            Enabled = false;
        }
        field(64; "Pay Period"; Option)
        {
            Enabled = false;
            OptionMembers = Weekly,"2 Weekly","4 Weekly",Monthly," ";
        }
        field(65; "Pay Per Period"; Decimal)
        {
            Enabled = false;
        }
        field(66; "Cost Code"; Code[20])
        {
            Enabled = false;
        }
        field(68; "Secondment Institution"; Text[30])
        {
            Enabled = false;
        }
        field(69; "UIF Contributor"; Boolean)
        {
            Enabled = false;
        }
        field(73; "Marital Status"; Option)
        {
            OptionMembers = " ",Single,Married,Separated,Divorced,"Widow(er)",Other;
        }
        field(74; "Ethnic Origin"; Option)
        {
            OptionMembers = African,Indian,White,Coloured;
        }
        field(75; "First Language (R/W/S)"; Code[10])
        {
            Enabled = false;
        }
        field(76; "Driving Licence"; Code[10])
        {
            Enabled = false;
        }
        field(77; "Vehicle Registration Number"; Code[10])
        {
            Enabled = false;
        }
        field(78; Disabled; Option)
        {
            OptionMembers = No,Yes," ";
        }
        field(79; "Health Assesment"; Boolean)
        {
        }
        field(80; "Health Assesment Date"; Date)
        {
        }
        field(81; "Date Of Birth"; Date)
        {

            trigger OnValidate()
            begin
                // if (xRec."Date Of Birth" <> "Date Of Birth")
                //   and ("Date Of Birth" <> 0D) then begin
                //     HRSetup.GET;
                //     if HRSetup."Retirement Age" <> 0 then
                //         "Retirement date" := CalcDate('<' + Format(HRSetup."Retirement Age") + 'Y>', "Date Of Birth") - 1
                //     else
                //         Error('Retirment Age has not been given in HR Setup..');
                // end;
            end;
        }
        field(82; Age; Text[80])
        {
        }
        field(83; "Date Of Join"; Date)
        {
            Enabled = false;

            trigger OnValidate()
            begin
                //IF "No." <> '' THEN BEGIN
                //  IF "Date Of Joining the Company"
                //"End Of Probation Date" := CALCDATE('6M',"Date Of Joining the Company");
                //END;
            end;
        }
        field(84; "Length Of Service"; Text[80])
        {
        }
        field(85; "End Of Probation Date"; Date)
        {
        }
        field(86; "Pension Scheme Join"; Date)
        {
        }
        field(87; "Time Pension Scheme"; Text[80])
        {
        }
        field(88; "Medical Scheme Join"; Date)
        {
        }
        field(89; "Time Medical Scheme"; Text[80])
        {
            //This property is currently not supported
            //TestTableRelation = true;
            //The property 'ValidateTableRelation' can only be set if the property 'TableRelation' is set
            //ValidateTableRelation = true;
        }
        field(90; "Date Of Leaving"; Date)
        {
        }
        field(91; Paterson; Code[10])
        {
            Enabled = false;
        }
        field(92; Peromnes; Code[10])
        {
            Enabled = false;
        }
        field(93; Hay; Code[10])
        {
            Enabled = false;
        }
        field(94; Castellion; Code[10])
        {
            Enabled = false;
        }
        field(95; "Per Annum"; Decimal)
        {
            Enabled = false;
        }
        field(96; "Allow Overtime"; Option)
        {
            OptionMembers = Yes,No," ";
        }
        field(97; "Medical Scheme No."; Code[20])
        {
            // TableRelation = "Table60067.Field1";

            trigger OnValidate()
            begin
                //MedicalAidBenefit.SETRANGE("Employee No.","No.");
                // HRMedicalSchemes.RESET;
                // HRMedicalSchemes.SETRANGE(HRMedicalSchemes."Scheme No", "Medical Scheme No.");
                // if HRMedicalSchemes.FINDFIRST then
                // "Medical Scheme Name" := HRMedicalSchemes."Insurer Name"
                // else
                // "Medical Scheme Name" := '';
            end;
        }
        field(98; "Medical Scheme Head Member"; Text[60])
        {

            trigger OnValidate()
            begin
                //  MedicalAidBenefit.SETRANGE("Employee No.","No.");
                //   OK := MedicalAidBenefit.FIND('+');
                //  IF OK THEN BEGIN
                //  REPEAT
                //   MedicalAidBenefit."Medical Aid Head Member":= "Medical Aid Head Member";
                //    MedicalAidBenefit.MODIFY;
                //  UNTIL MedicalAidBenefit.NEXT = 0;
                // END;
            end;
        }
        field(99; "Number Of Dependants"; Integer)
        {

            trigger OnValidate()
            begin
                // MedicalAidBenefit.SETRANGE("Employee No.","No.");
                // OK := MedicalAidBenefit.FIND('+');
                // IF OK THEN BEGIN
                //REPEAT
                //  MedicalAidBenefit."Number Of Dependants":= "Number Of Dependants";
                //  MedicalAidBenefit.MODIFY;
                //UNTIL MedicalAidBenefit.NEXT = 0;
                // END;
            end;
        }
        field(100; "Medical Scheme Name"; Text[60])
        {
            Editable = false;

            trigger OnValidate()
            begin
                //MedicalAidBenefit.SETRANGE("Employee No.","No.");
                //OK := MedicalAidBenefit.FIND('+');
                //IF OK THEN BEGIN
                // REPEAT
                // MedicalAidBenefit."Medical Aid Name":= "Medical Aid Name";
                //  MedicalAidBenefit.MODIFY;
                // UNTIL MedicalAidBenefit.NEXT = 0;
                // END;
            end;
        }
        field(101; "Amount Paid By Employee"; Decimal)
        {
            Enabled = false;

            trigger OnValidate()
            begin
                //  MedicalAidBenefit.SETRANGE("Employee No.","No.");
                //  OK := MedicalAidBenefit.FIND('+');
                //   IF OK THEN BEGIN
                //     REPEAT
                //      MedicalAidBenefit."Amount Paid By Employee":= "Amount Paid By Employee";
                //       MedicalAidBenefit.MODIFY;
                //     UNTIL MedicalAidBenefit.NEXT = 0;
                //    END;
            end;
        }
        field(102; "Amount Paid By Company"; Decimal)
        {
            Enabled = false;

            trigger OnValidate()
            begin
                //  MedicalAidBenefit.SETRANGE("Employee No.","No.");
                //   OK := MedicalAidBenefit.FIND('+');
                //  IF OK THEN BEGIN
                // REPEAT
                //      MedicalAidBenefit."Amount Paid By Company":= "Amount Paid By Company";
                //      MedicalAidBenefit.MODIFY;
                // UNTIL MedicalAidBenefit.NEXT = 0;
                //   END;
            end;
        }
        field(103; "Receiving Car Allowance"; Boolean)
        {
            Enabled = false;
        }
        field(104; "Second Language (R/W/S)"; Code[10])
        {
            Enabled = false;
        }
        field(105; "Additional Language"; Code[10])
        {
            Enabled = false;
        }
        field(106; "Cell Phone Reimbursement"; Boolean)
        {
            Enabled = false;
        }
        field(107; "Amount Reimbursed"; Decimal)
        {
            Enabled = false;
        }
        field(108; "UIF Country"; Code[10])
        {
            TableRelation = "Country/Region".Code;
        }
        field(109; "Direct/Indirect"; Option)
        {
            Enabled = false;
            OptionMembers = Direct,Indirect;
        }
        field(110; "Primary Skills Category"; Option)
        {
            Enabled = false;
            OptionMembers = Auditors,Consultants,Training,Certification,Administration,Marketing,Management,"Business Development",Other;
        }
        field(111; Level; Option)
        {
            OptionMembers = " ","Level 1","Level 2","Level 3","Level 4","Level 5","Level 6","Level 7";
        }
        field(112; "Termination Category"; Option)
        {
            Enabled = false;
            OptionMembers = " ",Resignation,"Non-Renewal Of Contract",Dismissal,Retirement,Death,Other;

            trigger OnValidate()
            var
                "Lrec Resource": Record Resource;
                OK: Boolean;
            begin
            end;
        }
        field(113; "Job ID"; Code[30])
        {
            Description = 'To put description on Job title field';

            // TableRelation = "Table60001.Field1";

            trigger OnValidate()
            begin
                // objJobs.RESET;
                // objJobs.SETRANGE(objJobs."Job ID", "Job ID");
                // if objJobs.FIND('-') then begin
                // "Job Title" := objJobs."Job Description";
                // "Salary Grade" := objJobs.Grade;
                // "Salary Notch/Step" := objJobs."Salary Notch/Step";
                // "Shortcut Dimension 3 Code" := objJobs."Job Reported As";
                // Validate("Salary Notch/Step");
                /*
                HREmp.SETRANGE(HREmp."Job ID",objJobs."Position Reporting To");
                IF HREmp.FINDFIRST THEN BEGIN
                  "Supervisor ID" := HREmp."User ID";
                  "Name Of Manager":=HREmp."First Name" + ' ' + HREmp."Middle Name" + ' ' +HREmp."Last Name";

                END*/
                // end else begin
                // The else branch is what remains live: clear the derived fields.
                "Job Title" := '';
                "Basic Pay" := 0;
                "Salary Grade" := '';
                "Salary Notch/Step" := '';
                //"Supervisor ID":='';
                //"Name Of Manager":='';
                //"Global Dimension 2 Code":='';
                // end;

            end;
        }
        field(115; DateEngaged; Text[8])
        {
            Enabled = false;
        }
        field(116; "Postal Address2"; Text[30])
        {
        }
        field(117; "Postal Address3"; Text[20])
        {
        }
        field(118; "Residential Add (District)"; Text[50])
        {
        }
        field(119; "Residential Add (City)"; Text[50])
        {
        }
        field(120; "Post Code2"; Code[20])
        {
            Enabled = false;
            TableRelation = "Post Code";
        }
        field(121; Citizenship; Code[40])
        {
            TableRelation = "Country/Region".Name;
            ValidateTableRelation = false;
        }
        field(122; "Name Of Manager"; Text[45])
        {
        }
        field(123; "User ID"; Code[50])
        {
            TableRelation = User."User Name";
            //This property is currently not supported
            //TestTableRelation = true;

            trigger OnLookup()
            begin
                // BC25: "User Management".LookupUserID is gone - use the User Selection codeunit.
                if UserSelection.Open(UserRec) then
                    Rec."User ID" := UserRec."User Name";
            end;

            trigger OnValidate()
            begin
                // BC25: "User Management".ValidateUserID is gone - use the User Selection codeunit.
                if Rec."User ID" <> '' then
                    UserSelection.ValidateUserName(Rec."User ID");

                if "User ID" = '' then exit;

                HREmp.Reset;
                if HREmp.Get("User ID") then begin
                    EmpFullName := HREmp."First Name" + SPACER + HREmp."Middle Name" + SPACER + HREmp."Last Name";
                    Error('UserID [%1] has already been assigned to another Employee [%2]', "User ID", EmpFullName);
                end;
            end;
        }
        field(124; "Disabling Details"; Text[50])
        {
            Enabled = false;
        }
        field(125; "Disability Grade"; Text[30])
        {
            Enabled = false;
        }
        field(126; "Passport Number"; Text[30])
        {
        }
        field(127; "2nd Skills Category"; Option)
        {
            Enabled = false;
            OptionMembers = " ",Auditors,Consultants,Training,Certification,Administration,Marketing,Management,"Business Development",Other;
        }
        field(128; "3rd Skills Category"; Option)
        {
            Enabled = false;
            OptionMembers = " ",Auditors,Consultants,Training,Certification,Administration,Marketing,Management,"Business Development",Other;
        }
        field(129; PensionJoin; Text[8])
        {
        }
        field(130; DateLeaving; Text[10])
        {
        }
        field(131; Region; Code[20])
        {
            TableRelation = "Dimension Value".Code WHERE("Dimension Code" = CONST('REGION'));
        }
        field(132; "Manager Emp No"; Code[10])
        {
        }
        field(133; Temp; Text[20])
        {
            Enabled = false;
        }
        field(134; "Employee Qty"; Integer)
        {
            CalcFormula = Count("HR Employees");
            Enabled = false;
            FieldClass = FlowField;
        }
        field(135; "Employee Act. Qty"; Integer)
        {
            CalcFormula = Count("HR Employees");
            Enabled = false;
            FieldClass = FlowField;
        }
        field(136; "Employee Arc. Qty"; Integer)
        {
            CalcFormula = Count("HR Employees");
            Enabled = false;
            FieldClass = FlowField;
        }
        field(137; "Contract Location"; Text[20])
        {
            Description = 'Location where contract was closed';
            Enabled = false;
        }
        field(138; "First Language Read"; Boolean)
        {
        }
        field(139; "First Language Write"; Boolean)
        {
        }
        field(140; "First Language Speak"; Boolean)
        {
        }
        field(141; "Second Language Read"; Boolean)
        {
            Enabled = false;
        }
        field(142; "Second Language Write"; Boolean)
        {
            Enabled = false;
        }
        field(143; "Second Language Speak"; Boolean)
        {
            Enabled = false;
        }
        field(144; "Custom Grading"; Code[10])
        {
            Enabled = false;
        }
        field(145; "PIN No."; Code[20])
        {
        }
        field(146; "NSSF No."; Code[20])
        {
        }
        field(147; "NHIF No."; Code[20])
        {
        }
        field(148; "Cause of Inactivity Code"; Code[10])
        {
            Caption = 'Cause of Inactivity Code';
            Enabled = false;
            TableRelation = "Cause of Inactivity";
        }
        field(149; "Grounds for Term. Code"; Code[10])
        {
            Caption = 'Grounds for Term. Code';
            Enabled = false;
            TableRelation = "Grounds for Termination";
        }
        field(150; "Sacco Staff No"; Code[20])
        {
            Enabled = false;
        }
        field(151; "Period Filter"; Date)
        {
        }
        field(152; "HELB No"; Text[10])
        {
            Enabled = false;
        }
        field(153; "Co-Operative No"; Text[10])
        {
            Enabled = false;
        }
        field(154; "Wedding Anniversary"; Date)
        {
        }
        field(156; "Competency Area"; Code[20])
        {
            Enabled = false;
            FieldClass = FlowFilter;
        }
        field(157; "Cost Center Code"; Code[20])
        {
            Enabled = false;
            TableRelation = "Dimension Value".Code WHERE("Global Dimension No." = CONST(2),
                                                          "Dimension Value Type" = CONST(Standard));

            trigger OnValidate()
            begin
                /*IF SalCard.GET("No.") THEN BEGIN
                SalCard.Nationality:="Cost Center Code";
                SalCard.MODIFY;
                END;
                */

            end;
        }
        field(158; "Position To Succeed"; Code[20])
        {
            Enabled = false;
        }
        field(159; "Succesion Date"; Date)
        {
            Enabled = false;
        }
        field(160; "Send Alert to"; Code[20])
        {
        }
        field(161; Tribe; Code[20])
        {
            Enabled = false;
        }
        field(162; Religion; Code[20])
        {

            // TableRelation = Table60042.Field2 WHERE(Field1 = FILTER("0"));
        }
        field(163; "Job Title"; Text[50])
        {
        }
        field(164; "Post Office No"; Text[20])
        {
            Enabled = false;
        }
        field(165; "Posting Group"; Code[20])
        {
            NotBlank = false;
            TableRelation = "prEmployee Posting Group".Code;
        }
        field(166; "Payroll Posting Group"; Code[20])
        {
        }
        field(167; "Served Notice Period"; Boolean)
        {
            Enabled = false;
        }
        field(168; "Exit Interview Date"; Date)
        {
        }
        field(169; "Exit Interview Done by"; Code[20])
        {
            TableRelation = "HR Employees"."No.";
        }
        field(170; "Allow Re-Employment In Future"; Boolean)
        {
        }
        field(171; "Medical Scheme Name 2"; Text[50])
        {
            Caption = 'Medical Scheme Hospital';

            trigger OnValidate()
            begin
                //MedicalAidBenefit.SETRANGE("Employee No.","No.");
                //OK := MedicalAidBenefit.FIND('+');
                //IF OK THEN BEGIN
                // REPEAT
                // MedicalAidBenefit."Medical Aid Name":= "Medical Aid Name";
                //  MedicalAidBenefit.MODIFY;
                // UNTIL MedicalAidBenefit.NEXT = 0;
                // END;
            end;
        }
        field(172; "Resignation Date"; Date)
        {
        }
        field(173; "Suspension Date"; Date)
        {
        }
        field(174; "Demised Date"; Date)
        {
            Enabled = false;
        }
        field(175; "Retirement date"; Date)
        {
            Editable = true;

            trigger OnValidate()
            begin
                //calculate age 02-05-1988
                yTODAY := Date2DMY(Today, 3); //2014

                yDOB := Date2DMY("Date Of Birth", 3);
                dDOB := Date2DMY("Date Of Birth", 1);
                mDOB := Date2DMY("Date Of Birth", 2);

                AppAge := yTODAY - yDOB;
                HREmp.Find('-');
                if HREmp.Disabled = HREmp.Disabled::No then begin
                    //calculate how many years remaining for this employee to retire : ret yr is 60
                    noYrsToRetirement := 60 - AppAge;

                    //add noYrsToRetirement to current year to get retirement year da
                    RetirementYear := yTODAY + noYrsToRetirement;
                    //ERROR(FORMAT(RetirementYear));
                    RetirementDate := DMY2Date(dDOB, mDOB, RetirementYear);
                    "Retirement date" := RetirementDate;
                end else
                    if HREmp.Disabled = HREmp.Disabled::Yes then
                        //calculate how many years remaining for this employee to retire : ret yr is 60
                        noYrsToRetirement := 70 - AppAge;

                //add noYrsToRetirement to current year to get retirement year da
                RetirementYear := yTODAY + noYrsToRetirement;
                //ERROR(FORMAT(RetirementYear));
                RetirementDate := DMY2Date(dDOB, mDOB, RetirementYear);
                "Retirement date" := RetirementDate;
                //END;
                //END;
            end;
        }
        field(176; "Retrenchment date"; Date)
        {
        }
        field(177; Campus; Code[10])
        {
            Enabled = false;
            TableRelation = "Dimension Value".Code WHERE("Dimension Code" = CONST('CAMPUS'));
        }
        field(178; Permanent; Boolean)
        {
            Enabled = false;
        }
        field(179; "Library Category"; Option)
        {
            Enabled = false;
            OptionMembers = "ADMIN STAFF","TEACHING STAFF",DIRECTORS;
        }
        field(180; Category; Code[20])
        {
            Enabled = false;
        }
        field(181; "Payroll Departments"; Code[20])
        {
            Enabled = false;
            TableRelation = "Dimension Value".Code WHERE("Global Dimension No." = CONST(3));
        }
        field(188; "Salary Grade"; Code[20])
        {

            trigger OnValidate()
            begin
                /*SalNotch.RESET;
                SalNotch.SETRANGE(SalNotch."Salary Grade","Salary Grade");
                SalNotch.SETRANGE(SalNotch."Salary Notch","Salary Notch/Step");
                IF SalNotch.FIND('-') THEN BEGIN
                "Salary Notch/Step":=SalNotch."Salary Notch";
                objPayrollPeriod.RESET;
                objPayrollPeriod.SETRANGE(objPayrollPeriod.Closed,FALSE);
                IF objPayrollPeriod.FIND('-') THEN BEGIN
                NotchTrans.RESET;
                NotchTrans.SETRANGE(NotchTrans."Salary Grade","Salary Grade");
                NotchTrans.SETRANGE(NotchTrans."Salary Step/Notch","Salary Notch/Step");
                IF NotchTrans.FIND('-') THEN BEGIN
                REPEAT
                EmpTrans.RESET;
                EmpTrans.SETCURRENTKEY(EmpTrans."Employee Code",EmpTrans."Transaction Code");
                EmpTrans.SETRANGE(EmpTrans."Employee Code","No.");
                EmpTrans.SETRANGE(EmpTrans."Transaction Code",NotchTrans."Transaction Code");
                EmpTrans.SETRANGE(EmpTrans."Payroll Period",objPayrollPeriod."Date Opened");
                IF EmpTrans.FIND('-') THEN BEGIN
                EmpTrans.Amount:=NotchTrans.Amount;
                EmpTrans.MODIFY;
                END ELSE BEGIN
                EmpTransR.INIT;
                EmpTransR."Employee Code":="No.";
                EmpTransR."Transaction Code":=NotchTrans."Transaction Code";
                EmpTransR."Period Month":=objPayrollPeriod."Period Month";
                EmpTransR."Period Year":=objPayrollPeriod."Period Year";
                EmpTransR."Payroll Period":=objPayrollPeriod."Date Opened";
                EmpTransR."Transaction Name":=NotchTrans."Transaction Name";
                EmpTransR.Amount:=NotchTrans.Amount;
                EmpTransR.INSERT;
                
                END;
                UNTIL NotchTrans.NEXT = 0;
                END;
                END;
                END;
                */

            end;
        }
        field(189; "Company Type"; Option)
        {
            Enabled = false;
            OptionCaption = 'Others,USAID';
            OptionMembers = Others,USAID;
        }
        field(190; "Main Bank"; Code[20])
        {
            Enabled = false;

            // TableRelation = "Table39004003.Field1";
        }
        field(191; "Branch Bank"; Code[20])
        {
            Enabled = false;

            // TableRelation = "Table39004003.Field2";
        }
        field(192; "Lock Bank Details"; Boolean)
        {
            Enabled = false;
        }
        field(193; "Bank Account Number"; Code[20])
        {
            Enabled = false;
        }
        field(195; "Payroll Code"; Code[20])
        {
        }
        field(196; "Holiday Days Entitlement"; Decimal)
        {
            Enabled = false;
        }
        field(197; "Holiday Days Used"; Decimal)
        {
            Enabled = false;
        }
        field(198; "Payment Mode"; Option)
        {
            Description = 'Bank Transfer,Cheque,Cash,SACCO';
            Enabled = false;
            OptionMembers = " ","Bank Transfer",Cheque,Cash,FOSA;
        }
        field(199; "Hourly Rate"; Decimal)
        {
            Enabled = false;
        }
        field(200; "Daily Rate"; Decimal)
        {
            Enabled = false;
        }
        field(300; "Social Security No."; Code[20])
        {
        }
        field(301; "Pension House"; Code[20])
        {
            TableRelation = "prInstitutional Membership"."Institution No" WHERE("Group No" = CONST('PENSION'));
        }
        field(302; "Salary Notch/Step"; Code[20])
        {
            Caption = 'Notch';
            Editable = false;

            trigger OnValidate()
            begin

                if SalCard.Get("No.") then begin
                    if SalGrade.Get("Salary Grade") then
                        //SalaryGrades."Pays NHF":=SalGrade."Pays NHF";
                        //SalCard."Salary Notch":="Salary Notch/Step";
                        /*
                        SalNotch.RESET;
                        SalNotch.SETRANGE(SalNotch."Salary Grade","Salary Grade");
                        SalNotch.SETRANGE(SalNotch."Salary Notch","Salary Notch/Step");
                        IF SalNotch.FIND('-') THEN BEGIN
                        IF SalNotch."Basic  Pay"<>0 THEN BEGIN
                        IF SalCard.GET("No.") THEN BEGIN
                        SalCard."Basic Pay":=SalNotch."Basic  Pay";
                        END;
                        END;
                        END;
                        */
                        //SalCard.MODIFY;
                        ;
                end else begin
                    SalCard.Init;
                    SalCard."Employee Code" := "No.";
                    SalCard."Pays PAYE" := true;
                    //SalCard."Location/Division":="Location/Division Code";
                    //SalCard.Department:="Department Code";
                    SalCard."Cost Centre" := "Cost Center Code";
                    SalCard."Salary Grade" := "Salary Grade";
                    SalCard."Salary Notch" := "Salary Notch/Step";
                    if SalGrade.Get("Salary Grade") then
                        SalaryGrades."Pays NHF" := SalGrade."Pays NHF";
                    /*
                    SalNotch.RESET;
                    SalNotch.SETRANGE(SalNotch."Salary Grade","Salary Grade");
                    SalNotch.SETRANGE(SalNotch."Salary Notch","Salary Notch/Step");
                    IF SalNotch.FIND('-') THEN BEGIN
                    //IF SalNotch."Salary Amount"<>0 THEN BEGIN
                     // IF SalNotch."Basic  Pay"<>0 THEN BEGIN
                    //SalCard."Basic Pay":=SalNotch."Basic  Pay";

                    END;*/
                    SalCard.Insert;

                end;


                objPayrollPeriod.Reset;
                objPayrollPeriod.SetRange(objPayrollPeriod.Closed, false);
                if objPayrollPeriod.Find('-') then begin
                    NotchTrans.Reset;
                    NotchTrans.SetRange(NotchTrans."Salary Grade", "Salary Grade");
                    NotchTrans.SetRange(NotchTrans."Salary Step/Notch", "Salary Notch/Step");
                    NotchTrans.SetRange(NotchTrans.Frequency, NotchTrans.Frequency::Fixed);
                    if NotchTrans.Find('-') then begin
                        repeat
                            EmpTrans.Reset;
                            EmpTrans.SetCurrentKey(EmpTrans."Employee Code", EmpTrans."Transaction Code");
                            EmpTrans.SetRange(EmpTrans."Employee Code", "No.");
                            EmpTrans.SetRange(EmpTrans."Transaction Code", NotchTrans."Transaction Code");
                            EmpTrans.SetRange(EmpTrans."Payroll Period", objPayrollPeriod."Date Opened");
                            if EmpTrans.Find('-') then begin
                                EmpTrans.Amount := NotchTrans.Amount;
                                EmpTrans.Modify;
                            end else begin
                                EmpTransR.Init;
                                EmpTransR."Employee Code" := "No.";
                                EmpTransR."Transaction Code" := NotchTrans."Transaction Code";
                                EmpTransR."Period Month" := objPayrollPeriod."Period Month";
                                EmpTransR."Period Year" := objPayrollPeriod."Period Year";
                                EmpTransR."Payroll Period" := objPayrollPeriod."Date Opened";
                                EmpTransR."Transaction Name" := NotchTrans."Transaction Name";
                                EmpTransR.Amount := NotchTrans.Amount;
                                EmpTransR.Insert;

                            end;


                        until NotchTrans.Next = 0;
                    end;

                end;

            end;
        }
        field(303; "Status Change Date"; Date)
        {
        }
        field(304; "Previous Month Filter"; Date)
        {
            FieldClass = FlowFilter;
        }
        field(305; "Current Month Filter"; Date)
        {
            FieldClass = FlowFilter;
        }
        field(306; "Prev. Basic Pay"; Decimal)
        {
            Enabled = false;
        }
        field(307; "Curr. Basic Pay"; Decimal)
        {
            Enabled = false;
        }
        field(308; "Prev. Gross Pay"; Decimal)
        {
            Enabled = false;
        }
        field(309; "Curr. Gross Pay"; Decimal)
        {
            Enabled = false;
        }
        field(310; "Gross Income Variation"; Decimal)
        {
            Enabled = false;
        }
        field(311; "Basic Pay 2"; Decimal)
        {
            Editable = false;
            Enabled = false;
        }
        field(312; "Net Pay"; Decimal)
        {
            Enabled = false;
        }
        field(313; "Transaction Amount"; Decimal)
        {
            Enabled = false;
        }
        field(314; "Transaction Code Filter"; Text[30])
        {
            Enabled = false;
            FieldClass = FlowFilter;
            TableRelation = "prTransaction Codes"."Transaction Code";
        }
        field(317; "Account Type"; Option)
        {
            Enabled = false;
            OptionCaption = ' ,Savings,Current';
            OptionMembers = " ",Savings,Current;
        }
        field(318; "Location/Division Filter"; Code[20])
        {
            FieldClass = FlowFilter;
            TableRelation = "Dimension Value".Code WHERE("Dimension Code" = CONST('LOC/DIV'));
        }
        field(319; "Department Filter"; Code[20])
        {
            FieldClass = FlowFilter;
            TableRelation = "Dimension Value".Code WHERE("Dimension Code" = CONST('DEPARTMENT'));
        }
        field(320; "Cost Centre Filter"; Code[20])
        {
            Enabled = false;
            FieldClass = FlowFilter;
            TableRelation = "Dimension Value".Code WHERE("Dimension Code" = CONST('COSTCENTRE'));
        }
        field(323; "Payroll Type"; Option)
        {
            Description = 'General,Consultants,Seconded Staff';
            Enabled = false;
            OptionCaption = 'General,Consultants,Seconded Staff';
            OptionMembers = General,Consultants,"Seconded Staff";
        }
        field(324; "Employee Classification"; Code[20])
        {

            // TableRelation = Table60042.Field2 WHERE(Field1 = CONST('16'));

            trigger OnValidate()
            begin
                /*HRLookupValues.SETRANGE(HRLookupValues.Type,HRLookupValues.Type::"Employee Classification");
                HRLookupValues.SETRANGE(HRLookupValues.Code,"Employee Classification");
                IF HRLookupValues.FINDFIRST THEN BEGIN
                 "Classfication Leave Days":=HRLookupValues."Annual Leave Days";
                  "Total (Leave Days)":=HRLookupValues."Annual Leave Days";
                END ELSE
                  "Classfication Leave Days":=0;
                
                
                //Get current leave period
                HrSetup.GET;
                HRLeavePeriods.RESET;
                HRLeavePeriods.SETRANGE(HRLeavePeriods."New Fiscal Year",TRUE);
                HRLeavePeriods.SETRANGE(HRLeavePeriods.Closed,FALSE);
                //HRLeavePeriods.SETRANGE(HRLeavePeriods."Date Locked",FALSE);
                IF HRLeavePeriods.FIND('-') THEN
                BEGIN
                      HRLeaveTypes.RESET;
                      HRLeaveTypes.SETRANGE(HRLeaveTypes."Leave Type",HRLeaveTypes."Leave Type"::Annual);
                      IF HRLeaveTypes.FIND('-') THEN
                      BEGIN
                          REPEAT
                                HRLeaveLedger.SETRANGE(HRLeaveLedger."Staff No.","No.");
                                HRLeaveLedger.SETRANGE(HRLeaveLedger."Leave Type",HRLeaveTypes.Code);
                                HRLeaveLedger.SETRANGE(HRLeaveLedger."Leave Entry Type",LeaveEntryType);
                                HRLeaveLedger.SETRANGE(HRLeaveLedger."Leave Period",HRLeavePeriods."Period Code");
                                IF NOT HRLeaveLedger.FIND('-') THEN
                                BEGIN
                                   WITH HRJournalLine DO
                                        BEGIN
                                               INIT;
                                              "Journal Template Name":=HrSetup."Default Leave Posting Template";
                
                                              VALIDATE("Journal Template Name");
                                               "Journal Batch Name":=HrSetup."Positive Leave Posting Batch";
                                              "Line No.":="Line No."+1000;
                                              "Leave Period":=HRLeavePeriods."Period Code";
                                              VALIDATE("Leave Period");
                                              "Leave Start Date":=HRLeavePeriods."Starting Date";
                                              VALIDATE("Leave Start Date");
                                              "Staff No.":="No.";
                                               VALIDATE("Staff No.");
                                              "Posting Date":=TODAY;
                                               Description:=PostingDescription;
                                              "Leave Entry Type":=LeaveEntryType;
                                              "Leave Type":=HRLeaveTypes.Code;
                                              Grade:=Grade;
                                              "Document No.":=HRLeavePeriods."Period Code";
                                              "Global Dimension 1 Code":="Global Dimension 1 Code";
                                              "Global Dimension 2 Code":="Global Dimension 2 Code";
                                              HRLookupValues.RESET;
                                              HRLookupValues.SETRANGE(HRLookupValues.Type,HRLookupValues.Type::"Employee Classification");
                                              HRLookupValues.SETRANGE(HRLookupValues.Code,"Employee Classification");
                                              IF HRLookupValues.FINDFIRST THEN
                                               "No. of Days":=HRLookupValues."Annual Leave Days";
                                              INSERT;
                                              CODEUNIT.RUN(CODEUNIT::Codeunit39003900,HRJournalLine);
                                          END;
                                     END;
                                  //ERROR('Allocation has already been done');
                
                            UNTIL HRLeaveTypes.NEXT=0;
                
                     END ELSE
                     BEGIN
                          ERROR('No Leave Type found within the applied filters [%1]',"Leave Type Filter");
                     END;
                END ELSE
                BEGIN
                    ERROR('No Leave Period have been created');
                END;
                */

            end;
        }
        field(328; "Departments Name"; Text[80])
        {
            Enabled = false;
        }
        field(2004; "Total Leave Taken"; Decimal)
        {

            // CalcFormula = - Sum(Table60028.Field14 WHERE(Field4 = FIELD("No."),
            // Field15 = FIELD("Date Filter"),
            // Field7 = CONST('1'),
            // Field3 = CONST(false),
            // Field30 = CONST('ANNUAL')));
            Caption = 'Total Annual Leave Taken';
            DecimalPlaces = 0 : 5;
            Editable = false;
            // FieldClass = FlowField;  -- parked with the CalcFormula above; field is Normal (always 0/blank) until restored
        }
        field(2006; "Total (Leave Days)"; Decimal)
        {
            DecimalPlaces = 2 : 2;
            Editable = false;
        }
        field(2007; "Brought Forward"; Decimal)
        {
            DecimalPlaces = 2 : 2;
        }
        field(2008; "Reimbursed Leave Days"; Decimal)
        {

            // CalcFormula = Sum(Table60028.Field14 WHERE(Field4 = FIELD("No."),
            // Field7 = CONST('2'),
            // Field31 = CONST('1'),
            // Field3 = CONST(false)));
            DecimalPlaces = 0 : 5;
            Editable = false;
            // FieldClass = FlowField;  -- parked with the CalcFormula above; field is Normal (always 0/blank) until restored

            trigger OnValidate()
            begin
                Validate("Allocated Leave Days");
            end;
        }
        field(2009; "Cash per Leave Day"; Decimal)
        {
            DecimalPlaces = 2 : 2;
        }
        field(2023; "Allocated Leave Days"; Decimal)
        {

            // CalcFormula = Sum(Table60028.Field14 WHERE(Field4 = FIELD("No."),
            // Field6 = FIELD("Date Filter"),
            // Field7 = CONST("0"),
            // Field3 = CONST(false),
            // Field31 = CONST('1')));
            // FieldClass = FlowField;  -- parked with the CalcFormula above; field is Normal (always 0/blank) until restored

            trigger OnValidate()
            begin
                CalcFields("Allocated Leave Days");
                CalcFields("Total Leave Taken");
                "Total (Leave Days)" := "Allocated Leave Days" + "Brought Forward";
                //SUM UP LEAVE LEDGER ENTRIES
                "Leave Balance" := "Total (Leave Days)" - "Total Leave Taken";
                //TotalDaysVal := Rec."Total Leave Taken";
            end;
        }
        field(2024; "End of Contract Date"; Date)
        {
        }
        field(2040; "Leave Period Filter"; Code[20])
        {
        }
        field(3899; "Mutliple Bank A/Cs"; Boolean)
        {
            Enabled = false;
        }
        field(3900; "No. Of Bank A/Cs"; Integer)
        {
            CalcFormula = Count("HR Employee Bank Accounts" WHERE("Bank  Code" = FILTER(<> ''),
                                                                   "Branch Code" = FILTER(<> ''),
                                                                   "A/C  Number" = FILTER(<> ''),
                                                                   "Employee Code" = FIELD("No.")));
            Enabled = false;
            FieldClass = FlowField;
        }
        field(3971; "Annual Leave Account"; Decimal)
        {

            // CalcFormula = - Sum(Table60028.Field14 WHERE(Field4 = FIELD("No."),
            // Field3 = CONST(false),
            // Field31 = CONST('1'),
            // Field7 = CONST('1')));
            DecimalPlaces = 0 : 5;
            Editable = false;
            // FieldClass = FlowField;  -- parked with the CalcFormula above; field is Normal (always 0/blank) until restored
        }
        field(3972; "Compassionate Leave Acc."; Decimal)
        {

            // CalcFormula = - Sum(Table60028.Field14 WHERE(Field4 = FIELD("No."),
            // Field3 = FILTER(false),
            // Field30 = FILTER('COMPASSIONATE')));
            Caption = 'Compassionate Leave Account';
            Editable = false;
            // FieldClass = FlowField;  -- parked with the CalcFormula above; field is Normal (always 0/blank) until restored
        }
        field(3973; "Maternity Leave Acc."; Decimal)
        {

            // CalcFormula = - Sum(Table60028.Field14 WHERE(Field4 = FIELD("No."),
            // Field3 = CONST(false),
            // Field31 = CONST('3')));
            Caption = 'Maternity Leave Account';
            Editable = false;
            // FieldClass = FlowField;  -- parked with the CalcFormula above; field is Normal (always 0/blank) until restored
        }
        field(3974; "Paternity Leave Acc."; Decimal)
        {

            // CalcFormula = Sum(Table60023.Field3970 WHERE(Field3984 = CONST('4'),
            // Field3961 = FIELD("No.")));
            Caption = 'Paternity Leave Account';
            Editable = false;
            // FieldClass = FlowField;  -- parked with the CalcFormula above; field is Normal (always 0/blank) until restored
        }
        field(3975; "Sick Leave Acc."; Decimal)
        {

            // CalcFormula = Sum(Table60023.Field3970 WHERE(Field3961 = FIELD("No."),
            // Field3980 = CONST(false),
            // Field3984 = CONST('5')));
            Caption = 'Sick Leave Account';
            Editable = false;
            // FieldClass = FlowField;  -- parked with the CalcFormula above; field is Normal (always 0/blank) until restored
        }
        field(3976; "Study Leave Acc"; Decimal)
        {

            // CalcFormula = - Sum(Table60028.Field14 WHERE(Field4 = FIELD("No."),
            // Field3 = CONST(false),
            // Field31 = CONST('6')));
            Caption = 'Study Leave Account';
            Editable = false;
            // FieldClass = FlowField;  -- parked with the CalcFormula above; field is Normal (always 0/blank) until restored
        }
        field(3977; "Appraisal Method"; Option)
        {
            OptionCaption = ' ,Normal Appraisal,360 Appraisal';
            OptionMembers = " ","Normal Appraisal","360 Appraisal";
        }
        field(3988; "Leave Type"; Code[20])
        {
        }
        field(3989; "Employee Type"; Option)
        {
            Enabled = false;
            OptionCaption = ' ,Manager,Non-mangerial';
            OptionMembers = " ",Manager,"Non-mangerial";
        }
        field(50000; "Global Dimension 1 Code"; Code[20])
        {
            CaptionClass = '1,1,1';
            TableRelation = "Dimension Value".Code WHERE("Global Dimension No." = CONST(1));

            trigger OnValidate()
            begin
                if SalCard.Get("No.") then begin
                    SalCard.Branch := "Global Dimension 1 Code";
                    SalCard.Modify;
                end;

                DimVal.Reset;
                DimVal.SetRange(DimVal.Code, "Global Dimension 1 Code");
                if DimVal.FindFirst then
                    "Department Name" := DimVal.Name
                else
                    "Department Name" := '';
            end;
        }
        field(50001; "Global Dimension 2 Code"; Code[20])
        {
            CaptionClass = '1,1,2';
            TableRelation = "Dimension Value".Code WHERE("Global Dimension No." = CONST(2));

            trigger OnValidate()
            begin
                DimVal.Reset;
                DimVal.SetRange(DimVal.Code, "Global Dimension 2 Code");
                if DimVal.FindFirst then
                    "Branch Name" := DimVal.Name
                else
                    "Branch Name" := '';
            end;
        }
        field(50002; "Responsibility Center"; Code[10])
        {
            Enabled = false;
        }
        field(50003; HR; Boolean)
        {
        }
        field(50004; "Date Of Joining the Company"; Date)
        {

            trigger OnValidate()
            begin
                //<<DOL001
                if ("Date Of Joining the Company" <> 0D) and ("Contract Type" <> '') then begin
                    "Contract End Date" := CalcContractEndDate;
                    "End Of Probation Date" := CalcDate('6M', "Date Of Joining the Company");
                end else begin
                    "Contract End Date" := 0D;
                end;
                //>>DOL001
                // HrSetup.GET;
                // if ("Date Of Joining the Company" <> 0D) and (Format(Date2DMY("Date Of Joining the Company", 3)) = HrSetup."Leave Period") then begin
                // if not "Leave Entries Created" then
                // CreateLeaveEntry
                // end;
            end;
        }
        field(50005; "Date Of Leaving the Company"; Date)
        {
        }
        field(50006; "Termination Grounds"; Option)
        {
            Caption = 'Seperation Type';
            OptionCaption = ' ,Terminaton,Resignation,Dismissal,Death,Renudation';
            OptionMembers = " ",Terminaton,Resignation,Dismissal,Death,Renudation;
        }
        field(50007; "Cell Phone Number"; Text[20])
        {
            ExtendedDatatype = PhoneNo;
        }
        field(50008; Grade; Code[20])
        {
            TableRelation = "Salary Grades";

            trigger OnValidate()
            begin
                SalNotch.Reset;
                SalNotch.SetRange(SalNotch."Salary Grade", Grade);
                //SalNotch.SETRANGE(SalNotch."Salary Notch","Salary Notch/Step");
                if SalNotch.Find('-') then begin
                    "Salary Notch/Step" := SalNotch."Salary Notch";
                    objPayrollPeriod.Reset;
                    objPayrollPeriod.SetRange(objPayrollPeriod.Closed, false);
                    if objPayrollPeriod.Find('-') then begin
                        NotchTrans.Reset;
                        NotchTrans.SetRange(NotchTrans."Salary Grade", Grade);
                        NotchTrans.SetRange(NotchTrans."Salary Step/Notch", "Salary Notch/Step");
                        if NotchTrans.Find('-') then begin
                            repeat
                                EmpTrans.Reset;
                                EmpTrans.SetCurrentKey(EmpTrans."Employee Code", EmpTrans."Transaction Code");
                                EmpTrans.SetRange(EmpTrans."Employee Code", "No.");
                                EmpTrans.SetRange(EmpTrans."Transaction Code", NotchTrans."Transaction Code");
                                EmpTrans.SetRange(EmpTrans."Payroll Period", objPayrollPeriod."Date Opened");
                                if EmpTrans.Find('-') then begin
                                    EmpTrans.Amount := NotchTrans.Amount;
                                    EmpTrans.Modify;
                                end else begin
                                    EmpTransR.Init;
                                    EmpTransR."Employee Code" := "No.";
                                    EmpTransR."Transaction Code" := NotchTrans."Transaction Code";
                                    EmpTransR."Period Month" := objPayrollPeriod."Period Month";
                                    EmpTransR."Period Year" := objPayrollPeriod."Period Year";
                                    EmpTransR."Payroll Period" := objPayrollPeriod."Date Opened";
                                    EmpTransR."Transaction Name" := NotchTrans."Transaction Name";
                                    EmpTransR.Amount := NotchTrans.Amount;
                                    EmpTransR.Insert;

                                end;
                            until NotchTrans.Next = 0;
                        end;
                    end;
                end;
            end;
        }
        field(50009; "Employee UserID"; Code[20])
        {
            TableRelation = "User Setup"."User ID";
        }
        field(50010; "Leave Balance"; Decimal)
        {

            // CalcFormula = Sum(Table60028.Field14 WHERE(Field4 = FIELD("No."),
            // Field3 = CONST(false),
            // Field31 = CONST('1')));
            Caption = 'Annual Leave Balance';
            Editable = false;
            // FieldClass = FlowField;  -- parked with the CalcFormula above; field is Normal (always 0/blank) until restored
        }
        field(50011; "Leave Status"; Option)
        {
            OptionCaption = ' ,On Leave,Resumed';
            OptionMembers = " ","On Leave",Resumed;
        }
        field(50012; "Pension Scheme Join Date"; Date)
        {
        }
        field(50013; "Medical Scheme Join Date"; Date)
        {
        }
        field(50014; "Leave Type Filter"; Code[20])
        {

            // TableRelation = Table60022;
        }
        field(50015; "Acrued Leave Days"; Decimal)
        {
        }
        field(50016; Supervisor; Boolean)
        {
        }
        field(50017; Signature; BLOB)
        {
            Enabled = false;
        }
        field(50018; "Grant/Compliance Officer"; Boolean)
        {
        }
        field(50019; "Shortcut Dimension 3 Code"; Code[20])
        {
            CaptionClass = '1,2,3';
            Caption = 'Shortcut Dimension 3 Code';
            Description = 'Stores the reference of the Third global dimension in the database';
            TableRelation = "Dimension Value".Code WHERE("Global Dimension No." = CONST(3));

            trigger OnValidate()
            begin
                DimVal.Reset;
                //DimVal.SETRANGE(DimVal."Global Dimension No.",2);
                DimVal.SetRange(DimVal.Code, "Shortcut Dimension 3 Code");
                if DimVal.Find('-') then
                    Dim3 := DimVal.Name
            end;
        }
        field(50020; "Shortcut Dimension 4 Code"; Code[10])
        {
            CaptionClass = '1,2,4';
            Caption = 'Shortcut Dimension 4 Code';
            Description = 'Stores the reference of the Fourth global dimension in the database';
            TableRelation = "Dimension Value".Code WHERE("Global Dimension No." = CONST(4));

            trigger OnValidate()
            begin
                DimVal.Reset;
                //DimVal.SETRANGE(DimVal."Global Dimension No.",2);
                DimVal.SetRange(DimVal.Code, "Shortcut Dimension 4 Code");
                if DimVal.Find('-') then
                    Dim4 := DimVal.Name
            end;
        }
        field(50021; Dim3; Text[10])
        {
        }
        field(50022; Dim4; Text[10])
        {
        }
        field(50023; IsPayrollPeriodCreator; Boolean)
        {
            Enabled = false;
        }
        field(50024; "Shortcut Dimension 5 Code"; Code[10])
        {
            CaptionClass = '1,2,5';
            Description = 'Stores the reference of the 5th global dimension in the database Station';
            Enabled = false;
            TableRelation = "Dimension Value".Code WHERE("Global Dimension No." = CONST(5));

            trigger OnValidate()
            begin
                DimVal.Reset;
                //DimVal.SETRANGE(DimVal."Global Dimension No.",2);
                DimVal.SetRange(DimVal.Code, "Shortcut Dimension 4 Code");
                if DimVal.Find('-') then
                    Dim4 := DimVal.Name
            end;
        }
        field(50025; "Basic Pay"; Decimal)
        {
        }
        field(50026; "Contract Type"; Code[20])
        {
            Caption = 'Contract Type';
            Description = 'DOL001';

            // TableRelation = Table60042.Field2 WHERE(Field1 = FILTER("2"));

            trigger OnValidate()
            begin
                //<<DOL001
                if ("Date Of Joining the Company" <> 0D) and ("Contract Type" <> '') then
                    "Contract End Date" := CalcContractEndDate
                else
                    "Contract End Date" := 0D;
                //>>DOL001
            end;
        }
        field(50027; IsBonded; Boolean)
        {
            Description = 'DOL002';
        }
        field(50028; "Bond End Date"; Date)
        {
            Description = 'DOL002';
        }
        field(50029; "Disciplinary cases"; Integer)
        {

            // CalcFormula = Count(Table60127 WHERE(Field24 = FIELD("No.")));
            // FieldClass = FlowField;  -- parked with the CalcFormula above; field is Normal (always 0/blank) until restored
        }
        field(50030; "Items allocated"; Integer)
        {
            CalcFormula = Count("Misc. Article Information" WHERE("In Use" = FILTER(true)));
            FieldClass = FlowField;
        }
        field(50031; "Next of kin"; Integer)
        {

            // CalcFormula = Count(Table60121 WHERE(Field2 = FIELD("No.")));
            // FieldClass = FlowField;  -- parked with the CalcFormula above; field is Normal (always 0/blank) until restored
        }
        field(50032; Beneficiary; Integer)
        {
        }
        field(50033; "Training attended"; Integer)
        {

            // CalcFormula = Count(Table60149 WHERE(Field3 = FIELD("No."),
            // Field8 = CONST(true)));
            Caption = 'No. of Trainings Attended';
            Editable = false;
            // FieldClass = FlowField;  -- parked with the CalcFormula above; field is Normal (always 0/blank) until restored
        }
        field(50034; "Separation details"; Integer)
        {

            // CalcFormula = Count(Table60129 WHERE(Field2 = FIELD("No."),
            // Field13 = FILTER("2")));
            // FieldClass = FlowField;  -- parked with the CalcFormula above; field is Normal (always 0/blank) until restored
        }
        field(50035; "Line Maganer ID"; Code[20])
        {
            TableRelation = "HR Employees"."No." WHERE("Global Dimension 1 Code" = FIELD("Global Dimension 1 Code"),
                                                        "Global Dimension 2 Code" = FIELD("Global Dimension 2 Code"));
            //This property is currently not supported
            //TestTableRelation = true;
            ValidateTableRelation = false;

            trigger OnValidate()
            begin
                if HREmp.Get("Line Maganer ID") then begin
                    "Line Manager Name" := HREmp."Full Name";

                    UserSetup.SetRange(UserSetup."User ID", "User ID");
                    if UserSetup.FindFirst then begin
                        UserSetup."Approver ID" := HREmp."User ID";
                        UserSetup."E-Mail" := "Company E-Mail";
                        UserSetup.Modify;
                    end;
                end else begin
                    "Line Manager Name" := '';
                    UserSetup.SetRange(UserSetup."User ID", "User ID");
                    if UserSetup.FindFirst then begin
                        UserSetup."Approver ID" := '';
                        UserSetup."E-Mail" := '';
                        UserSetup.Modify;
                    end;
                end;
            end;
        }
        field(50036; "Activity Target Group"; Option)
        {
            OptionCaption = ' ,All Employees,Only Supervisors,Best Performers,Management Team,Certain Team/Department/Branch/Region,HoDs,All Business Heads,New Joiners,Others';
            OptionMembers = " ","All Employees","Only Supervisors","Best Performers","Management Team","Certain Team/Department/Branch/Region",HoDs,"All Business Heads","New Joiners",Others;
        }
        field(50037; "Performance Appraisal"; Integer)
        {

            // CalcFormula = Count(Table60093 WHERE(Field12 = FIELD("No.")));
            Caption = 'No. of Performance appraisals';
            Editable = false;
            // FieldClass = FlowField;  -- parked with the CalcFormula above; field is Normal (always 0/blank) until restored
        }
        field(50038; "No. of Promotions and Transfer"; Integer)
        {

            // CalcFormula = Count(Table60157 WHERE(Field4 = FIELD("No."),
            // Field2 = CONST('1')));
            Caption = 'No. of Promotions';
            Editable = false;
            // FieldClass = FlowField;  -- parked with the CalcFormula above; field is Normal (always 0/blank) until restored
        }
        field(50039; "No. of Successions Planned"; Integer)
        {

            // CalcFormula = Count(Table60162 WHERE(Field3 = FIELD("No.")));
            Editable = false;
            // FieldClass = FlowField;  -- parked with the CalcFormula above; field is Normal (always 0/blank) until restored
        }
        field(50040; "No. of Disciplinary Cases"; Integer)
        {

            // CalcFormula = Count(Table60127 WHERE(Field24 = FIELD("No.")));
            Editable = false;
            // FieldClass = FlowField;  -- parked with the CalcFormula above; field is Normal (always 0/blank) until restored
        }
        field(50041; "No. of Trainings Invited"; Integer)
        {

            // CalcFormula = Count(Table60149 WHERE(Field3 = FIELD("No.")));
            Editable = false;
            // FieldClass = FlowField;  -- parked with the CalcFormula above; field is Normal (always 0/blank) until restored
        }
        field(50042; "No. of Location Transfers"; Integer)
        {

            // CalcFormula = Count(Table60157 WHERE(Field4 = FIELD("No."),
            // Field2 = CONST('2')));
            Editable = false;
            // FieldClass = FlowField;  -- parked with the CalcFormula above; field is Normal (always 0/blank) until restored
        }
        field(50043; "No. of Department Transfers"; Integer)
        {

            // CalcFormula = Count(Table60157 WHERE(Field4 = FIELD("No."),
            // Field2 = CONST('3')));
            Editable = false;
            // FieldClass = FlowField;  -- parked with the CalcFormula above; field is Normal (always 0/blank) until restored
        }
        field(50044; "Individual Development Plan"; Integer)
        {

            // CalcFormula = Count(Table60165 WHERE(Field3 = FIELD("No.")));
            Editable = false;
            // FieldClass = FlowField;  -- parked with the CalcFormula above; field is Normal (always 0/blank) until restored
        }
        field(50045; "Successful Job Application"; Integer)
        {

            // CalcFormula = Count(Table60005 WHERE(Field66 = FIELD("No.")));
            Editable = false;
            // FieldClass = FlowField;  -- parked with the CalcFormula above; field is Normal (always 0/blank) until restored
        }
        field(50046; "No. of Exits"; Integer)
        {

            // CalcFormula = Count(Table60129 WHERE(Field2 = FIELD("No.")));
            Editable = false;
            // FieldClass = FlowField;  -- parked with the CalcFormula above; field is Normal (always 0/blank) until restored
        }
        field(50047; "Compassionate Leave Account"; Integer)
        {
        }
        field(50048; "Reason for Leaving the Company"; Text[50])
        {
        }
        field(50049; "Tax ID No."; Code[20])
        {
        }
        field(50050; "Notification Period (Days)"; Integer)
        {
        }
        field(50051; "Line Manager Name"; Text[50])
        {
        }
        field(50052; "Current Date"; Date)
        {
        }
        field(50053; "Department Name"; Text[70])
        {
        }
        field(50054; "Branch Name"; Text[70])
        {
        }
        field(50055; "Type of ID"; Text[50])
        {

            // TableRelation = Table60110;
        }
        field(50056; "Communicate Birthday"; Option)
        {
            OptionMembers = " ",No,Yes;
        }
        field(50057; "Leave Entries Created"; Boolean)
        {
        }
        field(50058; "Insurance House"; Code[20])
        {
            TableRelation = "prInstitutional Membership"."Institution No" WHERE("Group No" = CONST('INSURANCE'));
        }
        field(50059; "Classfication Leave Days"; Integer)
        {
        }
        field(50060; "Medical Sch. Hospital Code"; Code[20])
        {
        }
        field(50061; "Hospital Address"; Text[80])
        {
        }
    }

    keys
    {
        key(Key1; "No.")
        {
            Clustered = true;
        }
        key(Key2; "First Name")
        {
        }
        key(Key3; "Middle Name")
        {
        }
        key(Key4; "Last Name")
        {
        }
    }

    fieldgroups
    {
        fieldgroup(DropDown; "No.", "First Name", "Last Name")
        {
        }
    }

    trigger OnInsert()
    begin
        // if "No." = '' then begin
        // HrSetup.RESET;
        // HrSetup.GET;
        // HrSetup.TESTFIELD(HrSetup."Employee Nos.");
        // NoSeriesMgt.InitSeries(HrSetup."Employee Nos.", xRec."No. Series", 0D, "No.", "No. Series");
        // end;
    end;

    trigger OnModify()
    begin
        "Last Date Modified" := Today;
    end;

    trigger OnRename()
    begin
        "Last Date Modified" := Today;
    end;

    var
        Res: Record Resource;
        PostCode: Record "Post Code";
        SalespersonPurchaser: Record "Salesperson/Purchaser";
        NoSeriesMgt: Codeunit "No. Series";
        i: Integer;
        EmailString: Text[90];
        OK: Boolean;
        User: Record "User Setup";
        ERROR1: Label 'Employee Career History Starting Information already exist.';
        MSG1: Label 'Employee Career History Starting Information successfully created.';
        ReasonDiaglog: Dialog;
        SalaryGrades: Record "Salary Grades";
        EmpQualification: Record "Employee Qualification";
        PayStartDate: Date;
        PayPeriodText: Text[30];
        ToD: Date;
        CurrentMonth: Date;
        // HrSetup: Record Table60040;
        SalCard: Record "prSalary Card";
        objPayrollPeriod: Record "prPayroll Periods";
        EmpTrans: Record "prEmployee Transactions";
        EmpTransR: Record "prEmployee Transactions";
        UserSelection: Codeunit "User Selection";
        UserRec: Record User;
        DimVal: Record "Dimension Value";
        // objJobs: Record Table60001;
        HREmp: Record "HR Employees";
        EmpFullName: Text;
        SPACER: Label ' ';
        yDOB: Integer;
        yTODAY: Integer;
        noYrsToRetirement: Integer;
        RetirementYear: Integer;
        AppAge: Integer;
        RetirementYear2: Text;
        Dates: Codeunit prPayrollProcessing;
        Dimn: Record "Dimension Value";
        RetirementDate: Date;
        dDOB: Integer;
        mDOB: Integer;
        DaystoRetirement: Text;
        Pos: Integer;
        SalGrade: Record "Salary Grades";
        SalNotch: Record "Salary Notch";
        NotchTrans: Record "Salary Step/Notch Transactions";
        UserSetup: Record "User Setup";
        // HRMedicalSchemes: Record Table60067;  
        // HRLeavePeriods: Record Table60026;  
        AllocationDone: Boolean;
        // HRLeaveTypes: Record Table60022;  
        // HRLeaveLedger: Record Table60028;  
        LeaveEntryType: Option Postive,Negative,Reimbursement;
        // HRJournalLine: Record Table60035;  
        PostingDescription: Text;
        BatchName: Option POSITIVE,NEGATIVE;
        JournalTemplate: Code[20];
        LeaveTypeFilter: Text;
    //  HRLeaveJournalBatch: Record Table60025;  
    //  HRLeaveJournalPage: Page Page60043;  
    //  HRLvType: Record Table60022;  
    //  HRLookupValues: Record Table60042;  


    procedure AssistEdit(OldEmployee: Record "HR Employees"): Boolean
    begin
    end;


    procedure FullName(): Text[100]
    begin
        if "Middle Name" = '' then
            exit("Known As" + ' ' + "Last Name")
        else
            exit("Known As" + ' ' + "Middle Name" + ' ' + "Last Name");
    end;


    procedure CurrentPayDetails()
    begin
    end;


    procedure UpdtResUsersetp(var HREmpl: Record "HR Employees")
    var
        Res: Record Resource;
        Usersetup: Record "User Setup";
    begin
        /*
        ContMgtSetup.GET;
        IF ContMgtSetup."Customer Integration" =
           ContMgtSetup."Customer Integration"::"No Integration"
        THEN
          EXIT;
        */
        /*
        Res.SETCURRENTKEY("No.");
        Res.SETRANGE("No.",HREmpl."Resource No.");
        IF Res.FIND('-') THEN BEGIN
          Res."Global Dimension 1 Code" := HREmpl."Department Code";
          Res."Global Dimension 2 Code" := HREmpl.Office;
          Res.MODIFY;
        END;
        
        IF Usersetup.GET(HREmpl."User ID") THEN BEGIN
          Usersetup.Department := HREmpl."Department Code";
          Usersetup.Office := HREmpl.Office;
          Usersetup.MODIFY;
        END;
        */

    end;


    procedure SetEmployeeHistory()
    begin
    end;


    procedure GetPayPeriod()
    begin
    end;

    local procedure fn_FullName()
    begin
        "Full Name" := "First Name" + ' ' + "Middle Name" + ' ' + "Last Name";
    end;

    local procedure CalcContractEndDate(): Date
    begin
        // Returns 0D until it is imported, so Contract End Date stays blank.
        //
        // if not HRLookupValues.GET(HRLookupValues.Type::"4", "Contract Type") then
        //     exit(0D);
        // case HRLookupValues."Contract Period" of
        //     0: DateExpr := '<' + Format(HRLookupValues."Contract Length") + 'D>';
        //     1: DateExpr := '<' + Format(HRLookupValues."Contract Length") + 'M>';
        //     2: DateExpr := '<' + Format(HRLookupValues."Contract Length") + 'Y>';
        //     3: exit("Retirement date");
        // end;
        // exit(CalcDate(DateExpr, "Date Of Joining the Company") - 1);
        exit(0D);
    end;

    local procedure CreateLeaveEntry()
    begin
        // var
        // HRLeaveEntries: Record Table60028;
        // HRLeaveTypes: Record Table60022;
        // HRSetup: Record Table60040;
        // intEntryNo: Integer;
        // HRLookup: Record Table60042;
        // begin
        // if not Confirm('leave entry will be created for employee, click ok to continue', false) then
        // exit
        // else begin
        // intEntryNo := 0;
        // TestField("Employee Classification");
        // HRLeaveEntries.RESET;
        // HRLeaveEntries.SETRANGE(HRLeaveEntries."Entry No.");
        // if HRLeaveEntries.FIND('+') then intEntryNo := HRLeaveEntries."Entry No.";
        //
        // intEntryNo := intEntryNo + 1;
        //
        // HRLeaveEntries.INIT;
        // HRLeaveEntries."Entry No." := intEntryNo;
        // HRLeaveEntries."Staff No." := "No.";
        // HRLeaveEntries."Staff Name" := "Full Name";
        // HRLeaveEntries."Posting Date" := Today;
        // HRLeaveEntries."Leave Entry Type" := HRLeaveEntries."Leave Entry Type"::"0";
        // //HRLeaveEntries."Leave Approval Date":="Application Date";
        // HRLeaveEntries."Document No." := 'LveEntry';
        // HRLeaveEntries."External Document No." := "No.";
        // HRLeaveEntries."Job ID" := "Job Title";
        // HRLeaveEntries."No. of days" := Round((Date2DMY("Date Of Joining the Company", 2) / 12) * "Classfication Leave Days", 1);
        // HRLeaveEntries."Leave Type" := HRLeaveTypes.Code;
        //
        // //HRLeaveEntries."Leave Start Date":="Leave Start Date";
        // HRLeaveEntries."Leave Posting Description" := 'Leave Allocation';
        // //HRLeaveEntries."Leave End Date":="End Date";
        // //HRLeaveEntries."Leave Return Date":="Leave End Date";
        // HRLeaveEntries."User ID" := "User ID";
        // //HRLeaveEntries."Leave Type":="Leave Type";
        // HRSetup.GET;
        // HRLeaveEntries."Leave Period" := HRSetup."Leave Period";
        // if HRLeaveEntries.INSERT then
        // "Leave Entries Created" := true;
        // "Total (Leave Days)" := Round((Date2DMY("Date Of Joining the Company", 2) / 12) * HRLeaveTypes.Days, 1);
        // Modify;
        // end;
    end;
}


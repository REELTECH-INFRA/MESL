report 50026 "Email PayslipS"
{
    ProcessingOnly = true;

    dataset
    {
        dataitem("HR-Employee"; "HR-Employee")
        {
            DataItemTableView = WHERE(Status = CONST(Active));

            // trigger OnAfterGetRecord()
            // begin

            //     HREmployee.Reset;
            //     HREmployee.SetRange(HREmployee."No.", "HR-Employee"."No.");
            //     if HREmployee.FindFirst then begin
            //         if HREmployee."Company E-Mail" = '' then
            //             Error('Email address has to be specified in Employee %1', HREmployee."No.");



            //         if "Selected Period" = 0D then Error(' Kindly select a period to continue ');

            //         objPayrollPeriod.Reset;
            //         objPayrollPeriod.SetRange(objPayrollPeriod."Chosen To Send", true);
            //         if objPayrollPeriod.Find('-') then begin
            //             objPayrollPeriod."Chosen To Send" := false;
            //             objPayrollPeriod.Modify;
            //         end;

            //         objPayrollPeriod.Reset;
            //         objPayrollPeriod.SetRange(objPayrollPeriod."Date Opened", "Selected Period");
            //         if objPayrollPeriod.Find('-') then begin
            //             objPayrollPeriod."Chosen To Send" := true;
            //             objPayrollPeriod.Modify;
            //         end;


            //         HR.Reset;
            //         HR.SetRange(HR."No.", HREmployee."No.");
            //         HR.SetRange(HR."Current Month Filter", "Selected Period");
            //         if HR.Find('-') then begin
            //             repeat

            //                 if Exists(Filename) then
            //                     Erase(Filename);

            //                 if PayslipReportToPrint = 0 then
            //                     PayslipReportToPrint := 50019;
            //                 EmailSetup.Reset;
            //                 EmailSetup.SetFilter(EmailSetup."Email Type", '%1', EmailSetup."Email Type"::Payslip);
            //                 if EmailSetup.FindFirst then begin

            //                     Filename := EmailSetup."Path to Save Report" + 'Payslip.pdf';
            //                     REPORT.SaveAsPdf(PayslipReportToPrint, Filename, HR);

            //                     Clear(EmailMessage);
            //                     EmailMessage.Create(HR."Company E-Mail", 'Payslip', '', true);
            //                     //EmailMessage.AppendToBody('<br><br>');
            //                     //EmailMessage.AppendToBody('Dear' + ' ' + HR."First Name" + ' ' + HR."Middle Name" + ' ' + HR."Last Name" + ',');
            //                     //EmailMessage.AppendToBody('<br><br>');
            //                     //EmailMessage.AppendToBody(EmailSetup."Payslip Message");
            //                     //EmailMessage.AppendToBody('<br><br>');

            //                     AttachmentFile.Open(Filename);
            //                     AttachmentFile.CreateInStream(AttachmentStream);
            //                     EmailMessage.AddAttachment(CopyStr(HR."No." + ' Payslip.pdf', 1, 250), 'application/pdf', AttachmentStream);
            //                     AttachmentFile.Close();

            //                     if not EmailMgt.Send(EmailMessage, Enum::"Email Scenario"::Default) then
            //                         SendFailures += 1;

            //                     if Exists(Filename) then
            //                         Erase(Filename);

            //                 end;

            //             until HR.Next = 0;
            //         end;
            //     end;
            // end;


            trigger OnAfterGetRecord()
            var
                TempBlob: Codeunit "Temp Blob";
                ReportOutStream: OutStream;
                PayslipInStream: InStream;
                EmployeeRecRef: RecordRef;
            begin
                HREmployee.Reset();
                HREmployee.SetRange("No.", "HR-Employee"."No.");

                if HREmployee.FindFirst() then begin
                    if HREmployee."Company E-Mail" = '' then
                        Error(
                            'Email address has to be specified in Employee %1',
                            HREmployee."No.");

                    if "Selected Period" = 0D then
                        Error('Kindly select a period to continue.');

                    objPayrollPeriod.Reset();
                    objPayrollPeriod.SetRange("Chosen To Send", true);

                    if objPayrollPeriod.FindFirst() then begin
                        objPayrollPeriod."Chosen To Send" := false;
                        objPayrollPeriod.Modify();
                    end;

                    objPayrollPeriod.Reset();
                    objPayrollPeriod.SetRange("Date Opened", "Selected Period");

                    if objPayrollPeriod.FindFirst() then begin
                        objPayrollPeriod."Chosen To Send" := true;
                        objPayrollPeriod.Modify();
                    end;

                    HR.Reset();
                    HR.SetRange("No.", HREmployee."No.");
                    HR.SetRange("Current Month Filter", "Selected Period");

                    if HR.FindSet() then begin
                        repeat
                            if PayslipReportToPrint = 0 then
                                PayslipReportToPrint := 50019;

                            EmailSetup.Reset();
                            EmailSetup.SetRange(
                                "Email Type",
                                EmailSetup."Email Type"::Payslip);

                            if EmailSetup.FindFirst() then begin

                                // Generate PDF in memory
                                Clear(TempBlob);
                                Clear(ReportOutStream);
                                Clear(PayslipInStream);
                                Clear(EmployeeRecRef);

                                TempBlob.CreateOutStream(ReportOutStream);

                                // Retain employee and payroll period filters
                                EmployeeRecRef.GetTable(HR);

                                Report.SaveAs(
                                    PayslipReportToPrint,
                                    '',
                                    ReportFormat::Pdf,
                                    ReportOutStream,
                                    EmployeeRecRef);

                                // Read generated PDF
                                TempBlob.CreateInStream(PayslipInStream);

                                // Create email
                                Clear(EmailMessage);

                                EmailMessage.Create(
                                    HR."Company E-Mail",
                                    'Payslip',
                                    '',
                                    true);

                                // Attach PDF directly from stream
                                EmailMessage.AddAttachment(
                                    CopyStr(HR."No." + ' Payslip.pdf', 1, 250),
                                    'application/pdf',
                                    PayslipInStream);

                                // Send email
                                if not EmailMgt.Send(
                                    EmailMessage,
                                    Enum::"Email Scenario"::Default)
                                then
                                    SendFailures += 1;

                                EmployeeRecRef.Close();
                            end;

                        until HR.Next() = 0;
                    end;
                end;
            end;

            trigger OnPostDataItem()
            begin
                if SendFailures = 0 then
                    Message('Email Sent Successfully!')
                else
                    Message('%1 payslip email(s) could not be sent. Check the Email Outbox.', SendFailures);
            end;

            trigger OnPreDataItem()
            begin
                //IF EmployeeCode = '' THEN BEGIN ERROR
                //('Insert Employee code');
                //END;
            end;
        }
    }

    requestpage
    {

        layout
        {
            area(content)
            {
                field(EmployeeCode; EmployeeCode)
                {
                    Caption = 'Employee Code';
                    TableRelation = "HR-Employee";
                    ApplicationArea = All;
                }
                field("Selected Period"; "Selected Period")
                {
                    TableRelation = "prPayroll Periods";
                    ApplicationArea = All;
                }
            }
        }

        actions
        {
        }
    }

    labels
    {
    }

    var
        Filename: Text[50];
        EmailMessage: Codeunit "Email Message";
        EmailMgt: Codeunit Email;
        AttachmentFile: File;
        AttachmentStream: InStream;
        SendFailures: Integer;
        HR: Record "HR-Employee";
        "Selected Period": Date;
        objPayrollPeriod: Record "prPayroll Periods";
        PayslipReportToPrint: Integer;
        Payslip: Text[20];
        HREmployee: Record "HR-Employee";
        EmployeeCode: Code[10];
        EmailSetup: Record "Email Setups";
        Attachement: Text;
}


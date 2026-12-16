report 50031 "Send Payslip Emails1"
{
    DefaultLayout = RDLC;
    RDLCLayout = './Report/SendPayslipEmails1.rdlc';

    dataset
    {
        dataitem("HR-Employee"; "HR-Employee")
        {
            DataItemTableView = WHERE(Status = CONST(Active), "E-Mail" = FILTER(<> ''));
            RequestFilterFields = "No.", "Location/Division Code";

            // trigger OnAfterGetRecord()
            // begin
            //     //cyrus

            //     /*
            //     "HR-Employee".RESET;
            //     IF "HR-Employee"."E-Mail"='' THEN
            //     ERROR('Email address has to be specified in Employee %1',"HR-Employee"."No.");
            //      */

            //     // BC25: SMTP Mail Setup is gone - the sender is whatever Email Account
            //     // is configured for the Default email scenario (Setup Email in the client).

            //     objPayrollPeriod.Reset;
            //     objPayrollPeriod.SetRange(objPayrollPeriod."Chosen To Send", true);
            //     if objPayrollPeriod.Find('-') then begin
            //         objPayrollPeriod."Chosen To Send" := false;
            //         objPayrollPeriod.Modify;
            //     end;

            //     objPayrollPeriod.Reset;
            //     objPayrollPeriod.SetRange(objPayrollPeriod."Date Opened", SelectedPeriod);
            //     if objPayrollPeriod.Find('-') then begin
            //         objPayrollPeriod."Chosen To Send" := true;
            //         objPayrollPeriod.Modify;
            //     end;


            //     HRX.Reset;
            //     HRX.SetFilter(HRX."No.", "HR-Employee"."No.");
            //     HRX.SetFilter(HRX."Current Month Filter", '%1', SelectedPeriod);
            //     if HRX.Find('-') then begin
            //         repeat

            //             if Exists(Filename) then
            //                 Erase(Filename);

            //             //Filename := '\\MESL\PaySlipFolder\' + HRX."No." + '.PDF';
            //             Filename := 'C:\PaySlipFolder\ ' + HRX."No." + '.PDF';
            //             REPORT.SaveAsPdf(REPORT::prPaySlip2, Filename, HRX);
            //             /*CLEAR(EmployeePayslip);
            //             EmployeePayslip.USEREQUESTPAGE(FALSE);
            //             EmployeePayslip.SETTABLEVIEW(HRX);

            //             EmployeePayslip.SAVEASPDF(Filename);*/
            //             //REPORT.SAVEASHTML(REPORT::prPaySlip3Mails,Filename,HR);
            //             Clear(EmailMessage);
            //             EmailMessage.Create(HRX."E-Mail", 'Payslip', '', true);
            //             //EmailMessage.AppendToBody('*******************************');
            //             //EmailMessage.AppendToBody('<br><br>');
            //             //EmailMessage.AppendToBody('Dear Sir/Madam');
            //             //EmailMessage.AppendToBody('<br><br>');
            //             //EmailMessage.AppendToBody('Please find attached your payslip');
            //             //EmailMessage.AppendToBody('<br><br>');
            //             //EmailMessage.AppendToBody('Thanks & Regards');
            //             //EmailMessage.AppendToBody('<br><br>');
            //             //EmailMessage.AppendToBody('<HR>');
            //             //EmailMessage.AppendToBody('This is a system generated mail.');
            //             //EmailMessage.AppendToBody('<br><br>');
            //             //EmailMessage.AppendToBody('All Enquires regarding wages should be sent to HR Department');
            //             //EmailMessage.AppendToBody('<br><br>');

            //             AttachmentFile.Open(Filename);
            //             AttachmentFile.CreateInStream(AttachmentStream);
            //             EmailMessage.AddAttachment(CopyStr(HRX."No." + '.pdf', 1, 250), 'application/pdf', AttachmentStream);
            //             AttachmentFile.Close();

            //             EmailMgt.Send(EmailMessage, Enum::"Email Scenario"::Default);
            //             Incr += 1;

            //             if Exists(Filename) then
            //                 Erase(Filename);


            //         until HRX.Next = 0
            //     end;

            // end;

            trigger OnAfterGetRecord()
            var
                TempBlob: Codeunit "Temp Blob";
                ReportOutStream: OutStream;
                PayslipInStream: InStream;
                EmployeeRecRef: RecordRef;
            begin
                objPayrollPeriod.Reset();
                objPayrollPeriod.SetRange("Chosen To Send", true);

                if objPayrollPeriod.FindFirst() then begin
                    objPayrollPeriod."Chosen To Send" := false;
                    objPayrollPeriod.Modify();
                end;

                objPayrollPeriod.Reset();
                objPayrollPeriod.SetRange("Date Opened", SelectedPeriod);

                if objPayrollPeriod.FindFirst() then begin
                    objPayrollPeriod."Chosen To Send" := true;
                    objPayrollPeriod.Modify();
                end;

                HRX.Reset();
                HRX.SetRange("No.", "HR-Employee"."No.");
                HRX.SetRange("Current Month Filter", SelectedPeriod);

                if HRX.FindSet() then begin
                    repeat
                        // Initialize PDF streams
                        Clear(TempBlob);
                        Clear(ReportOutStream);
                        Clear(PayslipInStream);
                        Clear(EmployeeRecRef);

                        TempBlob.CreateOutStream(ReportOutStream);

                        // Retain employee and payroll period filters
                        EmployeeRecRef.GetTable(HRX);

                        // Generate payslip PDF in memory
                        Report.SaveAs(
                            Report::prPaySlip2,
                            '',
                            ReportFormat::Pdf,
                            ReportOutStream,
                            EmployeeRecRef);

                        // Create attachment stream
                        TempBlob.CreateInStream(PayslipInStream);

                        // Create email message
                        Clear(EmailMessage);

                        EmailMessage.Create(
                            HRX."E-Mail",
                            'Payslip',
                            '',
                            true);

                        // Attach generated PDF
                        EmailMessage.AddAttachment(
                            CopyStr(HRX."No." + '.pdf', 1, 250),
                            'application/pdf',
                            PayslipInStream);

                        // Send email

                        //     if EmailMgt.Send(
                        //     EmailMessage,
                        //     Enum::"Email Scenario"::Default)
                        // then
                        //                             Incr += 1;
                        EmailMgt.Send(
                            EmailMessage,
                            Enum::"Email Scenario"::Default);

                        Incr += 1;

                        EmployeeRecRef.Close();

                    until HRX.Next() = 0;
                end;
            end;

            trigger OnPostDataItem()
            begin
                Message(SuccessMail, Incr);
            end;

            trigger OnPreDataItem()
            begin
                //MESSAGE('Period %1',"Selected Period");
                if SelectedPeriod = 0D then Error(' Kindly select a period to continue ');
                Incr := 0;
            end;
        }
    }

    requestpage
    {

        layout
        {
            area(content)
            {
                field("Choose a period"; SelectedPeriod)
                {
                    ApplicationArea = All;
                    Caption = 'Choose a period';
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
        Filename: Text[70];
        // BC25: replaced "SMTP Mail Setup" / "SMTP Mail" with the Email module.
        EmailMessage: Codeunit "Email Message";
        EmailMgt: Codeunit Email;
        AttachmentFile: File;
        AttachmentStream: InStream;
        HRX: Record "HR-Employee";
        SelectedPeriod: Date;
        objPayrollPeriod: Record "prPayroll Periods";
        EmployeePayslip: Report prPaySlip2;
        Incr: Integer;
        SuccessMail: Label '%1 Payslip E-mail(s) sent.';
}


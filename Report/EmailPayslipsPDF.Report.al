report 50014 "Email Payslips PDF"

{

    DefaultLayout = RDLC;

    RDLCLayout = './Report/EmailPayslipsPDF.rdlc';

    dataset

    {

        dataitem("HR-Employee"; "HR-Employee")

        {

            DataItemTableView = WHERE(Status = CONST(Active), "E-Mail" = FILTER(<> ''));

            RequestFilterFields = "No.", "Current Month Filter", "E-Mail", "Location/Division Code";

            column(No; "HR-Employee"."No.")

            {

            }

            // trigger OnAfterGetRecord()

            // begin

            //     //cyrus

            //     /*

            //     "HR-Employee".RESET;

            //     IF "HR-Employee"."E-Mail"='' THEN

            //     ERROR('Email address has to be specified in Employee %1',"HR-Employee"."No.");

            //      */

            //     // BC25: "SMTP Mail Setup" no longer exists. The sender is whichever Email

            //     // Account is assigned to the Default email scenario (Setup Email in the client),

            //     // so "Sender Name" / "Sender Address" on Email Setups no longer drive it.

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


            //     HR.Reset;

            //     HR.SetRange(HR."No.", "HR-Employee"."No.");

            //     HR.SetRange(HR."Current Month Filter", SelectedPeriod);

            //     if HR.Find('-') then begin

            //         repeat

            //             if Exists(Filename) then

            //                 Erase(Filename);

            //             //prPostingGroup.GET("HR-Employee"."Posting Group");

            //             //PayslipReportToPrint :=prPostingGroup."Payslip Report";

            //             if PayslipReportToPrint = 0 then

            //                 PayslipReportToPrint := 50018;

            //             // BC25: NAV table 60039 (Email Parameters) was not carried over.

            //             // Its role is filled by "Email Setups" (50031), keyed on "Email Type".

            //             EmailSetup.Reset;

            //             EmailSetup.SetRange(EmailSetup."Email Type", EmailSetup."Email Type"::Payslip);

            //             if EmailSetup.FindFirst then begin

            //                 Filename := EmailSetup."Path to Save Report" + 'Payslip.pdf';

            //                 //Filename:= 'Payslip.pdf';

            //                 REPORT.SaveAsPdf(PayslipReportToPrint, Filename, HR);

            //                 Clear(EmailMessage);

            //                 EmailMessage.Create(HR."Company E-Mail", 'Payslip', '', true);

            //                 //EmailMessage.AppendToBody('<br><br>');

            //                 //EmailMessage.AppendToBody('Dear' + ' ' + HR."First Name" + ' ' + HR."Middle Name" + ' ' + HR."Last Name" + ',');

            //                 //EmailMessage.AppendToBody('<br><br>');

            //                 // NAV had Body / "Body 2" / "Body 3" and a Bcc address on table 60039.

            //                 // "Email Setups" carries a single "Payslip Message" and no Bcc, so the

            //                 // three paragraphs collapse into one and the Bcc is dropped. Add the

            //                 // fields to table 50031 if the extra paragraphs are still wanted.

            //                 //EmailMessage.AppendToBody(EmailSetup."Payslip Message");

            //                 //EmailMessage.AppendToBody('<br><br>');

            //                 AttachmentFile.Open(Filename);

            //                 AttachmentFile.CreateInStream(AttachmentStream);

            //                 EmailMessage.AddAttachment(CopyStr(HR."No." + ' Payslip.pdf', 1, 250), 'application/pdf', AttachmentStream);

            //                 AttachmentFile.Close();

            //                 if EmailMgt.Send(EmailMessage, Enum::"Email Scenario"::Default) then

            //                     Sent += 1

            //                 else

            //                     Failed += 1;

            //                 if Exists(Filename) then

            //                     Erase(Filename);

            //                 //MESSAGE('Passed through');

            //             end;

            //         until HR.Next = 0;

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

                HR.Reset();
                HR.SetRange("No.", "HR-Employee"."No.");
                HR.SetRange("Current Month Filter", SelectedPeriod);

                if HR.FindSet() then begin
                    repeat
                        if PayslipReportToPrint = 0 then
                            PayslipReportToPrint := 50018;

                        EmailSetup.Reset();
                        EmailSetup.SetRange(
                            "Email Type",
                            EmailSetup."Email Type"::Payslip);

                        if EmailSetup.FindFirst() then begin

                            // Initialize PDF streams
                            Clear(TempBlob);
                            Clear(ReportOutStream);
                            Clear(PayslipInStream);
                            Clear(EmployeeRecRef);

                            TempBlob.CreateOutStream(ReportOutStream);

                            // Retain employee and payroll period filters
                            EmployeeRecRef.GetTable(HR);

                            // Generate payslip PDF in memory
                            Report.SaveAs(
                                PayslipReportToPrint,
                                '',
                                ReportFormat::Pdf,
                                ReportOutStream,
                                EmployeeRecRef);

                            // Create attachment stream
                            TempBlob.CreateInStream(PayslipInStream);

                            // Create email message
                            Clear(EmailMessage);

                            EmailMessage.Create(
                                HR."Company E-Mail",
                                'Payslip',
                                '',
                                true);

                            // Attach payslip PDF
                            EmailMessage.AddAttachment(
                                CopyStr(
                                    HR."No." + ' Payslip.pdf',
                                    1,
                                    250),
                                'application/pdf',
                                PayslipInStream);

                            // Send email and update counters
                            if EmailMgt.Send(
                                EmailMessage,
                                Enum::"Email Scenario"::Default)
                            then
                                Sent += 1
                            else
                                Failed += 1;

                            EmployeeRecRef.Close();
                        end;

                    until HR.Next() = 0;
                end;
            end;

            trigger OnPreDataItem()

            begin

                if SelectedPeriod = 0D then Error(' Kindly select a period to continue ');

                Sent := 0;

                Failed := 0;

            end;

            trigger OnPostDataItem()

            begin

                Message(SentMsg, Sent, Failed);

            end;

        }

    }

    requestpage

    {

        layout

        {

            area(content)

            {

                field(SelectedPeriod; SelectedPeriod)

                {

                    Caption = 'Payroll Period';
                    ApplicationArea = All;

                    // NAV pointed this at table 39005506; the period table here is

                    // "prPayroll Periods" (50004), keyed on "Date Opened".

                    TableRelation = "prPayroll Periods";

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

        Filename: Text[250];

        // BC25: replaced "SMTP Mail Setup" / "SMTP Mail" with the Email module.

        EmailMessage: Codeunit "Email Message";

        EmailMgt: Codeunit Email;

        AttachmentFile: File;

        AttachmentStream: InStream;

        HR: Record "HR-Employee";

        SelectedPeriod: Date;

        objPayrollPeriod: Record "prPayroll Periods";

        PayslipReportToPrint: Integer;

        EmailSetup: Record "Email Setups";

        Sent: Integer;

        Failed: Integer;

        SentMsg: Label '%1 payslip e-mail(s) sent, %2 failed.';

}
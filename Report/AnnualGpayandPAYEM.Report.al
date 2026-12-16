report 50024 "Annual Gpay and PAYE M"
{
    DefaultLayout = RDLC;
    RDLCLayout = './Report/AnnualGpayandPAYEM.rdlc';

    dataset
    {
        dataitem("HR-Employee"; "HR-Employee")
        {
            column(No_HREmployeeR2; "HR-Employee"."No.")
            {
            }
            column(FirstName_HREmployeeR2; "HR-Employee"."First Name")
            {
            }
            column(MiddleName_HREmployeeR2; "HR-Employee"."Middle Name")
            {
            }
            column(LastName_HREmployeeR2; "HR-Employee"."Last Name")
            {
            }
            dataitem("prTransaction Codes"; "prTransaction Codes")
            {
                DataItemLink = "Employee Code Filter" = FIELD ("No.");
                DataItemTableView = WHERE ("Transaction Code" = FILTER ('GPAY' | 'PAYE'));
                column(CurrAmount_prTransactionCodesR2; "prTransaction Codes"."Curr. Amount")
                {
                }
                column(GrossPay; GPayAmount)
                {
                }
                column(PAYE; PAYEAmt)
                {
                }

                trigger OnAfterGetRecord()
                begin
                    "prTransaction Codes".CalcFields("prTransaction Codes"."Curr. Amount");
                    if "prTransaction Codes"."Transaction Code" = 'GPAY' then
                        GPayAmount := "prTransaction Codes"."Curr. Amount";

                    if "prTransaction Codes"."Transaction Code" = 'PAYE' then
                        PAYEAmt := "prTransaction Codes"."Curr. Amount";
                end;
            }

            trigger OnPreDataItem()
            begin
                CompanyInfo.Get;
                CompanyInfo.CalcFields(CompanyInfo.Picture);
            end;
        }
    }

    requestpage
    {

        layout
        {
        }

        actions
        {
        }
    }

    labels
    {
    }

    var
        GPayAmount: Decimal;
        PAYEAmt: Decimal;
        CompanyInfo: Record "Company Information";
}

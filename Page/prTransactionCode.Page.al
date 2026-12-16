page 50015 "prTransaction Code"
{
    PageType = Card;
    SourceTable = "prTransaction Codes";
    ApplicationArea = All;

    layout
    {
        area(content)
        {
            group(General)
            {
                Caption = 'General';
                field("Transaction Code"; Rec."Transaction Code")
                {
                }
                field("Transaction Name"; Rec."Transaction Name")
                {
                }
                field("Transaction Type"; Rec."Transaction Type")
                {
                }
                field(Frequency; Rec.Frequency)
                {
                    ValuesAllowed = Fixed, Varied, Quarterly, Annual;
                }
                field("Balance Type"; Rec."Balance Type")
                {
                    ValuesAllowed = None, Increasing, Reducing;
                }
                field("Amount Preference"; Rec."Amount Preference")
                {
                    ValuesAllowed = "Posted Amount", "Take Lower ", "Take Higher";
                }
                field(Type; Rec.Type)
                {
                }
                field("Is Cash"; Rec."Is Cash")
                {
                }
                field(Taxable; Rec.Taxable)
                {
                }
                field(Welfare; Rec.Welfare)
                {
                    Visible = false;
                }
                field("Leave Allowance"; Rec."Leave Allowance")
                {
                }
                field(Pension; Rec.Pension)
                {
                }
                field("FALSE"; Rec.Meal)
                {
                }
                field(Arrear; Rec.Arrear)
                {
                }
                field("Is Formula"; Rec."Is Formula")
                {
                }
                field(Formula; Rec.Formula)
                {
                }
                label(Control1102756053)
                {
                    CaptionClass = Text19025872;
                    ShowCaption = false;
                }
                field("Include Employer Deduction"; Rec."Include Employer Deduction")
                {
                }
                field("Employer Deduction"; Rec."Employer Deduction")
                {
                }
                field("Is Formula for employer"; Rec."Is Formula for employer")
                {
                }
                label(Control1102756054)
                {
                    CaptionClass = Text19080001;
                    ShowCaption = false;
                }
                field("Transaction Category"; Rec."Transaction Category")
                {
                    Visible = true;
                }
                field("Overtime Type"; Rec."Overtime Type")
                {
                }
                field("Pensure Arrears"; Rec."Pensure Arrears")
                {
                    Visible = false;
                }
                field(Exclude; Rec.Exclude)
                {
                    Caption = 'Exclude';
                    Visible = false;
                }
                group(Loans)
                {
                    Caption = 'Loans';
                    field("Special Transactions"; Rec."Special Transactions")
                    {
                        Caption = 'Loans';
                        ValuesAllowed = Ignore, "Staff Loan";
                    }
                    field("Nominal Interest Rate"; Rec."Nominal Interest Rate")
                    {
                        Caption = 'Interest Rate';
                    }
                    field("Effective Interest Loan"; Rec."Effective Interest Loan")
                    {
                    }
                    field("Repayment Method"; Rec."Repayment Method")
                    {
                        ValuesAllowed = Reducing, "Straight line", Amortized;
                    }
                    field("Related Transaction Code"; Rec."Related Transaction Code")
                    {
                        Visible = false;
                    }
                    field("Fringe Benefit"; Rec."Fringe Benefit")
                    {
                    }
                    field("Special Allowances"; Rec."Special Allowances")
                    {
                    }
                    field("Special Transactions4"; Rec."Special Transactions")
                    {
                        Caption = 'Special Transactions';
                        ValuesAllowed = "Life Insurance";
                    }
                }
                field("Non-Transactional"; Rec."Non-Transactional")
                {
                }
                field("GL Account"; Rec."GL Account")
                {
                }
                field(Subledger; Rec.Subledger)
                {
                    Caption = 'Posting to Subledger';
                }
                field(CustomerPostingGroup; Rec.CustomerPostingGroup)
                {
                    Caption = 'Debtor Posting Group';
                }
                field("IsCoop/LnRep"; Rec."IsCoop/LnRep")
                {
                    Caption = 'Is Loan/Coop';
                }
                field("Add to Relief"; Rec."Add to Relief")
                {
                }
                field("Prorate Absence"; Rec."Prorate Absence")
                {
                }
                field("Voluntary Contribution"; Rec."Voluntary Contribution")
                {
                }
                field("Annual Pay"; Rec."Annual Pay")
                {
                }
            }
            group("Other Set-Ups")
            {
                Caption = 'Other Set-Ups';
                Visible = false;
                group("Select one")
                {
                    Caption = 'Select one';
                    field("Special Transactions3"; Rec."Special Transactions")
                    {
                        Caption = 'Other Transactions';
                        ValuesAllowed = Ignore, "Defined Contribution", "Home Ownership Savings Plan", "Owner Occupier Interest", "Prescribed Benefit", "Salary Arrears", "Value of Quarters";
                    }
                }
                group(Control1102756068)
                {
                    Caption = 'Select one';
                    field("Deduct Premium"; Rec."Deduct Premium")
                    {
                    }
                }
                group("Coop Reporting")
                {
                    Caption = 'Coop Reporting';
                    field("IsCoop/LnRep2"; Rec."IsCoop/LnRep")
                    {
                        Caption = 'Coop Parameter';
                    }
                    field("coop parameters"; Rec."coop parameters")
                    {
                        DrillDown = false;
                    }
                }
            }
        }
    }

    actions
    {
    }

    var
        Text19025872: Label 'E.g ([005]+[020]*[24])/2268';
        Text19080001: Label 'E.g ([005]+[020]*[24])/2268';
}


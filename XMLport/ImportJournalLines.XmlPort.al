xmlport 50001 ImportJournalLines
{
    Format = VariableText;

    schema
    {
        textelement(Root)
        {
            tableelement("Gen. Journal Line"; "Gen. Journal Line")
            {
                XmlName = 'GenJnlLine';
                fieldelement(LineNo; "Gen. Journal Line"."Line No.")
                {
                }
                fieldelement(PostingDate; "Gen. Journal Line"."Posting Date")
                {
                }
                fieldelement(AccountType; "Gen. Journal Line"."Account Type")
                {
                }
                fieldelement(AccountNo; "Gen. Journal Line"."Account No.")
                {
                }
                fieldelement(DocNo; "Gen. Journal Line"."Document No.")
                {
                }
                fieldelement(Desc; "Gen. Journal Line".Description)
                {
                }
                fieldelement(CurrencyCode; "Gen. Journal Line"."Currency Code")
                {
                }
                fieldelement(Amount; "Gen. Journal Line".Amount)
                {
                }
                fieldelement(AmountLCY; "Gen. Journal Line"."Amount (LCY)")
                {
                }
                fieldelement(ExtDocNo; "Gen. Journal Line"."External Document No.")
                {
                }
                fieldelement(Division; "Gen. Journal Line"."Shortcut Dimension 1 Code")
                {
                }

                trigger OnAfterGetRecord()
                begin
                    //ProgressBar.UPDATE(1,"Gen. Journal Line"."Line No.");
                end;

                trigger OnBeforeInsertRecord()
                begin
                    "Gen. Journal Line"."Journal Template Name" := 'PAYMENTS';
                    "Gen. Journal Line"."Journal Batch Name" := 'DEFAULT';
                    "Gen. Journal Line"."Source Code" := 'PAYMENTJNL';

                    //ProgressBar.OPEN('Importing Transaction #1#######');
                end;
            }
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

    trigger OnPostXmlPort()
    begin
        //ProgressBar.CLOSE;
    end;

    var
        ProgressBar: Dialog;
}


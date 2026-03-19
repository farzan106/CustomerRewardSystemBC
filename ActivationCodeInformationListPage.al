page 50104 "Activation Code List"
{
    PageType = List;
    ApplicationArea = All;
    SourceTable = "Activation Code Information";
    Caption = 'Activation Code Information';
    UsageCategory = Lists;

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field(ActivationCode; Rec.ActivationCode)
                {
                    ApplicationArea = All;
                    Caption = 'Activation Code';
                }

                field("Date Activated"; Rec."Date Activated")
                {
                    ApplicationArea = All;
                }

                field("Expiration Date"; Rec."Expiration Date")
                {
                    ApplicationArea = All;
                }
            }
        }
    }
}
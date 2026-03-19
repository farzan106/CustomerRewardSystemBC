page 50102 "Reward Level Card"
{
    PageType = Card;
    ApplicationArea = All;
    SourceTable = "Reward Level";
    Caption = 'Reward Level';
    UsageCategory = Lists;

    layout
    {
        area(content)
        {
            group(General)
            {
                field("Reward Level"; Rec."Level")
                {
                    ApplicationArea = All;
                }

                field("Minimum Reward Points"; Rec."Minimum Reward Points")
                {
                    ApplicationArea = All;
                }

            }
        }
    }
}
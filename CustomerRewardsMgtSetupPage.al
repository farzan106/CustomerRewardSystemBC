page 50103 "Customer Rewards Setup"
{
    PageType = Card;
    ApplicationArea = All;
    SourceTable = "Customer Rewards Mgt Setup";
    Caption = 'Customer Rewards Setup';
    UsageCategory = Administration;

    layout
    {
        area(content)
        {
            group(General)
            {
                field("Primary Key"; Rec."Primary Key")
                {
                    ApplicationArea = All;
                    Editable = false;
                }

                field("Cust. Rew. Ext. Mgt. Cod. ID"; Rec."Cust. Rew. Ext. Mgt. Cod. ID")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the codeunit responsible for handling reward activation.';
                }
            }
        }
    }

    trigger OnOpenPage()
    begin
        if not Rec.Get('SETUP') then begin
            Rec.Init();
            Rec."Primary Key" := 'SETUP';
            Rec.Insert();
        end;
    end;
}
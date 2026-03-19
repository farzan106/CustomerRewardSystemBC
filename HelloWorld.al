// Welcome to your new AL extension.
// Remember that object names and IDs should be unique across all extensions.
// AL snippets start with t*, like tpageext - give them a try and happy coding!

pageextension 50100 CustomerListExt extends "Customer List"
{
    actions
    {
        addlast(Processing)
        {
            group("Customer Rewards")
            {
                Caption = 'Customer Rewards';
                Image = Customer;

                action("Reward Levels")
                {
                    ApplicationArea = All;
                    Image = CustomerRating;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;

                    trigger OnAction()
                    var
                        CustomerRewardsExtMgt: Codeunit "Customer Rewards Ext. Mgt";
                    begin
                        if CustomerRewardsExtMgt.IsCustomerRewardsActivated then
                            CustomerRewardsExtMgt.OpenRewardsLevelPage
                        else
                            CustomerRewardsExtMgt.OpenCustomerRewardsWizard;
                    end;
                }

                action("Rewards Setup")
                {
                    ApplicationArea = All;
                    Image = Setup;
                    Promoted = true;
                    PromotedCategory = Process;
                    RunObject = page "Customer Rewards Setup";
                }

                action("Activation Codes")
                {
                    ApplicationArea = All;
                    Image = CustomerRating;
                    Promoted = true;
                    PromotedCategory = Process;
                    RunObject = page "Activation Code List";
                }
            }
        }
    }

    trigger OnOpenPage();
    begin
        Message('App published: Hello world');
    end;
}
page 50002 MyPageAC
{
    PageType = Card;
    ApplicationArea = All;
    UsageCategory = Administration;
    SourceTable = MyTableA;
    
    layout
    {
        area(Content)
        {
            group(GroupName)
            {
                field(Entry_no; Rec.Entry_no)
                {
                    Caption = 'Entry No';
                    ApplicationArea = all;
                }
                field(Name; Rec.Name)
                {
                    ApplicationArea = all;
                }
            }
        }
    }
    
    actions
    {
        area(Processing)
        {
            action(messege)
            {
                
                trigger OnAction()
                begin
                    Message('this is card');
                end;
            }
        }
    }
    
    var
        myInt: Integer;
}
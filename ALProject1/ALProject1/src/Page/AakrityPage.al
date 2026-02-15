page 50001 MyPageA
{
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = MyTableA;
    CardPageId=MyPageAC;
    
    
    layout
    {
        area(Content)
        {
            repeater(Aakrity)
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
                    Message('hello from Aakrity page!');
                end;
            }
        }
    }
    
    var
        myInt: Integer;
}
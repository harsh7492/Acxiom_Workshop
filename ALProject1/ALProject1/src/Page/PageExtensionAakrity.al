pageextension 50001 MyExtension extends "Item Card"
{
    layout
    {
        // Add changes to page layout here
        addafter(Type){
             field(Aakrity;Rec.Aakrity){
                ApplicationArea=all;
             }
        }
        addafter(Description){
             field(Salary;Rec.Salary){
                ApplicationArea=all;
             }
        }
    }
    
    actions
    {
        // Add changes to page actions here
    }
    
    var
        myInt: Integer;
}
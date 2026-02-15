page 50003 MyPage
{
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = student;
    CardPageId=MyStudentCard;
    
    layout
    {
        area(Content)
        {
            repeater(Details)
            {
                field("Roll No";Rec."Roll No")
                {
                    Caption='Enter your roll no';
                    ApplicationArea=all;
                }
                field(Name;Rec.Name)
                {
                    Caption='Enter your name';
                    ApplicationArea=all;
                }
                field(Class;Rec.Class)
                {
                    Caption='Enter your class';
                    ApplicationArea=all;
                }
                field(City;Rec.City)
                {
                    Caption='Enter your city';
                    ApplicationArea=all;
                }
                field(Address;Rec.Address)
                {
                    Caption='Enter your address';
                    ApplicationArea=all;
                }
                field(Mobile;Rec.Mobile)
                {
                    Caption='Enter your mobile';
                    ApplicationArea=all;
                }
                field("Pin Code";Rec."Pin Code")
                {
                    Caption='Enter your pin cord';
                    ApplicationArea=all;
                }
                field("Father Name";Rec."Father Name")
                {
                    Caption='Enter your father name';
                    ApplicationArea=all;
                }
                field("Mother Name";Rec."Mother Name")
                {
                    Caption='Enter your mother name';
                    ApplicationArea=all;
                }
                field("Aadhar No";Rec."Aadhar No")
                {
                    Caption='Enter your aadhar no.';
                    ApplicationArea=all;
                }
                field(State;Rec.State)
                {
                    Caption='select your state';
                    ApplicationArea=all;
                    // trigger OnValidate()
                    //   var
                    //     qunit: Codeunit Custom_Codeunit;
                    //     begin
                    //         qunit.IntValidation();
                    //     end;
                }
                field("PAN No";Rec."PAN No")
                {
                    Caption='Enter your pan no.';
                    ApplicationArea=all;
                }
                field("Blood Group";Rec."Blood Group")
                {
                    Caption='Enter your blood group';
                    ApplicationArea=all;
                }
                field(Branch;Rec.Branch)
                {
                    Caption='select your branch';
                    ApplicationArea=all;
                }
                field(Year;Rec.Year)
                {
                    Caption='Enter your year';
                    ApplicationArea=all;
                }
                field(Sports;Rec.Sports)
                {
                    Caption='select sport';
                    ApplicationArea=all;
                }
                field(Gender;Rec.Gender)
                {
                    Caption='select gender';
                    ApplicationArea=all;
                }
                field("Food Type";Rec."Food Type")
                {
                    Caption='select food type';
                    ApplicationArea=all;
                }
                field(Disabilities;Rec.Disabilities)
                {
                    Caption='select one';
                    ApplicationArea=all;
                }
                field(Height;Rec.Height)
                {
                    Caption='enter height';
                    ApplicationArea=all;
                }
                field(Weight;Rec.Weight)
                {
                    Caption='enter weight';
                    ApplicationArea=all;
                }
                field(Skill;Rec.Skill)
                {
                    Caption='enter skill';
                    ApplicationArea=all;
                }
            }
        }
    }
    
    actions
    {
        area(Processing)
        {
            action(ActionName)
            {
                
                trigger OnAction()
                begin
                    
                end;
            }
        }
    }
    
    var
        myInt: Integer;
}
page 50322 Finance
{
    PageType = RoleCenter;

    layout
    {
        area(RoleCenter)
        {
            part(HeadlineRc; "Headline RC Finance")
            {
                ApplicationArea = All;
            }

        }
    }

    actions
    {
        area(Creation)
        {
            action(ActionBarAction)
            {
                // RunObject = Page ObjectName;
            }
        }
        area(Sections)
        {
            group(SectionsGroupName)
            {
                action(SectionsAction)
                {
                    // RunObject = Page ObjectName;
                }
            }
        }
        area(Embedding)
        {
            action(EmbeddingAction)
            {
                // RunObject = Page ObjectName;
            }
        }
    }
}
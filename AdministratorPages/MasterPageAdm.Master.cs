using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace FIlms.AdministratorPages
{
    public partial class MasterPageAdm : System.Web.UI.MasterPage
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void Menu1_MenuItemClick(object sender, MenuEventArgs e)
        {
            int MenuValue = int.Parse(Menu1.SelectedValue);
            switch (MenuValue)
            {
                case 1:Response.Redirect("~/AdministratorPages/ActorsAdm.aspx");break;
                case 2:Response.Redirect("~/AdministratorPages/DirectedByAdm.aspx");break;
                case 3: Response.Redirect("~/AdministratorPages/FilmsAdm"); break;
                case 4: Response.Redirect("~/AdministratorPages/SexAdm"); break;
                case 5: Response.Redirect("~/AdministratorPages/TypeUserAdm"); break;
                case 6: Response.Redirect("~/AdministratorPages/UsersAdm"); break;
                default:
                    break;
            }
        }
    }
}
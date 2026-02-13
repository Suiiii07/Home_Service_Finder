using System;
using System.Collections.Generic;
using System.IO;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.HtmlControls;
using System.Web.UI.WebControls;

namespace HomeServiceFinder.MasterPage
{
    public partial class Site1 : System.Web.UI.MasterPage
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            string page = System.IO.Path.GetFileName(Request.Path).ToLower();

            switch (page)
            {
                case "admindashbord.aspx":
                    lnkDashboard.Attributes["class"] = "active";
                    break;

                case "user.aspx":
                    lnkUsers.Attributes["class"] = "active";
                    break;

                case "serviceprovider.aspx":
                    lnkProviders.Attributes["class"] = "active";
                    break;

                case "Services.aspx":
                    //lnkManageService.Attributes["class"] = "active";
                    lnkManageService.Attributes["class"] = "active";
                    break;


                case "adminbookings.aspx":
                    lnkBookings.Attributes["class"] = "active";
                    break;
            }
            Response.Cache.SetCacheability(HttpCacheability.NoCache);
            Response.Cache.SetExpires(DateTime.UtcNow.AddHours(-1));
            Response.Cache.SetNoStore();
            Response.AppendHeader("Pragma", "no-cache");

        }
        protected void btnlogout_Click(object sender, EventArgs e)
        {
            Session.Abandon();
            Session.Clear();


            Response.Cache.SetCacheability(HttpCacheability.NoCache);
            Response.Cache.SetExpires(DateTime.UtcNow.AddHours(-1));
            Response.Cache.SetNoStore();
            Response.AppendHeader("Pragma", "no-cache");


            Response.Redirect("~/Pages/login_signup/loginPage.aspx");
        }
    }

    internal class sidebar
    {
    }
}
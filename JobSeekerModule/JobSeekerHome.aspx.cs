using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data.SqlClient;
using System.Data;
using System.IO;

namespace Job_Portal_2026.JobSeekerModule
{
    public partial class JobSeekerHome : System.Web.UI.Page
    {
        SqlConnection con = new SqlConnection("data source=DESKTOP-1KPUQ7T\\SQLEXPRESS01;initial catalog=Job_portal_2026;integrated security=true");
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                BindOneJobSeekers();
            }
        }
        public void BindOneJobSeekers()
        {
            con.Open();
            SqlCommand cmd = new SqlCommand("proc_jobseeker", con);
            cmd.CommandType = CommandType.StoredProcedure;
            cmd.Parameters.AddWithValue("@action", "OneJobSeekerjoin");
            cmd.Parameters.AddWithValue("@JobSeekerId", Session["JSID"]);
            SqlDataAdapter da = new SqlDataAdapter(cmd);
            DataTable dt = new DataTable();
            da.Fill(dt);
            con.Close();
            gvjobseekers.DataSource = dt;
            gvjobseekers.DataBind();
        }
    }
}
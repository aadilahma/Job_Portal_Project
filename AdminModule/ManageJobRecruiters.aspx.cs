using System;
using System.Collections.Generic;
using System.Data.SqlClient;
using System.Data;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data.SqlClient;
using System.Data;
using System.IO;

namespace Job_Portal_2026.AdminModule
{
    public partial class ManageJobRecruiters : System.Web.UI.Page
    {
        SqlConnection con = new SqlConnection("data source=DESKTOP-1KPUQ7T\\SQLEXPRESS01;initial catalog=Job_portal_2026;integrated security=true");
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                BindJobRecruiters();
            }
        }
        public void BindJobRecruiters()
        {
            con.Open();
            SqlCommand cmd = new SqlCommand("proc_jobRecruiter", con);
            cmd.CommandType = CommandType.StoredProcedure;
            cmd.Parameters.AddWithValue("@action", "JobRecruiterjoin");
            SqlDataAdapter da = new SqlDataAdapter(cmd);
            DataTable dt = new DataTable();
            da.Fill(dt);
            con.Close();
            gvjobrecruiter.DataSource = dt;
            gvjobrecruiter.DataBind();
        }
    }
}

using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data.SqlClient;
using System.Data;
using System.IO;

namespace Job_Portal_2026.JobRecruiterModule
{
    public partial class JobRecruiterJobPost : System.Web.UI.Page
    {
        SqlConnection con = new SqlConnection("data source=DESKTOP-1KPUQ7T\\SQLEXPRESS01;initial catalog=Job_portal_2026;integrated security=true");

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                BindJobProfile();
            }
        }
        public void BindJobProfile()
        {
            con.Open();
            SqlCommand cmd = new SqlCommand("select * from tblJobProfile", con);
            SqlDataAdapter da = new SqlDataAdapter(cmd);
            DataTable dt = new DataTable();
            da.Fill(dt);
            con.Close();
            ddljobprofile.DataValueField = "JobProfileId";
            ddljobprofile.DataTextField = "JobProfileName";
            ddljobprofile.DataSource = dt;
            ddljobprofile.DataBind();
            ddljobprofile.Items.Insert(0, new ListItem("--Select--", "0"));
        }
        protected void btnjobpost_Click(object sender, EventArgs e)
        {


            string kk = "";

            for (int i = 0; i < cblqualifications.Items.Count; i++)
            {
                if (cblqualifications.Items[i].Selected == true)
                {

                    kk += cblqualifications.Items[i].Text + ",";

                }

            }
            kk = kk.TrimEnd(',');
        






            con.Open();
            SqlCommand cmd = new SqlCommand("proc_JobPost", con);
            cmd.CommandType = CommandType.StoredProcedure;
            cmd.Parameters.AddWithValue("@action", "INSERT");

            cmd.Parameters.AddWithValue("@JobRecruiterId", Session["JRID"]);

            cmd.Parameters.AddWithValue("@JobPostJobProfileId", ddljobprofile.SelectedValue);
            cmd.Parameters.AddWithValue("@JobPostMode", rblmode.SelectedValue);
            cmd.Parameters.AddWithValue("@JobPostGender", rblgender.SelectedValue);
            cmd.Parameters.AddWithValue("@JobPostQualifications", kk);
            cmd.Parameters.AddWithValue("@JobPostMinExp", txtminexp.Text);
            cmd.Parameters.AddWithValue("@JobPostMaxExp", txtmaxexp.Text);
            cmd.Parameters.AddWithValue("@JobPostMinSalary", txtminsalary.Text);
            cmd.Parameters.AddWithValue("@JobPostMaxSalary", txtmaxsalary.Text);
            cmd.Parameters.AddWithValue("@JobPostVacancy", txtvacancy.Text);
            cmd.Parameters.AddWithValue("@JobPostComments", txtcomments.Text);
            cmd.ExecuteNonQuery();
            con.Close();
        }
    }
}
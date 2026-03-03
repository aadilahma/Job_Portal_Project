using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data.SqlClient;
using System.Data;
using System.IO;

namespace Job_Portal_2026
{
    public partial class JobSeekerRegistration : System.Web.UI.Page
    {
        SqlConnection con = new SqlConnection("data source=DESKTOP-1KPUQ7T\\SQLEXPRESS01;initial catalog=Job_portal_2026;integrated security=true");
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                BindQualification();
                BindJobProfile();
                BindState();
            }

        }
        public void BindQualification()
        {
            con.Open();
            SqlCommand cmd = new SqlCommand("select * from tblQualifications", con);
            SqlDataAdapter da = new SqlDataAdapter(cmd);
            DataTable dt = new DataTable();
            da.Fill(dt);
            con.Close();
            ddlqualification.DataValueField = "QualificationId";
            ddlqualification.DataTextField = "QualificationName";
            ddlqualification.DataSource = dt;
            ddlqualification.DataBind();
            ddlqualification.Items.Insert(0, new ListItem("--Select--", "0"));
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
        public void BindState()
        {
            con.Open();
            SqlCommand cmd = new SqlCommand("select * from tblState", con);
            SqlDataAdapter da = new SqlDataAdapter(cmd);
            DataTable dt = new DataTable();
            da.Fill(dt);
            con.Close();
            ddlstate.DataValueField = "StateId";
            ddlstate.DataTextField = "StateName";
            ddlstate.DataSource = dt;
            ddlstate.DataBind();
            ddlstate.Items.Insert(0, new ListItem("--Select--", "0"));
        }
        public void BindCity()
        {
            con.Open();
            SqlCommand cmd = new SqlCommand("select * from tblCity where StateId='" + ddlstate.SelectedValue + "'", con);
            SqlDataAdapter da = new SqlDataAdapter(cmd);
            DataTable dt = new DataTable();
            da.Fill(dt);
            con.Close();
            ddlcity.DataValueField = "CityId";
            ddlcity.DataTextField = "CityName";
            ddlcity.DataSource = dt;
            ddlcity.DataBind();
            ddlcity.Items.Insert(0, new ListItem("--Select--", "0"));
        }
        protected void ddlstate_SelectedIndexChanged(object sender, EventArgs e)
        {
            BindCity();
        }

        protected void btnregister_Click(object sender, EventArgs e)
        {
            string ImageName = Path.GetFileName(fuimage.PostedFile.FileName);
            fuimage.SaveAs(Server.MapPath("JobSeekerImages" + " " + ImageName));

            string ResumeName = Path.GetFileName(furesume.PostedFile.FileName);
            furesume.SaveAs(Server.MapPath("JobSeekerResume" + " " + ResumeName));
            con.Open();
            SqlCommand cmd = new SqlCommand("proc_JobSeeker", con);
            cmd.CommandType = CommandType.StoredProcedure;
            cmd.Parameters.AddWithValue("@action", "INSERT");
            cmd.Parameters.AddWithValue("@JobSeekerName", txtname.Text);
            cmd.Parameters.AddWithValue("@JobSeekerEmail", txtemail.Text);
            cmd.Parameters.AddWithValue("@JobSeekerPassword", txtpassword.Text);
            cmd.Parameters.AddWithValue("@JobSeekerGender", rblgender.SelectedValue);
            cmd.Parameters.AddWithValue("@JobSeekerJobProfile", ddljobprofile.SelectedValue);
            cmd.Parameters.AddWithValue("@JobSeekerQualification", ddlqualification.SelectedValue);
            cmd.Parameters.AddWithValue("@JobSeekerState", ddlstate.SelectedValue);
            cmd.Parameters.AddWithValue("@JobSeekerCity", ddlcity.SelectedValue);
            cmd.Parameters.AddWithValue("@JobSeekerAddress", txtaddress.Text);
            cmd.Parameters.AddWithValue("@JobSeekerDOB", txtdateofbirth.Text);
            cmd.Parameters.AddWithValue("@JobSeekerExp", ddlexp.SelectedValue);
            cmd.Parameters.AddWithValue("@JobSeekerMobile", txtmobile.Text);
            cmd.Parameters.AddWithValue("@JobSeekerImage", ImageName);
            cmd.Parameters.AddWithValue("@JobSeekerResume", ResumeName);
            cmd.Parameters.AddWithValue("@JobSeekerComments", txtcomments.Text);
            cmd.ExecuteNonQuery();
            con.Close();
        }
    }
}
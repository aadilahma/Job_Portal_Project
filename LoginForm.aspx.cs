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
    public partial class LoginForm : System.Web.UI.Page
    {
        SqlConnection con = new SqlConnection("data source=DESKTOP-1KPUQ7T\\SQLEXPRESS01;initial catalog=Job_portal_2026;integrated security=true");

        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void btnlogin_Click(object sender, EventArgs e)
        {
            if (ddlusertype.SelectedValue == "1")
            {
                con.Open();
                SqlCommand cmd = new SqlCommand("select * from tbladmin where adminemail='" + txtemail.Text + "' and adminpassword='" + txtpassword.Text + "'", con);
                SqlDataAdapter da = new SqlDataAdapter(cmd);
                DataTable dt = new DataTable();
                da.Fill(dt);
                con.Close();
                if (dt.Rows.Count > 0)
                {
                    Session["AID"] = dt.Rows[0]["AdminId"].ToString();
                    Response.Redirect("~/AdminModule/AdminHome.aspx");
                }
                else
                {
                    lblmsg.Text = "Login Failed !!";
                }
            }
            if (ddlusertype.SelectedValue == "2")
            {
                con.Open();
                SqlCommand cmd = new SqlCommand("select * from tblJobSeeker where JobSeekerEmail='"+txtemail.Text+"' and JobSeekerPassword='"+txtpassword.Text+"'", con);
                SqlDataAdapter da = new SqlDataAdapter(cmd);
                DataTable dt = new DataTable();
                da.Fill(dt);
                con.Close();
                if (dt.Rows.Count > 0)
                {
                    Session["JSID"] = dt.Rows[0]["JobSeekerId"].ToString();
                    Response.Redirect("~/JobSeekerModule/JobSeekerHome.aspx");
                }
                else
                {
                    lblmsg.Text = "Login Failed !!";
                }
            }
            if (ddlusertype.SelectedValue == "3")
            {
                con.Open();
                SqlCommand cmd = new SqlCommand("select * from tblJobrecruiter where jobrecruiteremail='" + txtemail.Text + "' and jobrecruiterpassword='" + txtpassword.Text + "'", con);
                SqlDataAdapter da = new SqlDataAdapter(cmd);
                DataTable dt = new DataTable();
                da.Fill(dt);
                con.Close();
                if (dt.Rows.Count > 0)
                {
                    Session["JRID"] = dt.Rows[0]["JobRecruiterId"].ToString();
                    Response.Redirect("~/JobRecruiterModule/JobRecruiterHome.aspx");
                }
                else
                {
                    lblmsg.Text = "Login Failed !!";
                }
            }
        }
    }
}
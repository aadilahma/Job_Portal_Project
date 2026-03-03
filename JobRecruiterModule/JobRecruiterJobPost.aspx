<%@ Page Title="" Language="C#" MasterPageFile="~/JobRecruiterModule/JobRecruiter.Master" AutoEventWireup="true" CodeBehind="JobRecruiterJobPost.aspx.cs" Inherits="Job_Portal_2026.JobRecruiterModule.JobRecruiterJobPost" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

    <table>
        <tr>
            <td>Job Profile :</td>
            <td>
                <asp:DropDownList ID="ddljobprofile" runat="server"></asp:DropDownList>
            </td>

            <td>Working Mode :</td>
            <td>
                <asp:RadioButtonList ID="rblmode" runat="server" RepeatColumns="3">
                    <asp:ListItem Text="Work From Office" Value="1"></asp:ListItem>
                    <asp:ListItem Text="Work From Office" Value="2"></asp:ListItem>
                    <asp:ListItem Text="Work From Home" Value="3"></asp:ListItem>
                    <asp:ListItem Text="Hybrid Mode" Value="4"></asp:ListItem>


                </asp:RadioButtonList>
            </td>
        </tr>
        </tr>

            <tr>

                <td>Gender :</td>
                <td>
                    <asp:RadioButtonList ID="rblgender" runat="server" RepeatColumns="3">

                        <asp:ListItem Text="Male" Value="1"></asp:ListItem>
                        <asp:ListItem Text="Female" Value="2"></asp:ListItem>
                        <asp:ListItem Text="Both" Value="3"></asp:ListItem>


                    </asp:RadioButtonList>
                </td>
                <td>Qualifications :</td>
                <td>
                    <asp:RadioButtonList ID="cblqualifications" runat="server" RepeatColumns="5">
                        <asp:ListItem Text="M-Tech" Value="1"></asp:ListItem>
                        <asp:ListItem Text="B-Tech" Value="2"></asp:ListItem>
                        <asp:ListItem Text="BCA" Value="3"></asp:ListItem>
                        <asp:ListItem Text="MCA" Value="4"></asp:ListItem>
                        <asp:ListItem Text="Diploma" Value="5"></asp:ListItem>
                        <asp:ListItem Text="Polytechnic" Value="6"></asp:ListItem>
                        <asp:ListItem Text="B-Sc" Value="7"></asp:ListItem>
                        <asp:ListItem Text="BA" Value="8"></asp:ListItem>
                        <asp:ListItem Text="12th" Value="9"></asp:ListItem>
                        <asp:ListItem Text="10th" Value="10"></asp:ListItem>


                    </asp:RadioButtonList>
                </td>
            </tr>

        <tr>
            <td>Minimum Exp :</td>
            <td>
                <asp:TextBox ID="txtminexp" runat="server"></asp:TextBox>
            </td>

            <td>Maximum Exp:</td>
            <td>
                <asp:TextBox ID="txtmaxexp" runat="server"></asp:TextBox>
            </td>
        </tr>
        <tr>

            <td>Minimum Salary :</td>
            <td>
                <asp:TextBox ID="txtminsalary" runat="server"></asp:TextBox>
            </td>

            <td>Maximum Salary :</td>
            <td>
                <asp:TextBox ID="txtmaxsalary" runat="server"></asp:TextBox>
            </td>
        </tr>
        <tr style="vertical-align: top">
            <td style="vertical-align: top">Comments :</td>
            <td>
                <asp:TextBox ID="txtcomments" runat="server" TextMode="Multiline" Columns="35" Rows="5"></asp:TextBox>

            </td>
            <td>Vacancy :</td>
            <td>
                <asp:TextBox ID="txtvacancy" runat="server"></asp:TextBox>
            </td>

        </tr>

        <tr>
            <td colspan="3"></td>
            <td>
                <asp:Button ID="btnjobpost" runat="server" Text="Post Job" OnClick="btnjobpost_Click" /></td>
        </tr>
    </table>

</asp:Content>

<%@ Page Title="" Language="C#" MasterPageFile="~/Default.Master" AutoEventWireup="true" CodeBehind="JobRecruiterRegistration.aspx.cs" Inherits="Job_Portal_2026.JobRecruiterModule.JobRecruiterRegistration" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    
     <table>
         <tr>
             <td>Name :</td>
             <td>
                 <asp:TextBox ID="txtname" runat="server"></asp:TextBox>
             </td>

             <td>Email :</td>
             <td>
                 <asp:TextBox ID="txtemail" runat="server"></asp:TextBox>
             </td>
         </tr>
         <tr>
             <td>Password :</td>
             <td>
                 <asp:TextBox ID="txtpassword" runat="server"></asp:TextBox>
             </td>

             <td>URL:</td>
             <td>
                 <asp:TextBox ID="txturl" runat="server"></asp:TextBox>
             </td>
         </tr>
         <tr>
             <td>Contact Person :</td>
             <td>
                <asp:TextBox ID="txthr" runat="server"></asp:TextBox>
             </td>

             <td>Job Profile :</td>
             <td>
                 <asp:DropDownList ID="ddljobprofile" runat="server"></asp:DropDownList>
             </td>
         </tr>

         <tr>
             <td>State :</td>
             <td>
                 <asp:DropDownList ID="ddlstate" OnSelectedIndexChanged="ddlstate_SelectedIndexChanged" AutoPostBack="true" runat="server"></asp:DropDownList>
             </td>
            

         </tr>
         <tr>
             <td>City :</td>
             <td>
                 <asp:DropDownList ID="ddlcity" runat="server"></asp:DropDownList>
             </td>

             <td>Address :</td>
             <td>
                 <asp:TextBox ID="txtaddress" runat="server"></asp:TextBox>
             </td>
         </tr>
         <tr>
             <td>Mobile Number :</td>
             <td>
                 <asp:TextBox ID="txtmobile" runat="server"></asp:TextBox>
             </td>

            
         </tr>
         <tr>
             <td>Image Upload</td>
             <td>
                 <asp:FileUpload ID="fuimage" runat="server"></asp:FileUpload>
             </td>
         </tr>
         <tr>
             <td style="vertical-align:top">Comments</td>
             <td colspan="3">
                 <asp:TextBox ID="txtcomments" runat="server" TextMode="MultiLine" Columns="50" Rows="5"></asp:TextBox>
             </td>
         </tr>

         <tr>
             <td colspan="3"></td>
             <td><asp:Button ID="btnregister" runat="server" Text="Register" OnClick="btnregister_Click" /></td>
         </tr>
     </table>
 

</asp:Content>

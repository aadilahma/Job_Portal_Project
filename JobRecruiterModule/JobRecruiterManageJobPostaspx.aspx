<%@ Page Title="" Language="C#" MasterPageFile="~/JobRecruiterModule/JobRecruiter.Master" AutoEventWireup="true" CodeBehind="JobRecruiterManageJobPostaspx.aspx.cs" Inherits="Job_Portal_2026.JobRecruiterModule.JobRecruiterManageJobPostaspx" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

     <table>
     <tr>
         <td>
             <asp:GridView ID="gvjobpost" runat="server" AutoGenerateColumns="false">
                 <Columns>
                     <asp:TemplateField HeaderText="Company Name">
                         <ItemTemplate>
                             <%# Eval("JobRecruiterName") %>
                         </ItemTemplate>
                     </asp:TemplateField>
                     <asp:TemplateField HeaderText="Job Profile">
                         <ItemTemplate>
                             <%# Eval("JobProfileName") %>
                         </ItemTemplate>
                     </asp:TemplateField>

                     <asp:TemplateField HeaderText="Working Mode">
                         <ItemTemplate>
                             <%# Eval("JobPostMode").ToString()=="1" ? "Work From Office" :  Eval("JobPostMode").ToString()=="2" ? "Work From Home":"Hybrid" %>
                         </ItemTemplate>
                     </asp:TemplateField>

                     
                     <asp:TemplateField HeaderText="Gender">
                         <ItemTemplate>
                             <%# Eval("JobPostGender").ToString()=="1" ? "Male": Eval("JobPostGender").ToString()=="2" ? "Female": "Both" %>
                         </ItemTemplate>
                     </asp:TemplateField>

                     
                     <asp:TemplateField HeaderText="Required Qualification">
                         <ItemTemplate>
                             <%# Eval("JobPostQualifications") %>
                         </ItemTemplate>
                     </asp:TemplateField>

                     
                     <asp:TemplateField HeaderText="Required Exp">
                         <ItemTemplate>
                             <%# Eval("JobPostMinExp")%> Year - <%#Eval("JobPostMaxExp")%>
                         </ItemTemplate>
                     </asp:TemplateField>

                     
                     <asp:TemplateField HeaderText="Offered Salary">
                         <ItemTemplate>
                             <%# Eval("JobPostMinSalary") %> Year - <%#Eval("JobPostMaxSalary")%>
                         </ItemTemplate>
                     </asp:TemplateField>

                     
                     <asp:TemplateField HeaderText="Vacancy">
                         <ItemTemplate>
                             <%# Eval("JobPostVacancy") %>
                         </ItemTemplate>
                     </asp:TemplateField>

                     <asp:TemplateField HeaderText="Inserted Date">
                         <ItemTemplate>
                             <%# Eval("jpinserteddate") %>
                         </ItemTemplate>
                     </asp:TemplateField>
                 </Columns>
             </asp:GridView>
         </td>
     </tr>
 </table>


</asp:Content>

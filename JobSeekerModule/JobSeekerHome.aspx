<%@ Page Title="" Language="C#" MasterPageFile="~/JobSeekerModule/JobSeeker.Master" AutoEventWireup="true" CodeBehind="JobSeekerHome.aspx.cs" Inherits="Job_Portal_2026.JobSeekerModule.JobSeekerHome" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

    <table>
        <tr>
            <td>
                <asp:GridView ID="gvjobseekers" runat="server" AutoGenerateColumns="false">
                    <Columns>
                        <asp:TemplateField HeaderText="Name">
                            <ItemTemplate>
                                <%# Eval("JobSeekerName") %>
                            </ItemTemplate>
                        </asp:TemplateField>
                        <asp:TemplateField HeaderText="Email">
                            <ItemTemplate>
                                <%# Eval("JobSeekerEmail") %>
                            </ItemTemplate>
                        </asp:TemplateField>

                        <asp:TemplateField HeaderText="Password">
                            <ItemTemplate>
                                <%# Eval("JobSeekerPassword") %>
                            </ItemTemplate>
                        </asp:TemplateField>


                        <asp:TemplateField HeaderText="gender">
                            <ItemTemplate>
                                <%# Eval("JobSeekerGender").ToString()=="1" ? "male" :Eval("JobSeekerGender").ToString()=="2" ?"female" :"others" %>
                            </ItemTemplate>
                        </asp:TemplateField>
                        <asp:TemplateField HeaderText="Job Profile">
                            <ItemTemplate>
                                <%# Eval("JobProfileName") %>( <%# Eval("JobSeekerExp").ToString()=="0" ? "fresher" : Eval("JobSeekerExp").ToString()=="1" ? "1+" :Eval("JobSeekerExp").ToString()=="2" ? "2+"  : Eval("JobSeekerExp").ToString()=="3" ? "3+":"4+" %>Years Exp)
                            </ItemTemplate>
                        </asp:TemplateField>
                        <asp:TemplateField HeaderText="Qualification">
                            <ItemTemplate>
                                <%# Eval("QualificationName") %>
                            </ItemTemplate>
                        </asp:TemplateField>
                        <asp:TemplateField HeaderText="Address">
                            <ItemTemplate>
                                <%# Eval("JobSeekerAddress") %>,
                             <%# Eval("StateName") %>,
                             <%# Eval("CityName") %>
                            </ItemTemplate>
                        </asp:TemplateField>

                        <asp:TemplateField HeaderText="Date Of Birth">
                            <ItemTemplate>
                                <%# Eval("jsdob") %>
                            </ItemTemplate>
                        </asp:TemplateField>
                        <asp:TemplateField HeaderText="Contact Number">
                            <ItemTemplate>
                                <%# Eval("JobSeekerMobile") %>
                            </ItemTemplate>
                        </asp:TemplateField>

                        <asp:TemplateField HeaderText="Image">
                            <ItemTemplate>
                                <asp:Image ID="img" runat="server" Width="50px" Height="40px" ImageUrl='<%#Eval("JobSeekerImage","~/JobSeekerModule/JobSeekerImages/{0}") %>' />
                            </ItemTemplate>
                        </asp:TemplateField>
                        <asp:TemplateField HeaderText="Resume">
                            <ItemTemplate>
                                <%# Eval("JobSeekerResume") %>
                            </ItemTemplate>
                        </asp:TemplateField>
                        <asp:TemplateField HeaderText="Comments">
                            <ItemTemplate>
                                <%# Eval("JobSeekerComments") %>
                            </ItemTemplate>
                        </asp:TemplateField>
                        <asp:TemplateField HeaderText="Inserted Date">
                            <ItemTemplate>
                                <%# Eval("jsinserteddate") %>
                            </ItemTemplate>
                        </asp:TemplateField>
                    </Columns>
                </asp:GridView>
            </td>
        </tr>
    </table>

</asp:Content>

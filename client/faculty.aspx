<%@ Page Language="C#" MasterPageFile="~/client/client.master" AutoEventWireup="true" CodeFile="faculty.aspx.cs" Inherits="client_faculty" Title="Faculty" %>

<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
    <h2>Faculty List</h2>

    <!-- Display message (if any) -->
    <asp:Label ID="lblMessage" runat="server" Visible="false" />

    <!-- Repeater to display faculty data -->
    <asp:Repeater ID="rptFaculty" runat="server">
        <ItemTemplate>
            <div class="faculty-item" style="border:1px solid #ddd; padding:10px; margin-bottom:10px;">
                <h3><%# Eval("Name") %></h3>
                <p><strong>Department:</strong> <%# Eval("Department") %></p>
                <p><strong>Qualification:</strong> <%# Eval("Qualification") %></p>
                <p><strong>Experience:</strong> <%# Eval("Experience") %> years</p>

                <!-- Display profile image using the ResolveImage method -->
                <img src='<%# ResolveImage(Eval("ProfileImage")) %>' alt="Profile Image" style="width:100px; height:100px;" />

            </div>
        </ItemTemplate>
    </asp:Repeater>
</asp:Content>

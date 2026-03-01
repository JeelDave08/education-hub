<%@ Page Language="C#" MasterPageFile="~/client/client.master" 
    AutoEventWireup="true" CodeFile="BCA.aspx.cs" Inherits="client_BCA" 
    Title="BCA Management" %>

<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <h2>BCA Management</h2>
    
    <!-- Error Message Label -->
    <asp:Label ID="errorMessage" runat="server" ForeColor="Red" Visible="false"></asp:Label>
    <br /><br />
    
    <!-- Add your custom CSS for styling the table headings -->
    <style>
        /* Style for the table header */
        .GridViewBCA th {
            background-color: purple;
            color: white;
            font-weight: bold;
            padding: 10px;
            text-align: left;
        }

        /* Optional: Add style for the GridView data cells */
        .GridViewBCA td {
            padding: 8px;
            text-align: left;
        }
    </style>

    <!-- Read-Only GridView to Display Course Data -->
    <asp:GridView ID="GridViewBCA" runat="server" AutoGenerateColumns="False" 
        DataKeyNames="CourseID" CssClass="GridViewBCA">
        <Columns>
            <asp:BoundField DataField="CourseID" HeaderText="Course ID" ReadOnly="true" />
            <asp:BoundField DataField="CourseName" HeaderText="Course Name" />
            <asp:BoundField DataField="Semester" HeaderText="Semester" />
            <asp:BoundField DataField="SubjectName" HeaderText="Subject Name" />
        </Columns>
    </asp:GridView>
</asp:Content>
